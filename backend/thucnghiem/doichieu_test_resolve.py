"""Kiểm thử phần 1 (đóng cảnh báo lệch) + phần 2 (ghi đè theo số xác nhận) qua API thật.

Chạy trên bản sao CSDL warehouse_db_tn_resolve (khôi phục từ backup), không đụng CSDL chính:
    python -m thucnghiem.doichieu_test_resolve --out ketqua_doichieu

Mỗi lượt dùng 1 dòng phiếu thử riêng (sản phẩm thử, khai 40). Ghi test_resolve.csv:
số cảnh báo lệch đang mở (open) trước/sau, các cảnh báo khác có đổi không, trạng thái
bản đối chiếu, 3 số (phiếu/camera/xác nhận), tồn kho trước/sau.
"""
import argparse
import csv
import os
from datetime import datetime

from thucnghiem.doichieu_chung import restore, make_client

DB = "warehouse_db_tn_resolve"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default="ketqua_doichieu")
    args = ap.parse_args()
    os.makedirs(args.out, exist_ok=True)
    out_csv = os.path.join(args.out, "test_resolve.csv")
    if os.path.exists(out_csv):
        raise SystemExit(f"{out_csv} đã có — không ghi đè")
    restore(DB)
    client, SessionLocal = make_client(DB)
    from app import models

    db = SessionLocal()
    prod = models.Product(name="SP THỬ ĐỐI CHIẾU (test_resolve)", unit="thùng")
    db.add(prod); db.flush()
    rc = models.ImportReceipt(receipt_code="TEST-RESOLVE", store_location="test", status="ocr_done",
                              received_at=datetime.now(), source_type="manual")
    db.add(rc); db.flush()
    pid, rid = prod.id, rc.id
    db.commit()

    line_no = [0]

    def new_line(qty=40):
        s = SessionLocal()
        line_no[0] += 1
        ln = models.ReceiptLineItem(receipt_id=rid, line_no=line_no[0], product_name_raw=f"SP thử dòng {line_no[0]}",
                                    product_id=pid, quantity=qty, batch_code=f"TRS{line_no[0]:02d}")
        s.add(ln); s.commit(); i = ln.id; s.close()
        return i

    def snapshot():
        s = SessionLocal()
        al = {a.id: a.status for a in s.query(models.Alert).filter(models.Alert.alert_type == "discrepancy")}
        s.close()
        return al

    def n_open(al):
        return sum(1 for v in al.values() if v == "open")

    def stock(line_id):
        s = SessionLocal()
        ln = s.get(models.ReceiptLineItem, line_id)
        inv = s.query(models.Inventory).filter_by(product_id=pid, batch_code=ln.batch_code).first()
        q = float(inv.quantity) if inv else 0.0
        s.close()
        return q

    def recon_of(session_id):
        s = SessionLocal()
        r = s.query(models.Reconciliation).filter_by(session_id=session_id).order_by(models.Reconciliation.id.desc()).first()
        out = dict(recon_status=r.status, receipt_total=float(r.receipt_total), camera_total=r.camera_total,
                   confirmed_quantity=r.confirmed_quantity) if r else {}
        al = s.query(models.Alert).filter_by(reconciliation_id=r.id).first() if r else None
        s.close()
        return out, (al.id if al else None)

    def post(url, js, expect=200):
        r = client.post(url, json=js)
        assert r.status_code == expect, (url, js, r.status_code, r.text[:300])
        return r.json()

    def flagged_session(line_id, counted):
        sess = post("/camera-sessions/start-import", {"receipt_line_item_id": line_id})
        res = post(f"/camera-sessions/{sess['id']}/stop", {"counted_quantity": counted})
        assert res["reconciliation"]["status"] == "flagged", res["reconciliation"]
        return sess["id"]

    rows = []

    def record(phan, luot, loai, duong, line_id, sid, alert_id, before, after, ton0, ton1, ky_vong_ton, extra=""):
        recon, _ = recon_of(sid)
        others_changed = any(before.get(k) != after.get(k) for k in before if k != alert_id)
        giam = n_open(before) - n_open(after)
        ok_alert = giam == 1 and after.get(alert_id) == "resolved" and not others_changed
        ok_ton = (ton1 - ton0) == ky_vong_ton
        ok_3so = True
        if loai.startswith("ghi đè"):
            ok_3so = recon.get("confirmed_quantity") is not None and recon.get("recon_status") == "resolved_override"
        rows.append(dict(
            phan=phan, luot=luot, loai=loai, duong_goi=duong, line_id=line_id, session_id=sid, alert_id=alert_id,
            alert_mo_truoc=n_open(before), alert_mo_sau=n_open(after), giam=giam,
            alert_muc_tieu_sau=after.get(alert_id), alert_khac_bi_doi=int(others_changed),
            recon_status_sau=recon.get("recon_status"), so_phieu=recon.get("receipt_total"),
            so_camera=recon.get("camera_total"), so_xac_nhan=recon.get("confirmed_quantity"),
            ton_truoc=ton0, ton_sau=ton1, ton_tang=ton1 - ton0, ton_tang_ky_vong=ky_vong_ton,
            dat="ĐẠT" if (ok_alert and ok_ton and ok_3so) else "KHÔNG ĐẠT", ghi_chu=extra))
        print(rows[-1])

    # ---- Phần 1a: đếm lại qua /resolve action=recount (rồi đếm lại khớp 40 -> tồn +40 một lần)
    for k in range(1, 4):
        lid = new_line(); ton0 = stock(lid)
        sid = flagged_session(lid, 40 + k)
        _, aid = recon_of(sid); b = snapshot()
        new = post(f"/camera-sessions/{sid}/resolve", {"action": "recount"})
        a = snapshot()
        res = post(f"/camera-sessions/{new['id']}/stop", {"counted_quantity": 40})
        record("1", k, "đếm lại", "POST /resolve action=recount", lid, sid, aid, b, a, ton0, stock(lid), 40,
               f"phiên mới #{new['id']} đếm 40 -> {res['reconciliation']['status']}")
    # ---- Phần 1b: đếm lại qua nút 'Đếm' của giao diện = POST /start-import lần nữa
    for k in range(1, 4):
        lid = new_line(); ton0 = stock(lid)
        sid = flagged_session(lid, 40 - k)
        _, aid = recon_of(sid); b = snapshot()
        new = post("/camera-sessions/start-import", {"receipt_line_item_id": lid})
        a = snapshot()
        res = post(f"/camera-sessions/{new['id']}/stop", {"counted_quantity": 40})
        record("1", 3 + k, "đếm lại", "POST /start-import (nút Đếm trên giao diện)", lid, sid, aid, b, a, ton0, stock(lid), 40,
               f"phiên mới #{new['id']} đếm 40 -> {res['reconciliation']['status']}")
    # ---- Phần 1c: ghi đè (kiểm tra đóng cảnh báo)
    for k in range(1, 4):
        lid = new_line(); ton0 = stock(lid)
        sid = flagged_session(lid, 40 + 5 * k)
        _, aid = recon_of(sid); b = snapshot()
        post(f"/camera-sessions/{sid}/resolve", {"action": "override", "override_note": "test phần 1",
                                                  "confirmed_quantity": 40, "resolved_by": "test"})
        a = snapshot()
        record("1", 6 + k, "ghi đè", "POST /resolve action=override", lid, sid, aid, b, a, ton0, stock(lid), 40,
               "xác nhận = 40")
    # ---- Phần 2: ghi đè thiết kế mới, khai 40, camera 143
    for k, (ten, conf) in enumerate([("(a) xác nhận = số phiếu", 40), ("(b) xác nhận = số camera", 143),
                                     ("(c) xác nhận khác cả hai", 100)], start=1):
        lid = new_line(); ton0 = stock(lid)
        sid = flagged_session(lid, 143)
        _, aid = recon_of(sid); b = snapshot()
        post(f"/camera-sessions/{sid}/resolve", {"action": "override", "override_note": f"test phần 2 {ten}",
                                                  "confirmed_quantity": conf, "resolved_by": "test"})
        a = snapshot()
        record("2", k, f"ghi đè {ten}", "POST /resolve action=override", lid, sid, aid, b, a, ton0, stock(lid), conf,
               "khai 40, camera 143")
    # ---- Phần 2: ràng buộc bắt buộc (không đổi gì khi thiếu)
    lid = new_line(); sid = flagged_session(lid, 143); _, aid = recon_of(sid)
    b = snapshot(); ton0 = stock(lid)
    r1 = client.post(f"/camera-sessions/{sid}/resolve", json={"action": "override", "override_note": "x"})
    r2 = client.post(f"/camera-sessions/{sid}/resolve", json={"action": "override", "confirmed_quantity": 40})
    a = snapshot()
    rows.append(dict(phan="2", luot=4, loai="ghi đè thiếu số xác nhận / thiếu lý do", duong_goi="POST /resolve action=override",
                     line_id=lid, session_id=sid, alert_id=aid, alert_mo_truoc=n_open(b), alert_mo_sau=n_open(a),
                     giam=n_open(b) - n_open(a), alert_muc_tieu_sau=a.get(aid), alert_khac_bi_doi=0,
                     recon_status_sau=recon_of(sid)[0].get("recon_status"), ton_truoc=ton0, ton_sau=stock(lid),
                     ton_tang=stock(lid) - ton0, ton_tang_ky_vong=0,
                     dat="ĐẠT" if (r1.status_code == 422 and r2.status_code == 422 and n_open(a) == n_open(b)
                                   and stock(lid) == ton0) else "KHÔNG ĐẠT",
                     ghi_chu=f"thiếu confirmed_quantity -> HTTP {r1.status_code}; thiếu override_note -> HTTP {r2.status_code}"))
    print(rows[-1])

    with open(out_csv, "w", encoding="utf-8-sig", newline="") as f:
        cols = list(rows[0].keys())
        w = csv.DictWriter(f, fieldnames=cols)
        w.writeheader()
        w.writerows(rows)
    print(f"{sum(r['dat'] == 'ĐẠT' for r in rows)}/{len(rows)} ĐẠT -> {out_csv}")


if __name__ == "__main__":
    main()
