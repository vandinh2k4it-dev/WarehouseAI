"""Đánh giá hậu xử lý mã lô OCR (B4) — xuất CSV mã lô THÔ và mã lô SAU fix_lot
cho từng dòng, so với mã lô đúng (ground truth), đánh dấu các mã còn sai sau
hậu xử lý (dùng cho mục Hạn chế).

Không ghi gì vào CSDL; chỉ chạy OCR trên ảnh phiếu.

Cách dùng (chạy trong thư mục backend):
    python -m ocr.eval_ocr_lot --gt gt_ma_lo.csv --out ketqua_ma_lo.csv

File ground truth (CSV UTF-8, có dòng tiêu đề), mỗi dòng hàng 1 dòng:
    anh,dong,ma_lo_dung[,ten_san_pham]
    uploads/receipts/abc.jpg,1,L008Z,Sữa đặc Ông Thọ
- anh: đường dẫn ảnh phiếu (tương đối với thư mục chạy lệnh, hoặc tuyệt đối)
- dong: số thứ tự dòng hàng trên phiếu, bắt đầu từ 1
Dòng OCR được ghép với ground truth theo THỨ TỰ dòng; phiếu mà OCR đọc ra
số dòng khác ground truth sẽ được ghi chú để kiểm tra tay.
"""
import argparse
import csv
from collections import OrderedDict

from rapidfuzz.distance import Levenshtein

from ocr.ocr_engine import ReceiptOCREngine

OUT_COLUMNS = [
    "anh", "dong", "ten_san_pham_dung", "ten_san_pham_ocr",
    "ma_lo_dung", "ma_lo_tho", "ma_lo_sau_fix_lot",
    "dung_truoc", "dung_sau", "fix_lot_da_sua", "ghi_chu",
]


def _read_gt(path: str) -> "OrderedDict[str, list[dict]]":
    by_image: "OrderedDict[str, list[dict]]" = OrderedDict()
    with open(path, encoding="utf-8-sig", newline="") as f:
        for row in csv.DictReader(f):
            by_image.setdefault(row["anh"].strip(), []).append(row)
    for rows in by_image.values():
        rows.sort(key=lambda r: int(r["dong"]))
    return by_image


def _cer(pred: str, truth: str) -> tuple[int, int]:
    """(số ký tự sai theo khoảng cách Levenshtein, độ dài mã đúng)."""
    return Levenshtein.distance(pred or "", truth), len(truth)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--gt", required=True, help="CSV ground truth: anh,dong,ma_lo_dung[,ten_san_pham]")
    ap.add_argument("--out", required=True, help="CSV kết quả")
    args = ap.parse_args()

    gt = _read_gt(args.gt)
    engine = ReceiptOCREngine(lang="vi")
    out_rows = []
    for image, gt_rows in gt.items():
        lines = engine.process_receipt(image).lines
        note_count = "" if len(lines) == len(gt_rows) else f"OCR đọc {len(lines)} dòng, ground truth {len(gt_rows)} dòng — kiểm tra ghép dòng"
        for i, g in enumerate(gt_rows):
            ln = lines[i] if i < len(lines) else None
            truth = g["ma_lo_dung"].strip()
            raw = (ln.batch_code_raw if ln else None) or ""
            fixed = (ln.batch_code if ln else None) or ""
            ok_before, ok_after = raw == truth, fixed == truth
            notes = [n for n in (
                note_count,
                "" if ln else "OCR không đọc được dòng này",
                f"CÒN SAI sau hậu xử lý: đọc '{fixed}', đúng là '{truth}'" if not ok_after else "",
                "fix_lot sửa SAI một mã vốn đúng" if ok_before and not ok_after else "",
            ) if n]
            out_rows.append({
                "anh": image, "dong": g["dong"],
                "ten_san_pham_dung": (g.get("ten_san_pham") or "").strip(),
                "ten_san_pham_ocr": ln.product_name_raw if ln else "",
                "ma_lo_dung": truth, "ma_lo_tho": raw, "ma_lo_sau_fix_lot": fixed,
                "dung_truoc": int(ok_before), "dung_sau": int(ok_after),
                "fix_lot_da_sua": int(raw != fixed),
                "ghi_chu": "; ".join(notes),
            })

    with open(args.out, "w", encoding="utf-8-sig", newline="") as f:  # utf-8-sig: mở thẳng bằng Excel không lỗi dấu
        w = csv.DictWriter(f, fieldnames=OUT_COLUMNS)
        w.writeheader()
        w.writerows(out_rows)

    n = len(out_rows)
    before = sum(r["dung_truoc"] for r in out_rows)
    after = sum(r["dung_sau"] for r in out_rows)
    e_b = sum(_cer(r["ma_lo_tho"], r["ma_lo_dung"])[0] for r in out_rows)
    e_a = sum(_cer(r["ma_lo_sau_fix_lot"], r["ma_lo_dung"])[0] for r in out_rows)
    chars = sum(len(r["ma_lo_dung"]) for r in out_rows) or 1
    print(f"{len(gt)} phiếu, {n} dòng")
    print(f"Chính xác mã lô: {before}/{n} -> {after}/{n}")
    print(f"CER mã lô: {e_b / chars:.2%} -> {e_a / chars:.2%}")
    wrong = [r for r in out_rows if not r["dung_sau"]]
    print(f"Còn sai sau hậu xử lý: {len(wrong)}")
    for r in wrong:
        print(f"  {r['anh']} dòng {r['dong']}: đọc '{r['ma_lo_sau_fix_lot']}' (thô '{r['ma_lo_tho']}'), đúng '{r['ma_lo_dung']}'")
    print(f"Đã ghi {args.out}")


if __name__ == "__main__":
    main()
