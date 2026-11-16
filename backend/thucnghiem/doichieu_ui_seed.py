"""Tạo dữ liệu minh hoạ cho ảnh chụp form ghi đè (Hình báo cáo), trên bản sao CSDL warehouse_db_tn_ui:
1 phiếu thử, dòng 'Sữa tươi Vinamilk 100% có đường 1L' khai 40, camera đếm 143 -> needs_review.
In ra receipt_id và line_id để mở /import?receipt=..&line=.."""
from datetime import datetime

from thucnghiem.doichieu_chung import restore, make_client

DB = "warehouse_db_tn_ui"


def main():
    restore(DB)
    client, SessionLocal = make_client(DB)
    from app import models
    s = SessionLocal()
    prod = s.query(models.Product).filter(models.Product.name.ilike("Sữa tươi Vinamilk%")).first()
    rc = models.ImportReceipt(receipt_code="PN-MINHHOA", store_location="Kho chính", status="ocr_done",
                              received_at=datetime.now(), source_type="manual")
    s.add(rc); s.flush()
    ln = models.ReceiptLineItem(receipt_id=rc.id, line_no=1, product_name_raw=prod.name, product_id=prod.id,
                                quantity=40, batch_code="L261116A")
    s.add(ln); s.commit()
    rid, lid = rc.id, ln.id
    s.close()
    sid = client.post("/camera-sessions/start-import", json={"receipt_line_item_id": lid}).json()["id"]
    r = client.post(f"/camera-sessions/{sid}/stop", json={"counted_quantity": 143}).json()
    print(f"RECEIPT={rid} LINE={lid} SESSION={sid} STATUS={r['reconciliation']['status']}")


if __name__ == "__main__":
    main()
