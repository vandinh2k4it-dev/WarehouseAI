"""
count_pipeline.py — Đếm thùng carton bằng YOLOv8 + ByteTrack và đẩy kết quả
lên backend FastAPI (thay thế phần giả lập trước đây).

Trước đây: endpoint POST /camera-sessions chỉ NHẬN payload counted_quantity
đã tính sẵn (do đâu đó tính hộ) — nghĩa là chưa có mô hình thật nào chạy.

File này CHÍNH LÀ nơi tính counted_quantity thật, bằng cách:
  1. Load model YOLOv8 (.pt) — có thể là yolov8s.pt gốc (COCO, để test luồng
     end-to-end ngay hôm nay) hoặc carton_counter_best.pt sau khi huấn luyện
     xong ở notebook carton-training-yolov8.ipynb (mục 10 — model cuối cùng).
  2. Chạy model.track(..., tracker="bytetrack.yaml") trên video/luồng camera.
  3. Đếm số track ID DUY NHẤT xuất hiện (mỗi thùng chỉ tính 1 lần dù xuất
     hiện ở nhiều khung hình liên tiếp) — logic giống hệt mục 9 trong notebook.
  4. Gọi POST /camera-sessions của backend với đúng schema CameraSessionCreate
     (app/schemas.py) để lưu kết quả vào DB thật.

Cách dùng nhanh (test luồng end-to-end ngay cả khi CHƯA có model VN huấn
luyện xong — dùng tạm yolov8s.pt gốc, class 0 của COCO không phải carton
nên số đếm sẽ không đúng nghĩa, nhưng luồng API/DB sẽ chạy thật, không còn
giả lập):

    python camera/count_pipeline.py \
        --video test/video_demo.mp4 \
        --model yolov8s.pt \
        --receipt-id 12 \
        --backend-url http://localhost:8000

Khi có model.pt thật (carton_counter_best.pt từ notebook, class "carton_box"):

    python camera/count_pipeline.py \
        --video test/video_demo.mp4 \
        --model models/carton_counter_best.pt \
        --receipt-id 12
"""

from __future__ import annotations

import argparse
import sys
import time
from dataclasses import dataclass, field
from datetime import datetime, timezone
from pathlib import Path
from typing import Optional

# Import torch TRƯỚC ultralytics — trên Windows, để ultralytics tự kéo theo
# torch (import gián tiếp) đôi khi gây treo vô thời hạn lúc torch nạp DLL nội
# bộ (kẹt ở kernel32.LoadLibraryExW), có thể do xung đột thứ tự nạp DLL với
# thư viện khác đã cài trong cùng venv (paddlepaddle, numpy...). Ép torch tự
# khởi tạo xong hoàn toàn trước, độc lập, tránh được tình trạng treo này —
# cùng nguyên nhân/cách sửa như lỗi WinError 127 shm.dll gặp với PaddleOCR.
import torch  # noqa: F401

import requests

try:
    from ultralytics import YOLO
except ImportError:  # pragma: no cover
    print(
        "❌ Chưa cài ultralytics. Chạy: pip install ultralytics\n"
        "   (đã thêm vào requirements.txt — pip install -r requirements.txt)",
        file=sys.stderr,
    )
    raise

import cv2  # ultralytics tự kéo theo opencv-python làm dependency — không
# cần khai báo riêng trong requirements.txt, cùng bản luôn đi kèm.
import numpy as np  # dùng để che đen vùng ngoài ROI — xem _apply_roi_mask() bên dưới

# Logic đếm cấu hình A–D (L_min, vạch ảo) — dùng chung với script thực nghiệm
# camera/run_counting.py. Import được cả khi backend import module này
# (camera.count_pipeline) lẫn khi chạy thẳng `python camera/count_pipeline.py`.
try:
    from camera.count_logic import Counter, l_min
except ImportError:  # pragma: no cover — chạy như script, thư mục camera/ nằm trong sys.path
    from count_logic import Counter, l_min


DEFAULT_BACKEND_URL = "http://localhost:8000"
CARTON_CLASS_NAME = "carton_box"  # đúng tên lớp đã định nghĩa trong notebook (CFG.CLASS_NAMES)

