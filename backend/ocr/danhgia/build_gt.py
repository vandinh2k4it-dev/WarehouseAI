"""Dựng đáp án 81 dòng / 15 phiếu ảnh số cho thực nghiệm OCR (mục 4.4).

Nguồn:
- anhHD/Phieu_nhap_hang_tong_hop.xlsx, sheet "Tổng hợp": 14 phiếu (cột "Ảnh số" 1..14)
- anhHD/Phieu_nhap_hang_1.xlsx: phiếu thứ 15 (ảnh h1.png)
Ánh xạ ảnh <-> phiếu (đã kiểm tra bằng mắt trên từng ảnh, trước khi chạy OCR):
    Ảnh số k (k = 1..14)  ->  h{k+1}  (h2..h15)
    Phieu_nhap_hang_1.xlsx ->  h1.png (tiêu đề trên ảnh ghi "#12", ngày 28/02/2026)
Mã phiếu trong đáp án: phieu_NN = hNN (phieu_01 = h1.png ... phieu_15 = h15.png).

Hiệu chỉnh đáp án theo ảnh (ảnh là chuẩn), làm TRƯỚC khi có kết quả OCR:
- h1.png, dòng 8 (Pepsi 330ml): xlsx ghi HSD 2027-12-09, ảnh in "12/09/2027" -> dùng 12/09/2027.
Nguyên tắc (nhóm xác nhận 16/11/2026): đáp án = thông tin in trên ảnh.

Chạy (trong thư mục backend):
    python -m ocr.danhgia.build_gt
"""
import csv
import os
from datetime import date

import openpyxl

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", ".."))
XLSX_DIR = os.path.abspath(os.path.join(ROOT, "..", "..", "anhHD"))  # D:/KhoaLuan/anhHD: xlsx gốc (xlsx trong WarehouseAI/anhHD hỏng)
ANH_DIR = os.path.join(ROOT, "anhHD")  # D:/KhoaLuan/App/WarehouseAI/anhHD: 15 ảnh (giống hệt từng byte bản ở D:/KhoaLuan/anhHD)
OUT_DIR = os.path.dirname(os.path.abspath(__file__))

CORRECTIONS = {  # (phieu, dong) -> {truong: gia_tri}
    ("phieu_01", 8): {"hsd": date(2027, 9, 12)},
}


def _anh_file(k: int) -> str:
    for ext in (".jpg", ".png"):
        p = os.path.join(ANH_DIR, f"h{k}{ext}")
        if os.path.exists(p):
            return p
    raise FileNotFoundError(f"h{k}")


def main():
    rows = []
    wb = openpyxl.load_workbook(os.path.join(XLSX_DIR, "Phieu_nhap_hang_tong_hop.xlsx"), data_only=True)
    ws = wb["Tổng hợp"]
    for r in ws.iter_rows(min_row=5, values_only=True):
        if not isinstance(r[0], int):
            continue
        anh_so, so_phieu, ngay, dai_ly, ten, sl, lo, hsd = r[:8]
        k = anh_so + 1
        rows.append(dict(phieu=f"phieu_{k:02d}", anh=_anh_file(k), so_phieu_in=so_phieu,
                         ten_san_pham=ten, so_luong=sl, ma_lo=lo, hsd=hsd.date(),
                         nguon=f"Phieu_nhap_hang_tong_hop.xlsx / Ảnh số {anh_so}"))
    wb1 = openpyxl.load_workbook(os.path.join(XLSX_DIR, "Phieu_nhap_hang_1.xlsx"), data_only=True)
    for r in wb1.active.iter_rows(min_row=6, values_only=True):
        if r[0] is None or r[1] is None or not isinstance(r[1], (int, float)):
            continue
        rows.append(dict(phieu="phieu_01", anh=_anh_file(1), so_phieu_in="PN#12",
                         ten_san_pham=r[0], so_luong=int(r[1]), ma_lo=r[2], hsd=r[3].date(),
                         nguon="Phieu_nhap_hang_1.xlsx"))

    rows.sort(key=lambda x: x["phieu"])  # sort ổn định: giữ thứ tự dòng trong phiếu
    out, cnt = [], {}
    for x in rows:
        cnt[x["phieu"]] = cnt.get(x["phieu"], 0) + 1
        x["dong"] = cnt[x["phieu"]]
        note = ""
        for f, v in CORRECTIONS.get((x["phieu"], x["dong"]), {}).items():
            note = f"hiệu chỉnh theo ảnh: {f} {x[f]} -> {v}"
            x[f] = v
        x["ghi_chu"] = note
        x["anh"] = x["anh"].replace("\\", "/")
        x["hsd"] = x["hsd"].strftime("%d/%m/%Y")
        out.append(x)

    cols = ["phieu", "dong", "anh", "so_phieu_in", "ten_san_pham", "so_luong", "ma_lo", "hsd", "nguon", "ghi_chu"]
    path = os.path.join(OUT_DIR, "dap_an_81dong.csv")
    with open(path, "w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=cols)
        w.writeheader()
        w.writerows({c: x[c] for c in cols} for x in out)
    print(f"{len(out)} dòng, {len(cnt)} phiếu -> {path}")


if __name__ == "__main__":
    main()
