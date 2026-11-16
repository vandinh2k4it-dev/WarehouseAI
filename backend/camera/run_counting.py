"""Thí nghiệm 4.3.3: đếm thùng trên video với cấu hình A-D và chọn cấu hình theo leave-one-video-out.
Chạy:  python run_counting.py --videos videos --gt gt.csv --model best.pt --out ketqua
gt.csv: cột  video,gt   (tên tệp video, số thùng đếm tay)
Ra: ketqua/chi_tiet.csv (mỗi video x cấu hình), ketqua/tong_hop.csv, ketqua/lovo.csv"""
import argparse, csv, os, time, statistics, tempfile
import cv2
from count_logic import Counter, keep_box

CFG = {  # Bảng 3.11b
    "A": dict(conf=0.30, high=0.25, low=0.10, new=0.25, match=0.7),
    "A50": dict(conf=0.50, high=0.25, low=0.10, new=0.25, match=0.7),
    "B": dict(conf=0.10, high=0.50, low=0.10, new=0.60, match=0.8),
}
# C và D dùng chung tham số của B, chỉ khác hậu xử lý (đếm lại từ cùng lượt chạy)
RUNS = {"A": "A", "A50": "A50", "B": "B"}
REPORT = {"A": ("A", "A"), "A50": ("A50", "A"), "B": ("B", "B"), "C": ("B", "C"), "D": ("B", "D")}


def write_yaml(p, c):
    p.write(f"tracker_type: bytetrack\ntrack_high_thresh: {c['high']}\ntrack_low_thresh: {c['low']}\n"
            f"new_track_thresh: {c['new']}\ntrack_buffer: 150\nmatch_thresh: {c['match']}\nfuse_score: True\n")
    p.flush()


def count_video(model, path, run, axis, frac):
    from ultralytics import YOLO  # noqa
    c = CFG[run]
    cap = cv2.VideoCapture(path)
    fps = cap.get(cv2.CAP_PROP_FPS) or 25.0
    W, H = int(cap.get(3)), int(cap.get(4)); n = int(cap.get(7)); cap.release()
    ctr = Counter(W, H, fps, axis, frac)
    with tempfile.NamedTemporaryFile("w", suffix=".yaml", delete=False) as f:
        write_yaml(f, c); yml = f.name
    t0 = time.time()
    for r in model.track(source=path, stream=True, persist=True, tracker=yml,
                         conf=c["conf"], iou=0.45, verbose=False):
        b = r.boxes
        if b is None or b.id is None:
            continue
        ids = b.id.int().tolist(); xy = b.xyxy.tolist()
        keep = [(i, q) for i, q in zip(ids, xy) if keep_box(*q, W, H)]
        ctr.update([k[0] for k in keep], [k[1] for k in keep])
    sec = time.time() - t0
    os.unlink(yml)
    return ctr, sec, n / fps


def acc(p, g):
    return max(0.0, 1 - abs(p - g) / g) * 100 if g else 0.0


def lovo(rows, cfgs):
    """Với mỗi video để ngoài: chọn cấu hình có MAE thấp nhất trên các video còn lại, đo trên video để ngoài."""
    vids = sorted({r["video"] for r in rows}); out = []
    for v in vids:
        best = min(cfgs, key=lambda k: statistics.mean(abs(r["pred"] - r["gt"]) for r in rows
                                                       if r["cfg"] == k and r["video"] != v))
        r = next(r for r in rows if r["cfg"] == best and r["video"] == v)
        out.append(dict(video=v, chon=best, pred=r["pred"], gt=r["gt"], sai_so=abs(r["pred"] - r["gt"]),
                        acc=acc(r["pred"], r["gt"])))
    return out


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--videos"); ap.add_argument("--gt"); ap.add_argument("--model"); ap.add_argument("--out", default="ketqua")
    ap.add_argument("--axis", default="y"); ap.add_argument("--frac", type=float, default=0.5)
    a = ap.parse_args(); os.makedirs(a.out, exist_ok=True)
    from ultralytics import YOLO
    model = YOLO(a.model)
    gt = {r["video"]: float(r["gt"]) for r in csv.DictReader(open(a.gt, encoding="utf-8-sig"))}
    rows = []
    for v, g in gt.items():
        path = os.path.join(a.videos, v)
        for run in RUNS:
            # Nạp lại mô hình cho mỗi lượt để đặt lại bộ theo dõi. KHÔNG dùng
            # model.predictor = None: mỗi lần track() lại đăng ký thêm callback
            # theo dõi vào cùng đối tượng YOLO, lượt thứ n gọi tracker.update() n lần/khung.
            model = YOLO(a.model)
            ctr, sec, dur = count_video(model, path, run, a.axis, a.frac)
            n_cb = sum(1 for f in model.callbacks["on_predict_postprocess_end"]
                       if getattr(getattr(f, "func", None), "__name__", "") == "on_predict_postprocess_end")
            print(f"[kiem_tra] {v} luot {run}: so callback tracker = {n_cb}", flush=True)
            for name, (r0, post) in REPORT.items():
                if r0 != run: continue
                p = ctr.result(post)
                rows.append(dict(video=v, cfg=name, pred=p, gt=g, abs_err=abs(p - g), acc=acc(p, g),
                                 sec=round(sec, 1), dur=round(dur, 1), ratio=round(sec / dur, 2)))
                print(v, name, p, g, flush=True)
    with open(f"{a.out}/chi_tiet.csv", "w", newline="", encoding="utf-8-sig") as f:
        w = csv.DictWriter(f, rows[0].keys()); w.writeheader(); w.writerows(rows)
    cfgs = ["A", "A50", "B", "C", "D"]
    with open(f"{a.out}/tong_hop.csv", "w", newline="", encoding="utf-8-sig") as f:
        w = csv.writer(f); w.writerow(["cau_hinh", "MAE", "acc_trung_binh_%", "ti_le_thoi_gian_xu_ly"])
        for k in cfgs:
            rr = [r for r in rows if r["cfg"] == k]
            w.writerow([k, round(statistics.mean(r["abs_err"] for r in rr), 2),
                        round(statistics.mean(r["acc"] for r in rr), 1), round(statistics.mean(r["ratio"] for r in rr), 2)])
    sel = lovo(rows, ["B", "C", "D"])
    with open(f"{a.out}/lovo.csv", "w", newline="", encoding="utf-8-sig") as f:
        w = csv.DictWriter(f, sel[0].keys()); w.writeheader(); w.writerows(sel)
    print("LOVO acc TB:", round(statistics.mean(s["acc"] for s in sel), 1), "%  MAE:", round(statistics.mean(s["sai_so"] for s in sel), 2))