# Cấu hình ByteTrack riêng — track_buffer tăng lên 150 (thay vì mặc định 30)
# để giảm đếm trùng khi thùng bị che khuất tạm thời (xem giải thích đầy đủ
# trong chính file .yaml). Dùng đường dẫn TUYỆT ĐỐI (Path(__file__).parent)
# để luôn đúng bất kể server chạy lệnh từ thư mục nào — nếu chỉ ghi
# "carton_bytetrack.yaml" (đường dẫn tương đối) thì ultralytics sẽ tìm theo
# thư mục làm việc hiện tại lúc chạy, dễ lỗi "không tìm thấy file" tuỳ nơi
# gọi lệnh (đã từng gặp vấn đề tương tự với đường dẫn tương đối trước đây).
CARTON_TRACKER_CONFIG = str(Path(__file__).resolve().parent / "carton_bytetrack.yaml")

# Khung hộp chiếm > 65% diện tích khung hình -> loại bỏ, nghi ngờ là
# tường/tủ máy/hàng rào sắt hoặc vật thể lớn tĩnh khác bị nhận NHẦM thành
# thùng carton (đã gặp thật khi test video ở môi trường khác điều kiện
# train). Dùng CHUNG đúng ngưỡng này với app/live_tracking.py để 2 luồng
# đếm (quay-video-1-lần vs từng-khung-rời-rạc) nhất quán với nhau.
#
# ĐÁNH ĐỔI: nếu quay CẬN CẢNH 1 thùng lớn, bộ lọc này CÓ THỂ loại nhầm
# thùng thật — nếu gặp trường hợp đó, tăng MAX_BOX_AREA_RATIO lên 0.75-0.8.
MAX_BOX_AREA_RATIO = 0.65

# Cấu hình đếm A–D (Bảng 3.11b — khớp camera/run_counting.py). Mỗi cấu hình
# mang TRỌN bộ tham số: ngưỡng conf + tham số ByteTrack + cách tính số đếm.
#   A: cấu hình ban đầu — để đối chiếu
#   B: sửa 3 điểm bất hợp lý của ByteTrack; đếm số track ID khác nhau
#   C: B + L_min (loại ID tồn tại ngắn hơn ceil(0,5 * fps) khung)
#   D: C + vạch ảo (chỉ đếm khi tâm thùng đi qua vạch)
# Mặc định là "D" (khớp luận văn). count_config=None = hành vi cũ — tracker
# theo file carton_bytetrack.yaml, conf do người gọi truyền (mặc định 0.5),
# đếm số ID. Qua API/CLI chọn hành vi cũ bằng giá trị tường minh "none"
# (LEGACY_COUNT_CONFIG), vì để trống nay nghĩa là dùng mặc định "D".
_TRACKER_A = dict(track_high_thresh=0.25, track_low_thresh=0.10, new_track_thresh=0.25, match_thresh=0.7)
_TRACKER_B = dict(track_high_thresh=0.50, track_low_thresh=0.10, new_track_thresh=0.60, match_thresh=0.8)
COUNT_PRESETS = {
    "A": dict(conf=0.30, tracker=_TRACKER_A),
    "B": dict(conf=0.10, tracker=_TRACKER_B),
    "C": dict(conf=0.10, tracker=_TRACKER_B),  # cùng lượt theo dõi với B, chỉ khác hậu xử lý
    "D": dict(conf=0.10, tracker=_TRACKER_B),
}
COUNT_CONFIGS = tuple(COUNT_PRESETS)  # ("A", "B", "C", "D")
DEFAULT_COUNT_CONFIG = "D"
LEGACY_COUNT_CONFIG = "none"  # giá trị tường minh để chọn hành vi cũ qua API/CLI
DEFAULT_CONF = 0.5  # conf khi KHÔNG chọn cấu hình (hành vi cũ)
LINE_AXES = ("y", "x")  # "y": vạch ngang (thùng đi dọc khung hình); "x": vạch dọc
DEFAULT_LINE_AXIS = "x"  # vạch DỌC ở 50% chiều ngang — khớp Bảng 3.11b / mục 4.3.3 báo cáo
DEFAULT_LINE_FRAC = 0.5  # vị trí vạch theo tỉ lệ chiều cao (axis y) / chiều rộng (axis x)


def _tracker_yaml_for(count_config: str) -> str:
    """Đường dẫn file cấu hình ByteTrack của cấu hình A–D (giống run_counting.write_yaml;
    track_buffer 150 và fuse_score True như carton_bytetrack.yaml). Ghi vào thư mục
    tạm với tên cố định theo cấu hình — nội dung không đổi nên ghi lại mỗi lần cũng
    an toàn, và không để sót file rác nếu đếm lỗi giữa chừng."""
    import tempfile
    tracker = COUNT_PRESETS[count_config]["tracker"]
    path = Path(tempfile.gettempdir()) / f"warehouse_bytetrack_{count_config}.yaml"
    with open(path, "w", encoding="utf-8") as f:
        f.write(
            "tracker_type: bytetrack\n"
            f"track_high_thresh: {tracker['track_high_thresh']}\n"
            f"track_low_thresh: {tracker['track_low_thresh']}\n"
            f"new_track_thresh: {tracker['new_track_thresh']}\n"
            "track_buffer: 150\n"
            f"match_thresh: {tracker['match_thresh']}\n"
            "fuse_score: True\n"
        )
    return str(path)


