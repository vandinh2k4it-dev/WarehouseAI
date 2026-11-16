"""Thí nghiệm 2x2 (phần 3): sai số đếm camera lan sang quyết định khớp/lệch.

Chạy trên BẢN SAO CSDL warehouse_db_tn_2x2 (khôi phục từ backup), mã đã sửa ở phần 1-2.
Với mỗi video x cấu hình A-D:
  1. Dòng phiếu khai d = Q: start-import -> POST /camera-sessions/{id}/count-video (tải video lên,
     count_config = cấu hình, vạch ảo mặc định của giao diện y@0.5, ngưỡng mặc định 0) => Q_hat, trạng thái.
  2. Các d còn lại (Q±1, Q±2, Q±5; bỏ d<=0): mỗi d một dòng phiếu mới, start-import -> POST /stop với
     counted_quantity = Q_hat vừa đếm. /stop và /count-video dùng CHUNG hàm đối chiếu _finalize_stop,
     nên đây là bước đối chiếu thật của hệ thống, không xử lý lại video, không tự tính tay.
Video tải lên/ video chú thích được ghi vào --workdir (không ghi vào backend/uploads).

    python -m thucnghiem.doichieu_2x2_chay --workdir <thư mục tạm>
"""
import argparse
import csv
import json
import os
import sys
import time
from datetime import datetime

