# Giao việc cho Claude Code: sửa mã trước khi chạy thí nghiệm (khóa luận kho hàng thông minh)

Bạn đang làm việc trong dự án: React 19 PWA + FastAPI + PostgreSQL 18 (CSDL `warehouse_db`, localhost:5432),
YOLOv8s + ByteTrack, OCR PaddleOCR + VietOCR + RapidFuzz, chatbot Gemini (`google-genai`).
Mã chưa dùng Alembic: lược đồ tạo tự động khi khởi động nên cột mới phải thêm bằng `ALTER TABLE`.

## Quy tắc
1. Trước khi sửa: chạy `git status`; nếu có git thì tạo nhánh `sua-truoc-thuc-nghiem`. Không có git thì sao lưu thư mục.
2. Chỉ sửa đúng các việc dưới đây, không đổi gì khác (không đổi tên hàm, không format lại cả file).
3. Với mỗi việc: tìm đúng chỗ trong mã (tên hàm, tên cột có thể khác mô tả dưới đây), sửa, rồi chạy kiểm thử hoặc thử thủ công; báo lại cho tôi: file nào, hàm nào, đã sửa gì, kiểm thử ra sao.
4. Không tự bịa tên cột, tên hàm; nếu không tìm thấy thì hỏi tôi.
5. Làm lần lượt từng việc theo thứ tự B1 → B2 → B5 → B4 → B3, sau mỗi việc dừng để tôi xác nhận.

Các file đi kèm (copy vào đúng thư mục backend khi cần): `count_logic.py`, `run_counting.py`, `fix_lot.py`, `retry_429.py`.

## B1. Đóng cảnh báo lệch khi xử lý dòng lệch
Tìm hàm xử lý `POST /camera-sessions/{id}/resolve` (`grep -rn "resolve" backend`).
Khi `recount` hoặc `override` thành công, chuyển mọi cảnh báo `alert_type == "discrepancy"` đang `open` hoặc `acknowledged` của dòng đó sang `resolved` (đặt `resolved_at` nếu có cột). Cột liên kết alerts với dòng hàng/bản ghi đối chiếu: xem model `Alert` để biết (có thể là `reference_id`). Gọi trước `db.commit()`.

```python
from sqlalchemy import update, func
def close_discrepancy_alerts(db, link_id):
    db.execute(update(Alert)
        .where(Alert.alert_type == "discrepancy",
               Alert.status.in_(("open", "acknowledged")),
               Alert.reference_id == link_id)   # chỉnh theo cột thật
        .values(status="resolved", resolved_at=func.now()))
```
Kiểm thử: tạo dòng lệch (số đếm khác số phiếu) → có cảnh báo mở; bấm đếm lại hoặc ghi đè → cảnh báo chuyển resolved.

## B2. Ghi đè lưu ba số, ghi tồn theo số xác nhận
1. CSDL: `ALTER TABLE reconciliations ADD COLUMN confirmed_quantity INTEGER;` và thêm `confirmed_quantity = Column(Integer, nullable=True)` vào model `Reconciliation`. (Chạy ALTER qua psql hoặc một script nhỏ; hỏi tôi nếu không rõ thông tin kết nối.)
2. Lược đồ yêu cầu của `/resolve`: thêm `confirmed_quantity: Optional[int] = Field(default=None, ge=0)`.
3. Nhánh override: bắt buộc có `confirmed_quantity` và `override_note` (nếu thiếu trả 422). Lưu `recon.confirmed_quantity`, ghi tồn kho và `inventory_transactions.change_qty` theo `confirmed_quantity` (trước đây là số camera đếm). Vẫn lưu số trên phiếu (`receipt_total`) và số camera (`camera_total`), người xác nhận, lý do, thời điểm.
4. Giao diện (React): khi chọn "Ghi đè" hiện ô số lượng điền sẵn bằng số camera đếm để nhân viên sửa thành số đã kiểm thủ công; gửi `confirmed_quantity` cùng `override_note`.
5. Kiểm thử: dòng khai 40, camera đếm 143, nhân viên nhập 40 → tồn tăng đúng 40; bản ghi có đủ 40 / 143 / 40.

## B5. Chatbot không bị cắt số lượng, thử lại khi lỗi 429
1. Hàm `get_open_alerts` và `get_recent_discrepancies` (file chatbot): trước khi `limit`, đếm tổng và trả thêm `total_count` và `returned`.
```python
total = q.count()
rows = q.order_by(Alert.created_at.desc()).limit(limit).all()
return {"total_count": total, "returned": len(rows), "alerts": [...]}
```
2. Thêm vào system prompt: "Khi báo số lượng, dùng total_count; không đếm độ dài danh sách trả về."
3. Gói lời gọi `generate_content` bằng `call_with_retry` trong `retry_429.py` (không đổi nhánh chuyển sang chế độ mô phỏng khi vẫn lỗi). Kiểm tra cú pháp theo phiên bản `google-genai` đang cài.
4. Kiểm thử: hỏi "có bao nhiêu cảnh báo đang mở?" khi có nhiều hơn `limit` cảnh báo → câu trả lời dùng `total_count`.

## B4. Hậu xử lý mã lô OCR
Trong hàm hậu xử lý OCR (nơi đọc mã lô, mục "đọc mã lô bằng biểu thức chính quy"), gọi `fix_lot(raw)` từ `fix_lot.py` trên chuỗi mã lô đọc được. Giữ lại cả giá trị thô và giá trị đã sửa để báo cáo "trước/sau". Mở file, xem biểu thức chính quy mã lô hiện có và thay `FORMATS` cho khớp mẫu thật. Hãy cho tôi biết biểu thức đó (cần cho báo cáo), cùng ngưỡng so khớp RapidFuzz hiện dùng (75 hay 0,75).

## B3. Đếm video với cấu hình A–D (L_min và vạch ảo)
1. Tìm hàm đếm video (`grep -rn "model.track" backend`). Copy `count_logic.py` cạnh file đó.
2. Trong vòng lặp theo khung hình, sau khi lọc khung quá lớn (65%): tạo `ctr = Counter(W, H, fps)` trước vòng lặp, gọi `ctr.update(ids, boxes)` mỗi khung; cuối video lấy số đếm bằng `ctr.result(cfg)` với `cfg` là "B", "C" hoặc "D" (mặc định chọn theo kết quả thí nghiệm sau; tạm để "B").
3. Thêm tham số API để chọn cấu hình ("B"/"C"/"D") và trục vạch ("y"/"x"), vị trí vạch. Không đổi hành vi mặc định cho tới khi có kết quả thí nghiệm.
4. Cập nhật `carton_bytetrack.yaml` thành cấu hình B: `track_high_thresh: 0.50, track_low_thresh: 0.10, new_track_thresh: 0.60, match_thresh: 0.8, track_buffer: 150, fuse_score: True` và conf mặc định cho video 0.10 (sau khi tôi xác nhận chọn B/C/D).
5. Kiểm thử: chạy `python run_counting.py --videos videos --gt gt.csv --model best.pt --out ketqua` trên 2 video thử.