def normalize_count_config(value: str | None) -> str | None:
    """Chuẩn hoá count_config nhận từ API/CLI: trống -> DEFAULT_COUNT_CONFIG ("D");
    "none" (không phân biệt hoa/thường) -> None (hành vi cũ); còn lại viết hoa."""
    v = (value or "").strip()
    if not v:
        return DEFAULT_COUNT_CONFIG
    if v.lower() == LEGACY_COUNT_CONFIG:
        return None
    return v.upper()


def validate_count_options(count_config: str | None, line_axis: str, line_frac: float) -> None:
    """Báo lỗi rõ ràng (ValueError) nếu tham số cấu hình đếm không hợp lệ."""
    if count_config is not None and count_config not in COUNT_CONFIGS:
        raise ValueError(f"count_config phải là một trong {COUNT_CONFIGS} hoặc để trống, nhận được {count_config!r}")
    if line_axis not in LINE_AXES:
        raise ValueError(f"line_axis phải là một trong {LINE_AXES}, nhận được {line_axis!r}")
    if not 0.0 < line_frac < 1.0:
        raise ValueError(f"line_frac phải nằm trong khoảng (0, 1), nhận được {line_frac!r}")


def _is_plausible_box_size(x1: float, y1: float, x2: float, y2: float, frame_w: int, frame_h: int) -> bool:
    """True nếu khung hộp có kích thước hợp lý so với cả khung hình (không
    quá to, nghi ngờ là tường/vật thể lớn tĩnh bị nhận nhầm)."""
    box_area = max(0.0, x2 - x1) * max(0.0, y2 - y1)
    frame_area = frame_w * frame_h
    if frame_area <= 0:
        return True
    return (box_area / frame_area) <= MAX_BOX_AREA_RATIO


def _apply_roi_mask(frame: "np.ndarray", roi: tuple[float, float, float, float]) -> "np.ndarray":
    """Che ĐEN toàn bộ khung hình BÊN NGOÀI vùng ROI (Region Of Interest —
    vùng băng chuyền/nơi thùng thật sự đi qua), để model không thấy được
    phần khung hình có vật gây nhận nhầm (biển hiệu, cạnh kệ, khung cửa...)
    đứng yên 1 chỗ.

    QUAN TRỌNG: hàm này CHE ĐEN (giữ nguyên kích thước khung hình gốc),
    KHÔNG CẮT (crop) khung hình. Nhờ vậy toạ độ khung hộp model trả về vẫn
    đúng với khung hình gốc luôn — không cần tính lại toạ độ ở bất kỳ chỗ
    nào khác trong code (annotate video, tính tỉ lệ diện tích...).

    roi: (x1, y1, x2, y2) theo TỈ LỆ 0.0-1.0 so với chiều rộng/cao khung
    hình (KHÔNG phải toạ độ pixel tuyệt đối) — nhờ vậy dùng chung được 1 giá
    trị ROI cho video quay ở độ phân giải khác nhau (vd điện thoại quay dọc
    vs quay ngang) mà không cần tính lại số."""
    h, w = frame.shape[:2]
    x1 = int(roi[0] * w)
    y1 = int(roi[1] * h)
    x2 = int(roi[2] * w)
    y2 = int(roi[3] * h)

    masked = np.zeros_like(frame)
    masked[y1:y2, x1:x2] = frame[y1:y2, x1:x2]
    return masked


@dataclass
class CountResult:
    counted_quantity: int
    avg_detection_confidence: float
    total_frames: int
    track_ids: list[int] = field(default_factory=list)
    started_at: datetime = None
    ended_at: datetime = None
    model_warning: str | None = None  # cảnh báo nếu nghi ngờ đang dùng SAI model (xem bên dưới)
    annotated_video_path: Optional[str] = None  # đường dẫn video ĐÃ tự vẽ khung hộp + số đếm chạy
    count_config: str | None = None  # cấu hình A–D đã dùng; None = hành vi cũ
    counts_by_config: dict = field(default_factory=dict)  # số đếm các cấu hình dùng CHUNG lượt theo dõi này (B/C/D)
    conf_used: float | None = None  # ngưỡng conf thực tế đã dùng
    tracker_config: str | None = None  # file cấu hình ByteTrack thực tế đã dùng


