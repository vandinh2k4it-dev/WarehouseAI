"""Điền ThucNghiem_DemVideo.xlsx từ ketqua/chi_tiet.csv (do run_counting.py tạo).
Chạy:  python dien_excel.py ketqua/chi_tiet.csv ThucNghiem_DemVideo.xlsx ThucNghiem_DaDien.xlsx
Cấu hình A lấy từ cột cfg == "A" (conf 0,30); dòng "A50" (conf 0,50) bị bỏ qua."""
import csv, sys
from openpyxl import load_workbook

src, xlsx, out = sys.argv[1:4]
rows = list(csv.DictReader(open(src, encoding="utf-8-sig")))
vids = []
for r in rows:
    if r["video"] not in vids:
        vids.append(r["video"])
wb = load_workbook(xlsx); ws = wb["Dem_video"]
COL = {"A": (6, 7), "B": (8, 9), "C": (10, 11), "D": (12, 13)}
first = 6
if len(vids) > 20:
    sys.exit("Tối đa 20 video")
for i, v in enumerate(vids):
    r0 = first + i
    ws.cell(r0, 2, v)
    for r in rows:
        if r["video"] != v or r["cfg"] not in COL:
            continue
        ws.cell(r0, 3, float(r["dur"]))
        ws.cell(r0, 5, float(r["gt"]))
        cc, tc = COL[r["cfg"]]
        ws.cell(r0, cc, int(float(r["pred"])))
        ws.cell(r0, tc, float(r["sec"]))
wb.save(out)
print("Đã điền", len(vids), "video vào", out)