HERE = os.path.dirname(os.path.abspath(__file__))
BACKEND = os.path.abspath(os.path.join(HERE, ".."))
ROOT = os.path.abspath(os.path.join(BACKEND, ".."))
DB = "warehouse_db_tn_2x2"
VIDEOS = ["video1", "video3", "video5", "video6", "video7", "video9", "video10", "video13", "video15", "video16"]
DELTAS = [0, -1, 1, -2, 2, -5, 5]
CONFIGS = ["A", "B", "C", "D"]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--videos", default=os.path.join(ROOT, "video"))
    ap.add_argument("--gt", default=os.path.join(ROOT, "giao_viec_claude", "giao_viec_claude", "gt.csv"))
    ap.add_argument("--out", default=os.path.join(BACKEND, "ketqua_doichieu"))
    ap.add_argument("--workdir", required=True)
    ap.add_argument("--configs", default=",".join(CONFIGS), help="vd D (chỉ chạy lại D)")
    ap.add_argument("--line-axis", default="y", help="y = vạch ngang (mặc định giao diện) | x = vạch dọc")
    ap.add_argument("--line-frac", default="0.5")
    ap.add_argument("--ten-file", default="ket_qua_theo_dong.csv")
    ap.add_argument("--db", default=DB)
    args = ap.parse_args()
    out_csv = os.path.join(args.out, args.ten_file)
    if os.path.exists(out_csv):
        sys.exit(f"{out_csv} đã có — không ghi đè")
    os.makedirs(args.out, exist_ok=True)
    os.makedirs(args.workdir, exist_ok=True)
    logf = open(os.path.join(args.out, "run.log"), "a", encoding="utf-8")

    def log(*a):
        s = " ".join(str(x) for x in a)
        print(s, flush=True)
        logf.write(s + "\n"); logf.flush()

    gt = {r["video"].replace(".mp4", ""): int(float(r["gt"])) for r in csv.DictReader(open(args.gt, encoding="utf-8-sig"))}
    log(f"\n===== Thí nghiệm 2x2 bắt đầu {datetime.now():%Y-%m-%d %H:%M:%S} =====")
    log(f"Số thật Q: {args.gt} -> " + ", ".join(f"{v}={gt[v]}" for v in VIDEOS))

    from thucnghiem.doichieu_chung import restore, make_client
    restore(args.db, log)
    log(f"Cấu hình: {args.configs}; vạch ảo: {args.line_axis}@{args.line_frac}")
    # mô hình: đúng file hệ thống dùng (CARTON_MODEL_PATH trong .env, tương đối với backend/) -> đường dẫn tuyệt đối
    from dotenv import dotenv_values
    mp = dotenv_values(os.path.join(BACKEND, ".env")).get("CARTON_MODEL_PATH") or "yolov8s.pt"
    # Giữ NGUYÊN chuỗi đường dẫn tương đối như hệ thống (được lưu vào model_version, VARCHAR 64);
    # chép đúng file mô hình vào workdir để đường dẫn tương đối trỏ tới cùng file.
    if not os.path.isabs(mp):
        import shutil
        dst = os.path.join(args.workdir, mp)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        shutil.copy2(os.path.join(BACKEND, mp), dst)
    os.environ["CARTON_MODEL_PATH"] = mp
    log(f"Mô hình: {mp} (file {os.path.join(BACKEND, mp)})")
    os.chdir(args.workdir)  # uploads/ của /count-video ghi vào đây
    client, SessionLocal = make_client(args.db)
    from app import models

    s = SessionLocal()
    prod = models.Product(name="SP THỬ 2x2 (đối chiếu)", unit="thùng")
    s.add(prod); s.flush()
    rc = models.ImportReceipt(receipt_code="TEST-2X2", store_location="test", status="ocr_done",
                              received_at=datetime.now(), source_type="manual")
    s.add(rc); s.commit()
    pid, rid = prod.id, rc.id
    s.close()
    n_line = [0]

    def new_line(d):
        s = SessionLocal()
        n_line[0] += 1
        ln = models.ReceiptLineItem(receipt_id=rid, line_no=n_line[0], product_name_raw=f"dòng thử {n_line[0]}",
                                    product_id=pid, quantity=d, batch_code=f"T2X2-{n_line[0]:04d}")
        s.add(ln); s.commit(); i = ln.id; s.close()
        return i

    def start(line_id):
        r = client.post("/camera-sessions/start-import", json={"receipt_line_item_id": line_id})
        assert r.status_code == 200, r.text
        return r.json()["id"]

    def n_alert(recon_id):
        s = SessionLocal()
        n = s.query(models.Alert).filter_by(reconciliation_id=recon_id, alert_type="discrepancy").count()
        s.close()
        return n

    rows = []
    for v in VIDEOS:
        Q = gt[v]
        path = os.path.join(args.videos, f"{v}.mp4")
        ds = [Q + dl for dl in DELTAS if Q + dl > 0]
        bo = [Q + dl for dl in DELTAS if Q + dl <= 0]
        for cfg in args.configs.split(","):
            # (1) d = Q qua /count-video
            lid = new_line(Q); sid = start(lid)
            t = time.perf_counter()
            with open(path, "rb") as f:
                r = client.post(f"/camera-sessions/{sid}/count-video",
                                files={"file": (f"{v}.mp4", f, "video/mp4")},
                                data={"count_config": cfg, "line_axis": args.line_axis, "line_frac": args.line_frac})
            sec = time.perf_counter() - t
            assert r.status_code == 200, (v, cfg, r.status_code, r.text[:400])
            res = r.json()
            q_hat = res["session"]["counted_quantity"]
            rec = res["reconciliation"]
            log(f"{v} Q={Q} cfg={cfg}: Q̂={q_hat} ({res.get('count_config')}, conf {res.get('conf_used')}, "
                f"theo cấu hình {res.get('counts_by_config')}) -> {rec['status']}; {sec:.1f}s"
                + (f"; bỏ d={bo} (<=0)" if bo else ""))
            for d in ds:
                if d == Q:
                    status, recon_id, duong, sid_d = rec["status"], rec["id"], "count-video (đếm video thật)", sid
                else:
                    lid_d = new_line(d); sid_d = start(lid_d)
                    rr = client.post(f"/camera-sessions/{sid_d}/stop", json={"counted_quantity": q_hat})
                    assert rr.status_code == 200, rr.text
                    status, recon_id, duong = rr.json()["reconciliation"]["status"], rr.json()["reconciliation"]["id"], "stop (Q̂ của lần đếm video)"
                nhan = "lệch" if d != Q else "khớp"
                bao = "lệch" if status == "flagged" else "khớp"
                kq = {("lệch", "lệch"): "TP", ("lệch", "khớp"): "FN", ("khớp", "lệch"): "FP", ("khớp", "khớp"): "TN"}[(nhan, bao)]
                rows.append(dict(video=v, cau_hinh=cfg, vach_ao=f"{args.line_axis}@{args.line_frac}", Q=Q, d=d, delta=d - Q, Q_hat=q_hat, trang_thai=status,
                                 alert_phat_sinh=n_alert(recon_id), nhan_that=nhan, he_thong_bao=bao, ket_qua=kq,
                                 duong_doi_chieu=duong, session_id=sid_d, giay_dem_video=round(sec, 1) if d == Q else "",
                                 counts_by_config=json.dumps(res.get("counts_by_config")) if d == Q else ""))
            with open(out_csv + ".tmp", "w", encoding="utf-8-sig", newline="") as f:
                w = csv.DictWriter(f, fieldnames=list(rows[0])); w.writeheader(); w.writerows(rows)
    os.replace(out_csv + ".tmp", out_csv)
    log(f"Xong {datetime.now():%Y-%m-%d %H:%M:%S}: {len(rows)} dòng -> {out_csv}")


if __name__ == "__main__":
    main()