def count_boxes_in_video(
    model_path: str,
    video_path: str,
    conf: float | None = None,
    iou: float = 0.45,
    target_class_name: str | None = CARTON_CLASS_NAME,
    save_annotated: bool = False,
    output_dir: str | None = None,
    roi: tuple[float, float, float, float] | None = None,
    count_config: str | None = DEFAULT_COUNT_CONFIG,
    line_axis: str = DEFAULT_LINE_AXIS,
    line_frac: float = DEFAULT_LINE_FRAC,
) -> CountResult:
    """Chạy YOLOv8 + ByteTrack trên video, trả về số thùng đếm được DUY NHẤT.

    count_config: "A" | "B" | "C" | "D" — trọn bộ conf + tham số ByteTrack +
    cách tính số đếm theo COUNT_PRESETS; mặc định "D". Truyền tường minh None =
    hành vi cũ (carton_bytetrack.yaml, conf mặc định 0.5, đếm số ID).
    line_axis/line_frac: vạch ảo, chỉ dùng ở "D".
    conf: nếu truyền thì ƯU TIÊN hơn conf của cấu hình; để None thì lấy theo cấu hình.

    target_class_name: nếu model có nhiều lớp (vd. đang test tạm bằng
    yolov8s.pt gốc/COCO), chỉ đếm các track thuộc lớp này. Đặt None để đếm
    mọi lớp (dùng khi model chỉ có 1 lớp carton_box, đúng thiết kế cuối cùng).

    roi: (x1, y1, x2, y2) theo TỈ LỆ 0.0-1.0, giới hạn vùng model được phép
    "nhìn" thấy — dùng khi camera quay trúng 1 vật đứng yên (biển hiệu, cạnh
    kệ...) bị model nhận nhầm thành thùng carton. Đặt None để dùng nguyên
    khung hình (mặc định, không giới hạn gì — hành vi giống hệt trước đây).
    Dùng camera/pick_roi.py để tự chọn vùng này bằng cách kéo chuột, không
    cần tự tính toạ độ bằng tay.
    """
    validate_count_options(count_config, line_axis, line_frac)
    preset = COUNT_PRESETS.get(count_config)
    if conf is None:
        conf = preset["conf"] if preset else DEFAULT_CONF
    tracker_config = _tracker_yaml_for(count_config) if preset else CARTON_TRACKER_CONFIG
    print(
        f"[count-config] nhận: count_config={count_config!r} model={model_path} conf={conf} iou={iou} "
        f"line_axis={line_axis} line_frac={line_frac} tracker_yaml={tracker_config}",
        flush=True,
    )
    # YOLO mới cho MỖI lần gọi -> predictor/tracker không bị giữ lại giữa các
    # yêu cầu (persist=True bên dưới chỉ nối ID giữa các khung trong CÙNG video).
    model = YOLO(model_path)
    class_names = model.names  # {id: name}

    # Nếu model chỉ train 1 lớp carton_box (đúng thiết kế), target_class_name
    # có thể không khớp tên — tự động bỏ lọc lớp trong trường hợp model chỉ
    # có đúng 1 class để tránh đếm hụt do sai tên.
    filter_by_class = target_class_name is not None and len(class_names) > 1

    # CẢNH BÁO SỚM — nếu model có nhiều lớp (nghi ngờ đang dùng nhầm model
    # COCO gốc thay vì model carton_box đã train) VÀ tên lớp cần lọc không
    # hề tồn tại trong danh sách lớp của model -> MỌI kết quả phát hiện sẽ
    # bị lọc bỏ hết, luôn ra đúng 0, dù model chạy "thành công" không báo
    # lỗi gì. Phát hiện sớm trường hợp này để báo rõ ra UI thay vì để người
    # dùng phải tự đoán vì sao đếm ra 0 (đã từng xảy ra thật — xem lịch sử
    # debug trong PROJECT_CONTEXT.md).
    model_warning = None
    if filter_by_class and target_class_name not in class_names.values():
        model_warning = (
            f"⚠️ Model '{model_path}' có {len(class_names)} lớp "
            f"({', '.join(list(class_names.values())[:5])}...) nhưng KHÔNG có lớp "
            f"'{target_class_name}' — nhiều khả năng đang dùng NHẦM model gốc (COCO) "
            f"thay vì model carton_box đã train. Mọi kết quả sẽ bị lọc về 0. "
            f"Kiểm tra lại biến môi trường CARTON_MODEL_PATH."
        )

    seen_track_ids: set[int] = set()
    confidences: list[float] = []
    frame_count = 0
    started_at = datetime.now(timezone.utc)

    # ROI (nếu có) — validate sớm, báo lỗi rõ ràng ngay khi gọi hàm thay vì
    # để lỗi mập mờ giữa chừng lúc đang xử lý video.
    if roi is not None:
        rx1, ry1, rx2, ry2 = roi
        if not (0.0 <= rx1 < rx2 <= 1.0 and 0.0 <= ry1 < ry2 <= 1.0):
            raise ValueError(
                f"roi không hợp lệ: {roi} — cần đúng dạng (x1, y1, x2, y2) với "
                "0.0 <= x1 < x2 <= 1.0 và 0.0 <= y1 < y2 <= 1.0."
            )

    # Mở video BẰNG TAY (cv2.VideoCapture) thay vì để model.track(source=...,
    # stream=True) tự đọc thẳng từ đường dẫn — BẮT BUỘC phải làm vậy để có
    # chỗ "chen" bước che vùng ROI vào TỪNG khung hình TRƯỚC KHI đưa vào
    # model. Nếu để model tự đọc video, sẽ không có cơ hội nào để sửa khung
    # hình trước khi nó thấy.
    cap = cv2.VideoCapture(video_path)
    if not cap.isOpened():
        raise RuntimeError(f"Không mở được video: {video_path}")
    # Lấy FPS gốc luôn từ cap này — trước đây phải mở riêng 1 cv2.VideoCapture
    # khác chỉ để đọc FPS rồi đóng ngay, giờ dùng chung 1 cap luôn cho gọn.
    source_fps = cap.get(cv2.CAP_PROP_FPS) or 25.0

    # Bộ đếm cấu hình B/C/D (count_logic.Counter) — tạo trước vòng lặp, cập
    # nhật mỗi khung SAU bộ lọc lớp + lọc khung quá lớn (65%). Luồng không báo
    # được kích thước (W/H = 0) thì lấy theo khung hình đầu tiên.
    ctr = Counter(
        int(cap.get(cv2.CAP_PROP_FRAME_WIDTH)), int(cap.get(cv2.CAP_PROP_FRAME_HEIGHT)),
        source_fps, line_axis=line_axis, line_frac=line_frac,
    )

    # Đường dẫn output CỐ ĐỊNH, do CHÍNH mình ghi ra bằng OpenCV — khác hẳn
    # cách cũ (để Ultralytics tự save=True rồi phải dò tìm đệ quy file nó
    # lưu ở đâu, vì Ultralytics tự chèn thêm thư mục con không đoán trước
    # được). Biết chắc chắn đường dẫn ngay từ đầu, không cần dò tìm nữa.
    annotated_video_path = None
    video_writer = None
    if save_annotated:
        out_dir = Path(output_dir or "runs/count_pipeline")
        out_dir.mkdir(parents=True, exist_ok=True)
        annotated_video_path = str(out_dir / "annotated.mp4")

    while True:
        ok, frame = cap.read()
        if not ok:
            break  # hết video

        frame_count += 1
        if ctr.W <= 0 or ctr.H <= 0:
            ctr.H, ctr.W = frame.shape[:2]
        model_input = _apply_roi_mask(frame, roi) if roi is not None else frame

        # persist=True: giữ trạng thái track (ID thùng) NỐI TIẾP giữa các
        # lần gọi track() liên tiếp trên từng khung hình rời — bắt buộc
        # phải có khi gọi track() từng khung 1 kiểu này (khác cách cũ đưa
        # nguyên đường dẫn video vào 1 lần); thiếu persist=True, mỗi khung
        # sẽ bị coi là 1 video MỚI, ID không nối tiếp được giữa các khung,
        # đếm sai hoàn toàn.
        results = model.track(
            model_input, conf=conf, iou=iou, tracker=tracker_config,
            persist=True, verbose=False,
        )
        result = results[0]  # model.track() luôn trả về list, kể cả đưa vào đúng 1 khung hình
        if frame_count == 1:
            # Ghi log tham số ByteTrack THẬT SỰ đã nạp (đọc từ tracker đang chạy,
            # không phải từ preset) — để chắc cấu hình đã được áp dụng.
            trk = getattr(getattr(model, "predictor", None), "trackers", [None])[0]
            a = getattr(trk, "args", None)
            print(
                f"[count-config] tracker đã nạp: {type(trk).__name__} id={id(trk):#x} "
                f"track_high={getattr(a, 'track_high_thresh', '?')} track_low={getattr(a, 'track_low_thresh', '?')} "
                f"new_track={getattr(a, 'new_track_thresh', '?')} match={getattr(a, 'match_thresh', '?')} "
                f"buffer={getattr(a, 'track_buffer', '?')} conf={model.predictor.args.conf} "
                f"frame_id={getattr(trk, 'frame_id', '?')} (1 = tracker mới, không giữ từ yêu cầu trước)",
                flush=True,
            )

        boxes = result.boxes
        has_boxes = boxes is not None and boxes.id is not None

        if has_boxes:
            frame_h, frame_w = result.orig_shape  # (height, width) — có sẵn từ chính kết quả, không cần mở lại video riêng
            track_ids = boxes.id.int().tolist()
            cls_ids = boxes.cls.int().tolist()
            confs = boxes.conf.tolist()
            xyxy_list = boxes.xyxy.tolist()

            kept_ids, kept_boxes = [], []
            for tid, cid, c, box_xyxy in zip(track_ids, cls_ids, confs, xyxy_list):
                if filter_by_class and class_names.get(cid) != target_class_name:
                    continue
                x1, y1, x2, y2 = box_xyxy
                if not _is_plausible_box_size(x1, y1, x2, y2, frame_w, frame_h):
                    continue  # nghi ngờ tường/tủ máy/vật thể lớn tĩnh -> bỏ qua, không đếm
                seen_track_ids.add(tid)
                confidences.append(c)
                kept_ids.append(tid)
                kept_boxes.append(box_xyxy)
            ctr.update(kept_ids, kept_boxes)  # mỗi khung 1 lần, sau bộ lọc 65%

        # --- Vẽ khung hình đã annotate + số đếm chạy, ghi ra video ---
        if save_annotated:
            # result.plot() trả về ảnh numpy (BGR, đúng định dạng OpenCV)
            # ĐÃ tự vẽ sẵn khung hộp + track ID + tên lớp — tận dụng lại,
            # chỉ cần vẽ thêm dòng chữ số đếm đè lên trên. Vẽ trên khung
            # ĐÃ CHE ROI (model_input, không phải frame gốc) để khi xem lại
            # video thấy rõ đúng phần nào bị che/bỏ qua, dễ kiểm tra ROI
            # chọn đã đúng chưa.
            annotated_frame = result.plot()

            if video_writer is None:
                h, w = annotated_frame.shape[:2]
                fourcc = cv2.VideoWriter_fourcc(*"mp4v")
                video_writer = cv2.VideoWriter(annotated_video_path, fourcc, source_fps, (w, h))

            # Số chạy trên video PHẢI cùng cách tính với counted_quantity trả về
            # (ctr.result theo cấu hình đang dùng) — trước đây vẽ len(seen_track_ids)
            # (= cách đếm B) nên ở cấu hình C/D số trên video lệch số trên thẻ kết quả.
            # Số của C/D không giảm theo thời gian (n_frames chỉ tăng, đã qua vạch
            # thì luôn qua), nên khung cuối video đúng bằng counted_quantity.
            count_text = f"Da dem: {ctr.result(count_config or 'B')}"
            if count_config == "D":
                # Vẽ vạch ảo để xem lại video thấy thùng nào đã đi qua vạch (mới được đếm).
                fh, fw = annotated_frame.shape[:2]
                if line_axis == "x":
                    lx = int(line_frac * fw)
                    cv2.line(annotated_frame, (lx, 0), (lx, fh), (0, 0, 255), 2)
                else:
                    ly = int(line_frac * fh)
                    cv2.line(annotated_frame, (0, ly), (fw, ly), (0, 0, 255), 2)
            # Vẽ 1 ô nền đen mờ phía sau chữ để chữ luôn đọc được dù nền
            # video sáng/tối thế nào (chữ trắng đơn thuần dễ bị "chìm" vào
            # nền sáng ở nhiều video thực tế đã thử).
            (text_w, text_h), _ = cv2.getTextSize(count_text, cv2.FONT_HERSHEY_SIMPLEX, 1.1, 3)
            cv2.rectangle(annotated_frame, (10, 10), (10 + text_w + 20, 10 + text_h + 30), (0, 0, 0), -1)
            cv2.putText(
                annotated_frame, count_text, (20, 10 + text_h + 10),
                cv2.FONT_HERSHEY_SIMPLEX, 1.1, (0, 255, 255), 3, cv2.LINE_AA,
            )
            video_writer.write(annotated_frame)

    cap.release()
    if video_writer is not None:
        video_writer.release()

    ended_at = datetime.now(timezone.utc)
    avg_conf = sum(confidences) / len(confidences) if confidences else 0.0
    # B/C/D dùng chung 1 lượt theo dõi (tham số B) -> tính được cả 3 từ cùng lượt
    # để so sánh; A có tracker riêng nên chỉ có số của A.
    if count_config == "A":
        counts_by_config = {"A": ctr.result("A")}
    elif count_config in ("B", "C", "D"):
        counts_by_config = {cfg: ctr.result(cfg) for cfg in ("B", "C", "D")}
    else:
        counts_by_config = {}
    # None (hành vi cũ) = số track ID khác nhau = ctr.result("B") = len(seen_track_ids)
    counted = ctr.result(count_config) if count_config else ctr.result("B")
    print(
        f"[count-config] kết quả: Counter.result({count_config or 'B'!r}) = {counted} "
        f"(L_min={l_min(source_fps)}, fps={source_fps:.2f}, W×H={ctr.W}×{ctr.H}, "
        f"{len(ctr.stats)} ID, {frame_count} khung); theo cấu hình: {counts_by_config}",
        flush=True,
    )

    return CountResult(
        counted_quantity=counted,
        count_config=count_config,
        counts_by_config=counts_by_config,
        conf_used=conf,
        tracker_config=tracker_config,
        avg_detection_confidence=round(avg_conf, 4),
        total_frames=frame_count,
        track_ids=sorted(seen_track_ids),
        started_at=started_at,
        ended_at=ended_at,
        annotated_video_path=annotated_video_path,
        model_warning=model_warning,
    )


def push_to_backend(
    result: CountResult,
    backend_url: str,
    camera_id: str | None = None,
    linked_receipt_id: int | None = None,
    video_path: str | None = None,
    model_version: str | None = None,
    session_code: str | None = None,
) -> dict:
    """POST kết quả lên /camera-sessions — đúng schema CameraSessionCreate
    (app/schemas.py). Đây là bước thay thế cho việc trước đây phải tự tạo
    payload counted_quantity 'từ đâu đó' — giờ số liệu đến từ model thật."""
    payload = {
        "session_code": session_code,
        "camera_id": camera_id,
        "linked_receipt_id": linked_receipt_id,
        "video_path": video_path,
        "counted_quantity": result.counted_quantity,
        "avg_detection_confidence": result.avg_detection_confidence,
        "model_version": model_version,
        "started_at": result.started_at.isoformat() if result.started_at else None,
        "ended_at": result.ended_at.isoformat() if result.ended_at else None,
    }
    resp = requests.post(f"{backend_url.rstrip('/')}/camera-sessions", json=payload, timeout=30)
    resp.raise_for_status()
    return resp.json()


def main():
    parser = argparse.ArgumentParser(description="Đếm thùng carton bằng YOLOv8+ByteTrack và đẩy kết quả lên backend")
    parser.add_argument("--video", required=True, help="Đường dẫn video hoặc URL luồng camera (RTSP/webcam index)")
    parser.add_argument("--model", required=True, help="Đường dẫn file .pt (yolov8s.pt để test tạm, hoặc model đã huấn luyện)")
    parser.add_argument("--conf", type=float, default=None,
                        help="Ngưỡng confidence. Bỏ trống: theo --count-config (A 0.30, B/C/D 0.10), hoặc 0.5 nếu không chọn cấu hình")
    parser.add_argument("--iou", type=float, default=0.45, help="Ngưỡng IoU cho NMS (mặc định 0.45, khớp CFG.INFER_IOU)")
    parser.add_argument("--camera-id", default="cam-01")
    parser.add_argument("--receipt-id", type=int, default=None, help="ID phiếu nhập tương ứng (nếu đã có, dùng để đối chiếu ngay sau đó qua /reconciliation/run)")
    parser.add_argument("--backend-url", default=DEFAULT_BACKEND_URL)
    parser.add_argument("--session-code", default=None)
    parser.add_argument("--model-version", default=None, help="Vd. 'carton_counter_v1_gd1gd2'. Mặc định lấy tên file model.")
    parser.add_argument("--save-annotated", action="store_true", help="Lưu video đã vẽ box+track ID để kiểm tra trực quan")
    parser.add_argument(
        "--roi", default=None,
        help=(
            "Giới hạn vùng model được phép nhận dạng, dạng 'x1,y1,x2,y2' theo "
            "TỈ LỆ 0.0-1.0 (không phải pixel). Dùng khi camera quay trúng 1 vật "
            "đứng yên bị nhận nhầm thành thùng — dùng camera/pick_roi.py để tự "
            "chọn vùng này bằng cách kéo chuột thay vì tự tính số. "
            "Ví dụ: --roi \"0.1,0.05,0.9,0.95\""
        ),
    )
    parser.add_argument("--count-config", default=DEFAULT_COUNT_CONFIG, choices=COUNT_CONFIGS + (LEGACY_COUNT_CONFIG,),
                        help="Cấu hình A–D (Bảng 3.11b): A ban đầu, B ByteTrack đã sửa, C = B + L_min, D = C + vạch ảo. "
                             f"Mặc định {DEFAULT_COUNT_CONFIG}. '{LEGACY_COUNT_CONFIG}': hành vi cũ (carton_bytetrack.yaml, đếm số ID).")
    parser.add_argument("--line-axis", default=DEFAULT_LINE_AXIS, choices=LINE_AXES,
                        help="Trục vạch ảo cho cấu hình D: y = vạch ngang (thùng đi dọc), x = vạch dọc")
    parser.add_argument("--line-frac", type=float, default=DEFAULT_LINE_FRAC,
                        help="Vị trí vạch theo tỉ lệ 0-1 của chiều cao (axis y) / chiều rộng (axis x). Mặc định 0.5")
    parser.add_argument("--no-push", action="store_true", help="Chỉ đếm, không gọi API (để test/debug pipeline riêng)")
    parser.add_argument("--target-class", default=CARTON_CLASS_NAME, help=f"Tên lớp cần đếm (mặc định '{CARTON_CLASS_NAME}'). Bỏ trống để đếm mọi lớp.")
    args = parser.parse_args()

    if not Path(args.video).exists() and not args.video.startswith(("rtsp://", "http://", "https://")):
        print(f"⚠️  Không tìm thấy file video: {args.video} (bỏ qua kiểm tra nếu đây là RTSP/webcam index)")

    # Parse "--roi x1,y1,x2,y2" (chuỗi text từ dòng lệnh) thành tuple số thật.
    # Báo lỗi rõ ràng ngay tại đây nếu gõ sai định dạng, thay vì để lỗi mập
    # mờ (ValueError khó hiểu) xảy ra sâu bên trong count_boxes_in_video().
    roi_tuple = None
    if args.roi:
        try:
            parts = [float(p.strip()) for p in args.roi.split(",")]
            if len(parts) != 4:
                raise ValueError("cần đúng 4 số")
            roi_tuple = (parts[0], parts[1], parts[2], parts[3])
        except ValueError as e:
            print(
                f"❌ --roi \"{args.roi}\" sai định dạng ({e}). "
                "Đúng dạng: --roi \"x1,y1,x2,y2\" (4 số 0.0-1.0, cách nhau dấu phẩy). "
                "Dùng camera/pick_roi.py để tự chọn vùng này bằng cách kéo chuột.",
                file=sys.stderr,
            )
            sys.exit(1)

    t0 = time.time()
    result = count_boxes_in_video(
        model_path=args.model,
        video_path=args.video,
        conf=args.conf,
        iou=args.iou,
        target_class_name=args.target_class or None,
        save_annotated=args.save_annotated,
        roi=roi_tuple,
        count_config=normalize_count_config(args.count_config),
        line_axis=args.line_axis,
        line_frac=args.line_frac,
    )
    elapsed = time.time() - t0

    print(f"✅ Đếm xong: {result.counted_quantity} thùng duy nhất "
          f"({result.total_frames} khung hình, {elapsed:.1f}s, "
          f"conf trung bình {result.avg_detection_confidence:.3f})")
    print(f"   Cấu hình {result.count_config or 'mặc định (hành vi cũ)'}; conf {result.conf_used}; "
          f"tracker {result.tracker_config}; số đếm theo cấu hình: {result.counts_by_config}")

    if args.no_push:
        print("⏭️  --no-push: bỏ qua bước gửi lên backend.")
        return

    model_version = args.model_version or Path(args.model).stem
    try:
        saved = push_to_backend(
            result,
            backend_url=args.backend_url,
            camera_id=args.camera_id,
            linked_receipt_id=args.receipt_id,
            video_path=args.video,
            model_version=model_version,
            session_code=args.session_code,
        )
    except requests.RequestException as e:
        print(f"❌ Gửi lên backend thất bại: {e}", file=sys.stderr)
        print("   Kiểm tra backend đã chạy chưa: uvicorn app.main:app --reload", file=sys.stderr)
        sys.exit(1)

    print(f"📤 Đã lưu vào DB — camera_session id={saved['id']}")
    if args.receipt_id:
        print(
            f"➡️  Tiếp theo, gọi POST {args.backend_url}/reconciliation/run "
            f'với {{"receipt_id": {args.receipt_id}, "session_id": {saved["id"]}}} '
            "để đối chiếu với phiếu nhập."
        )


if __name__ == "__main__":
    main()