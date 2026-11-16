"""Đánh giá OCR đủ 4 trường (tên, số lượng, mã lô, HSD) trên 15 phiếu ảnh số — mục 4.4.

CHỈ đo, không đổi logic pipeline: gọi nguyên ReceiptOCREngine.process_receipt và
postprocess.match_product_name như hệ thống đang chạy.

Biến thể:
  V1  PaddleOCR (phát hiện) + VietOCR (nhận dạng), hậu xử lý đầy đủ (có fix_lot) — mặc định hệ thống
  V2  như V1 nhưng TẮT fix_lot. Pipeline đã trả sẵn cả mã lô thô (batch_code_raw, trước fix_lot)
      lẫn mã lô sau fix_lot (batch_code) từ CÙNG một lần OCR, nên V2 = kết quả OCR của V1 với
      mã lô lấy từ batch_code_raw. Không cần sửa mã hay thêm cờ; tên/số lượng/HSD của V2 trùng V1.
  V3  PaddleOCR đầy đủ (phát hiện + nhận dạng, lang="vi", use_vietocr=False), cùng hậu xử lý V1.

Chạy (trong thư mục backend):
    python -m ocr.eval_ocr_full --out-dir ketqua_ocr
"""
import argparse
import csv
import json
import os
import statistics
import sys
import time
import unicodedata
from collections import Counter, OrderedDict, defaultdict
from datetime import date, datetime

import numpy as np
from rapidfuzz.distance import Levenshtein
from rapidfuzz import fuzz
from scipy.stats import spearmanr

from ocr.ocr_engine import ReceiptOCREngine
from ocr.postprocess import match_product_name

HERE = os.path.dirname(os.path.abspath(__file__))
DG = os.path.join(HERE, "danhgia")
SEED, N_BOOT = 42, 1000
FIELDS = ["ten_tho", "ten_rf_db", "ten_rf_dong", "so_luong", "ma_lo", "hsd"]
FIELD_LABEL = {
    "ten_tho": "Tên (chuỗi OCR thô, trước RapidFuzz)",
    "ten_rf_db": "Tên sau RapidFuzz (danh mục CSDL, đúng sản phẩm)",
    "ten_rf_dong": "Tên sau RapidFuzz (danh mục đóng = 46 tên trên phiếu)",
    "so_luong": "Số lượng", "ma_lo": "Mã lô", "hsd": "HSD",
    "ca_dong_tho": "Cả dòng (tên thô + SL + lô + HSD)",
    "ca_dong_rf": "Cả dòng (tên sau RapidFuzz-CSDL + SL + lô + HSD)",
}


# ---------------------------------------------------------------- tiện ích
class Tee:
    def __init__(self, path):
        self.f = open(path, "w", encoding="utf-8")

    def __call__(self, *a):
        s = " ".join(str(x) for x in a)
        print(s)
        self.f.write(s + "\n")
        self.f.flush()


def nfc(s):
    return unicodedata.normalize("NFC", s or "")


def norm_name(s, use_nfc=True):
    """Chuẩn hóa so sánh tên: (NFC) + bỏ khoảng trắng đầu/cuối + gộp khoảng trắng. Phân biệt hoa/thường và dấu."""
    s = nfc(s) if use_nfc else (s or "")
    return " ".join(s.split())


def norm_lot(s, use_nfc=True):
    """Chuẩn hóa so sánh mã lô: (NFC) + bỏ khoảng trắng. Phân biệt hoa/thường."""
    s = nfc(s) if use_nfc else (s or "")
    return "".join(s.split())


def strip_acc(s):
    s = unicodedata.normalize("NFD", s)
    s = "".join(c for c in s if unicodedata.category(c) != "Mn")
    return s.replace("đ", "d").replace("Đ", "D")


CONFUSIONS = {frozenset(p) for p in [("O", "0"), ("o", "0"), ("I", "1"), ("l", "1"), ("I", "l"),
                                     ("S", "5"), ("B", "8"), ("Z", "2")]}
CONF_LABEL = lambda a, b: "/".join(sorted({a, b}, key=lambda c: (c.isdigit(), c)))


def classify(gt, pred):
    """Phân loại lỗi tự động (theo thứ tự ưu tiên):
    1. pred rỗng                               -> 'thiếu (không đọc được)'
    2. khác nhau chỉ ở hoa/thường               -> 'sai chữ hoa/thường'
    3. bỏ dấu tiếng Việt thì giống nhau         -> 'sai/mất dấu tiếng Việt'
    4. cùng độ dài, mọi vị trí khác đều là cặp nhầm O/0, o/0, I/1, l/1, I/l, S/5, B/8, Z/2
                                                -> 'nhầm X/Y'
    5. pred = gt + ký tự thừa ở cuối/đầu        -> 'thừa ký tự cuối' / 'thừa ký tự đầu'
       pred = gt bị cụt cuối/đầu                -> 'thiếu ký tự cuối' / 'thiếu ký tự đầu'
    6. còn lại                                  -> 'khác'"""
    gt, pred = nfc(gt), nfc(pred)
    if not pred:
        return "thiếu (không đọc được)"
    if pred.casefold() == gt.casefold():
        return "sai chữ hoa/thường"
    if strip_acc(pred) == strip_acc(gt):
        return "sai/mất dấu tiếng Việt"
    if len(pred) == len(gt):
        diffs = [(a, b) for a, b in zip(gt, pred) if a != b]
        if diffs and all(frozenset((a, b)) in CONFUSIONS for a, b in diffs):
            return "nhầm " + ",".join(sorted({CONF_LABEL(a, b) for a, b in diffs}))
    if pred.startswith(gt):
        return "thừa ký tự cuối"
    if pred.endswith(gt):
        return "thừa ký tự đầu"
    if gt.startswith(pred):
        return "thiếu ký tự cuối"
    if gt.endswith(pred):
        return "thiếu ký tự đầu"
    return "khác"


# ---------------------------------------------------------------- dữ liệu
def read_gt(path):
    by = OrderedDict()
    with open(path, encoding="utf-8-sig", newline="") as f:
        for r in csv.DictReader(f):
            r["dong"] = int(r["dong"])
            r["so_luong"] = int(r["so_luong"])
            r["hsd"] = datetime.strptime(r["hsd"], "%d/%m/%Y").date()
            by.setdefault(r["phieu"], []).append(r)
    for rows in by.values():
        rows.sort(key=lambda r: r["dong"])
    return by


def read_catalog(path):
    with open(path, encoding="utf-8-sig", newline="") as f:
        rows = list(csv.DictReader(f))
    return {r["name"]: int(r["product_id"]) for r in rows}


def read_map(path):
    with open(path, encoding="utf-8-sig", newline="") as f:
        return {r["ten_tro_phieu" if "ten_tro_phieu" in r else "ten_tren_phieu"]:
                {int(x) for x in r["product_ids_chap_nhan"].split("|") if x.strip()}
                for r in csv.DictReader(f)}


# ---------------------------------------------------------------- ghép dòng OCR <-> đáp án
def _pair_score(g, ln):
    s = fuzz.ratio(strip_acc(g["ten_san_pham"]).lower(), strip_acc(ln["ten_tho"]).lower()) / 100
    s += 1.0 if ln["so_luong"] == g["so_luong"] else 0
    s += fuzz.ratio(g["ma_lo"], ln["ma_lo_sau"] or "") / 100
    s += 1.0 if ln["hsd"] == g["hsd"] else 0
    return s


def align(gt_rows, ocr_lines):
    """Ghép theo thứ tự nếu số dòng bằng nhau; nếu khác, dùng quy hoạch động
    (Needleman–Wunsch, gap = 0, chỉ ghép cặp có điểm > 1,0/4,0) giữ nguyên thứ tự."""
    n, m = len(gt_rows), len(ocr_lines)
    if n == m:
        return list(range(n))
    S = np.zeros((n + 1, m + 1))
    B = np.zeros((n + 1, m + 1), dtype=int)  # 0 diag, 1 up(gt gap), 2 left(ocr gap)
    for i in range(1, n + 1):
        B[i, 0] = 1
    for j in range(1, m + 1):
        B[0, j] = 2
    for i in range(1, n + 1):
        for j in range(1, m + 1):
            sc = _pair_score(gt_rows[i - 1], ocr_lines[j - 1])
            opts = [(S[i - 1, j - 1] + sc if sc > 1.0 else -1e9, 0), (S[i - 1, j], 1), (S[i, j - 1], 2)]
            S[i, j], B[i, j] = max(opts)
    res = [None] * n
    i, j = n, m
    while i > 0 or j > 0:
        b = B[i, j]
        if b == 0:
            res[i - 1] = j - 1
            i, j = i - 1, j - 1
        elif b == 1:
            i -= 1
        else:
            j -= 1
    return res


# ---------------------------------------------------------------- chạy OCR
def run_engine(use_vietocr, gt, log, warmup_img):
    log(f"  Khởi tạo ReceiptOCREngine(lang='vi', use_vietocr={use_vietocr}) ...")
    eng = ReceiptOCREngine(lang="vi", use_vietocr=use_vietocr)
    t = time.perf_counter()
    eng.process_receipt(warmup_img)
    log(f"  Khởi động (warm-up, không tính) trên {os.path.basename(warmup_img)}: {time.perf_counter() - t:.2f}s")
    out = {}
    for ph, rows in gt.items():
        img = rows[0]["anh"]
        t = time.perf_counter()
        res = eng.process_receipt(img)
        dt = time.perf_counter() - t
        lines = [dict(ten_tho=ln.product_name_raw, so_luong=ln.quantity,
                      ma_lo_tho=ln.batch_code_raw, ma_lo_sau=ln.batch_code, hsd=ln.expiry_date)
                 for ln in res.lines]
        out[ph] = dict(anh=img, giay=dt, raw_text=res.raw_text, lines=lines)
        log(f"  {ph} {os.path.basename(img):8s} {dt:6.2f}s  OCR {len(lines)} dòng / đáp án {len(rows)} dòng")
    return eng, out


def box_heights(eng, img):
    """Chiều cao (px) các box chữ do bộ phát hiện PaddleOCR trả về — dùng ước lượng cỡ chữ."""
    det = eng.det_engine.ocr(img, cls=True, rec=False)
    boxes = det[0] if det else []
    return [max(p[1] for p in b) - min(p[1] for p in b) for b in boxes]


DIGIT_EM = 0.72  # chiều cao chữ số ~0,72 em ở các phông sans phổ biến (DejaVu Sans 0,729; Noto/Open Sans ~0,71)


def digit_heights(eng3, img):
    """Ước lượng cỡ chữ: đo chiều cao NÉT MỰC (px) của các ô chỉ chứa chữ số (số lượng, HSD dd/mm/yyyy).
    Dùng PaddleOCR đầy đủ (eng3.text_ocr) để lấy box + chữ; cắt box, nhị phân Otsu, lấy dải hàng có mực
    liên tục dài nhất. Chữ số không có dấu nên chiều cao chữ số ≈ chiều cao chữ hoa (cap height)."""
    import re as _re
    import cv2
    res = eng3.text_ocr.ocr(img, cls=True)
    im = cv2.imread(img, cv2.IMREAD_GRAYSCALE)
    hs = []
    for block in res or []:
        for box, (text, _) in block:
            t = text.strip()
            if not (_re.fullmatch(r"\d{1,4}", t) or _re.fullmatch(r"\d{2}/\d{2}/\d{4}", t)):
                continue
            xs = [p[0] for p in box]; ys = [p[1] for p in box]
            crop = im[max(0, int(min(ys))):int(max(ys)) + 1, max(0, int(min(xs))):int(max(xs)) + 1]
            if crop.size == 0:
                continue
            _, bw = cv2.threshold(crop, 0, 255, cv2.THRESH_BINARY_INV + cv2.THRESH_OTSU)
            rows = (bw > 0).sum(1) > 0
            best = cur = 0
            for v in rows:
                cur = cur + 1 if v else 0
                best = max(best, cur)
            if best:
                hs.append(best)
    return hs


# ---------------------------------------------------------------- chấm điểm
def score_variant(vname, gt, ocr, lot_key, db_names, db_ids, mapping, closed_names):
    """Trả về list bản ghi mỗi dòng đáp án với dự đoán + đúng/sai từng trường."""
    recs = []
    for ph, rows in gt.items():
        lines = ocr[ph]["lines"]
        idx = align(rows, lines)
        for g, j in zip(rows, idx):
            ln = lines[j] if j is not None else None
            raw_name = ln["ten_tho"] if ln else ""
            m_db, s_db = match_product_name(raw_name, db_names) if ln else (None, 0.0)
            m_cl, s_cl = match_product_name(raw_name, closed_names) if ln else (None, 0.0)
            acc = mapping[g["ten_san_pham"]]
            pid = db_ids.get(m_db) if m_db else None
            lot = (ln[lot_key] if ln else None) or ""
            r = dict(
                bien_the=vname, phieu=ph, dong=g["dong"], ghep_duoc=ln is not None,
                gt_ten=g["ten_san_pham"], gt_sl=g["so_luong"], gt_lo=g["ma_lo"], gt_hsd=g["hsd"],
                p_ten_tho=raw_name, p_ten_rf_db=m_db, p_ten_rf_db_diem=round(s_db, 4),
                p_ten_rf_dong=m_cl, p_sl=ln["so_luong"] if ln else None, p_lo=lot,
                p_hsd=ln["hsd"] if ln else None,
            )
            r["ok_ten_tho"] = norm_name(raw_name) == norm_name(g["ten_san_pham"])
            r["ok_ten_tho_khongNFC"] = norm_name(raw_name, False) == norm_name(g["ten_san_pham"], False)
            r["ok_ten_rf_db"] = (pid in acc) if acc else (ln is not None and m_db is None)
            r["ok_ten_rf_dong"] = m_cl == g["ten_san_pham"]
            r["ok_so_luong"] = r["p_sl"] is not None and float(r["p_sl"]) == float(g["so_luong"])
            r["ok_ma_lo"] = norm_lot(lot) == norm_lot(g["ma_lo"])
            r["ok_ma_lo_khongNFC"] = norm_lot(lot, False) == norm_lot(g["ma_lo"], False)
            r["ok_hsd"] = r["p_hsd"] == g["hsd"]
            r["ok_ca_dong_tho"] = all(r[k] for k in ("ok_ten_tho", "ok_so_luong", "ok_ma_lo", "ok_hsd"))
            r["ok_ca_dong_rf"] = all(r[k] for k in ("ok_ten_rf_db", "ok_so_luong", "ok_ma_lo", "ok_hsd"))
            # CER (Levenshtein ký tự, sau NFC): S+D+I và N
            r["ed_ten_tho"] = Levenshtein.distance(norm_name(raw_name), norm_name(g["ten_san_pham"]))
            ten_rf_str = m_cl if m_cl else raw_name  # hệ thống giữ tên thô khi không khớp được
            r["ed_ten_rf_dong"] = Levenshtein.distance(norm_name(ten_rf_str), norm_name(g["ten_san_pham"]))
            r["ed_ma_lo"] = Levenshtein.distance(norm_lot(lot), norm_lot(g["ma_lo"]))
            r["n_ten"] = len(norm_name(g["ten_san_pham"]))
            r["n_lo"] = len(norm_lot(g["ma_lo"]))
            recs.append(r)
    return recs


ACC_KEYS = ["ok_ten_tho", "ok_ten_rf_db", "ok_ten_rf_dong", "ok_so_luong", "ok_ma_lo", "ok_hsd",
            "ok_ca_dong_tho", "ok_ca_dong_rf"]
CER_KEYS = {"cer_ten_tho": ("ed_ten_tho", "n_ten"), "cer_ten_rf_dong": ("ed_ten_rf_dong", "n_ten"),
            "cer_ma_lo": ("ed_ma_lo", "n_lo")}


def metrics(recs):
    out = {}
    for k in ACC_KEYS:
        out[k] = (sum(r[k] for r in recs), len(recs))
    for k, (e, n) in CER_KEYS.items():
        out[k] = (sum(r[e] for r in recs), sum(r[n] for r in recs))
    return out


def bootstrap(recs, phieu_list, boot_idx):
    by = defaultdict(list)
    for r in recs:
        by[r["phieu"]].append(r)
    # tổng con theo phiếu để tính nhanh
    keys = ACC_KEYS + list(CER_KEYS)
    num = {k: np.array([sum(r[k] for r in by[p]) if k in ACC_KEYS else sum(r[CER_KEYS[k][0]] for r in by[p])
                        for p in phieu_list]) for k in keys}
    den = {k: np.array([len(by[p]) if k in ACC_KEYS else sum(r[CER_KEYS[k][1]] for r in by[p])
                        for p in phieu_list]) for k in keys}
    ci = {}
    for k in keys:
        vals = num[k][boot_idx].sum(1) / den[k][boot_idx].sum(1)
        ci[k] = (float(np.percentile(vals, 2.5)), float(np.percentile(vals, 97.5)))
    return ci


def pct(x):
    return f"{100 * x:.1f}"


def fmt_ci(v, ci):
    return f"{pct(v)} [{pct(ci[0])}–{pct(ci[1])}]"


# ---------------------------------------------------------------- main
def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--gt", default=os.path.join(DG, "dap_an_81dong.csv"))
    ap.add_argument("--catalog", default=os.path.join(DG, "danh_muc_db_v2.csv"))
    ap.add_argument("--map", default=os.path.join(DG, "anh_xa_ten_danh_muc_v2.csv"))
    ap.add_argument("--out-dir", default="ketqua_ocr")
    ap.add_argument("--kiem-tra-xac-dinh", action="store_true",
                    help="chạy V1 thêm 1 lần để kiểm tra kết quả có xác định (deterministic) không")
    args = ap.parse_args()

    if os.path.exists(args.out_dir) and os.listdir(args.out_dir):
        sys.exit(f"Thư mục {args.out_dir} đã có dữ liệu — không ghi đè. Chọn --out-dir khác.")
    os.makedirs(args.out_dir, exist_ok=True)
    O = lambda name: os.path.join(args.out_dir, name)
    log = Tee(O("run.log"))
    log(f"Bắt đầu {datetime.now():%Y-%m-%d %H:%M:%S}")

    gt = read_gt(args.gt)
    n_rows = sum(len(v) for v in gt.values())
    log(f"Đáp án: {len(gt)} phiếu, {n_rows} dòng ({args.gt})")
    assert len(gt) == 15 and n_rows == 81, "Đáp án phải đúng 15 phiếu / 81 dòng"
    db_ids = read_catalog(args.catalog)
    db_names = list(db_ids)
    mapping = read_map(args.map)
    closed_names = sorted({r["ten_san_pham"] for rows in gt.values() for r in rows})
    log(f"Danh mục CSDL: {len(db_names)} sản phẩm; danh mục đóng: {len(closed_names)} tên; ngưỡng RapidFuzz 0,75 (mặc định match_product_name)")

    phieu_list = list(gt)
    rng = np.random.default_rng(SEED)
    boot_idx = rng.integers(0, len(phieu_list), size=(N_BOOT, len(phieu_list)))

    warm = gt[phieu_list[0]][0]["anh"]
    log("\n== V1: PaddleOCR det + VietOCR rec ==")
    eng1, ocr1 = run_engine(True, gt, log, warm)
    det_info = {}
    for ph, rows in gt.items():
        h = box_heights(eng1, rows[0]["anh"])
        from PIL import Image
        W, H = Image.open(rows[0]["anh"]).size
        det_info[ph] = dict(w=W, h=H, box_h_median=statistics.median(h) if h else None, n_box=len(h))
    det_xd = None
    if args.kiem_tra_xac_dinh:
        log("\n== V1 lần 2 (kiểm tra xác định) ==")
        _, ocr1b = run_engine(True, gt, log, warm)
        same = all(json.dumps(ocr1[p]["lines"], default=str) == json.dumps(ocr1b[p]["lines"], default=str)
                   for p in gt)
        det_xd = same
        log(f"  Kết quả 2 lần chạy V1 {'GIỐNG HỆT' if same else 'KHÁC NHAU'}")
    del eng1
    log("\n== V3: PaddleOCR đầy đủ (det + rec, lang=vi) ==")
    eng3, ocr3 = run_engine(False, gt, log, warm)
    log("\n== Ước lượng cỡ chữ (đo chiều cao chữ số, ngoài phần tính thời gian) ==")
    for ph, rows in gt.items():
        hs = digit_heights(eng3, rows[0]["anh"])
        d = statistics.median(hs) if hs else None
        di = det_info[ph]
        di["cao_chu_so_px"] = d
        di["co_chu_px"] = round(d / DIGIT_EM, 1) if d else None
        di["co_chu_pt_96dpi"] = round(d / DIGIT_EM * 72 / 96, 1) if d else None
        log(f"  {ph} {os.path.basename(rows[0]['anh']):8s} {di['w']}x{di['h']}  chữ số cao {d} px (n={len(hs)})"
            f" -> cỡ chữ ≈ {di['co_chu_px']} px ≈ {di['co_chu_pt_96dpi']} pt (quy đổi 96 dpi)")

    for nm, o in (("V1", ocr1), ("V3", ocr3)):
        with open(O(f"ocr_tho_{nm}.json"), "w", encoding="utf-8") as f:
            json.dump(o, f, ensure_ascii=False, indent=1, default=str)

    variants = OrderedDict([
        ("V1", dict(ocr=ocr1, lot="ma_lo_sau", mo_ta="PaddleOCR det + VietOCR rec, hậu xử lý đầy đủ (có fix_lot)")),
        ("V2", dict(ocr=ocr1, lot="ma_lo_tho", mo_ta="V1 nhưng tắt fix_lot (mã lô thô trước fix_lot, cùng lần OCR với V1)")),
        ("V3", dict(ocr=ocr3, lot="ma_lo_sau", mo_ta="PaddleOCR det + rec (lang=vi), hậu xử lý như V1")),
    ])
    all_recs, summ = {}, {}
    for v, cfg in variants.items():
        recs = score_variant(v, gt, cfg["ocr"], cfg["lot"], db_names, db_ids, mapping, closed_names)
        all_recs[v] = recs
        times = [cfg["ocr"][p]["giay"] for p in phieu_list]
        summ[v] = dict(m=metrics(recs), ci=bootstrap(recs, phieu_list, boot_idx),
                       t_mean=statistics.mean(times), t_sd=statistics.stdev(times), mo_ta=cfg["mo_ta"])

    # ---------- tong_hop.csv
    cols = ["bien_the", "mo_ta"]
    for k in ACC_KEYS:
        cols += [f"{k}_dung", f"{k}_tong", f"{k}_pct", f"{k}_ktc95_duoi", f"{k}_ktc95_tren"]
    for k in CER_KEYS:
        cols += [f"{k}_pct", f"{k}_loi", f"{k}_N", f"{k}_ktc95_duoi", f"{k}_ktc95_tren"]
    cols += ["giay_moi_anh_tb", "giay_moi_anh_sd"]
    with open(O("tong_hop.csv"), "w", encoding="utf-8-sig", newline="") as f:
        w = csv.writer(f)
        w.writerow(cols)
        for v, s in summ.items():
            row = [v, s["mo_ta"]]
            for k in ACC_KEYS:
                d, t = s["m"][k]
                row += [d, t, pct(d / t), pct(s["ci"][k][0]), pct(s["ci"][k][1])]
            for k in CER_KEYS:
                e, n = s["m"][k]
                row += [f"{100 * e / n:.2f}", e, n, f"{100 * s['ci'][k][0]:.2f}", f"{100 * s['ci'][k][1]:.2f}"]
            row += [f"{s['t_mean']:.2f}", f"{s['t_sd']:.2f}"]
            w.writerow(row)

    # ---------- theo_truong.csv (kèm gần đúng / sai hẳn)
    near = {}
    with open(O("theo_truong.csv"), "w", encoding="utf-8-sig", newline="") as f:
        w = csv.writer(f)
        w.writerow(["bien_the", "truong", "mo_ta", "dung", "tong", "ty_le_pct", "ktc95_duoi", "ktc95_tren",
                    "sai", "sai_1_ky_tu", "sai_tu_2_ky_tu", "cer_pct", "chuan_hoa"])
        for v, recs in all_recs.items():
            s = summ[v]
            for k in ACC_KEYS:
                fld = k[3:]
                d, t = s["m"][k]
                ed = {"ten_tho": "ed_ten_tho", "ten_rf_dong": "ed_ten_rf_dong", "ma_lo": "ed_ma_lo"}.get(fld)
                wrong = [r for r in recs if not r[k]]
                one = sum(1 for r in wrong if ed and r[ed] == 1) if ed else ""
                two = sum(1 for r in wrong if ed and r[ed] >= 2) if ed else ""
                cer = ""
                ck = {"ten_tho": "cer_ten_tho", "ten_rf_dong": "cer_ten_rf_dong", "ma_lo": "cer_ma_lo"}.get(fld)
                if ck:
                    e, n = s["m"][ck]
                    cer = f"{100 * e / n:.2f}"
                near[(v, fld)] = (one, two)
                chuan = {"ten_tho": "NFC + gộp khoảng trắng; phân biệt hoa/thường và dấu",
                         "ten_rf_db": "sản phẩm RapidFuzz chọn (token_sort_ratio, bỏ dấu, ngưỡng 0,75) thuộc tập ID chấp nhận; tên không có trong danh mục -> đúng khi trả None",
                         "ten_rf_dong": "tên RapidFuzz chọn trong 46 tên trên phiếu == tên đáp án",
                         "so_luong": "giá trị số bằng nhau", "ma_lo": "NFC + bỏ khoảng trắng; phân biệt hoa/thường",
                         "hsd": "ngày (date) bằng nhau sau parse_date",
                         "ca_dong_tho": "4 trường đều đúng (tên thô)", "ca_dong_rf": "4 trường đều đúng (tên sau RapidFuzz-CSDL)"}[fld]
                w.writerow([v, fld, FIELD_LABEL.get(fld, fld), d, t, pct(d / t), pct(s["ci"][k][0]),
                            pct(s["ci"][k][1]), t - d, one, two, cer, chuan])

    # ---------- NFC
    nfc_info = {}
    for v, recs in all_recs.items():
        a = sum(1 for r in recs if not r["ok_ten_tho_khongNFC"]) - sum(1 for r in recs if not r["ok_ten_tho"])
        b = sum(1 for r in recs if not r["ok_ma_lo_khongNFC"]) - sum(1 for r in recs if not r["ok_ma_lo"])
        non_nfc_pred = sum(1 for r in recs if r["p_ten_tho"] != nfc(r["p_ten_tho"]))
        non_nfc_gt = sum(1 for r in recs if r["gt_ten"] != nfc(r["gt_ten"]))
        nfc_info[v] = (a, b, non_nfc_pred, non_nfc_gt)

    # ---------- loi_chi_tiet.csv
    err_rows = []
    fld_map = [("ten_tho", "p_ten_tho", "gt_ten"), ("ten_rf_db", "p_ten_rf_db", "gt_ten"),
               ("so_luong", "p_sl", "gt_sl"), ("ma_lo", "p_lo", "gt_lo"), ("hsd", "p_hsd", "gt_hsd")]
    for v, recs in all_recs.items():
        for r in recs:
            for fld, pk, gk in fld_map:
                if r["ok_" + fld]:
                    continue
                gv, pv = r[gk], r[pk]
                if fld == "so_luong":
                    gs, ps = str(gv), ("" if pv is None else (str(int(pv)) if float(pv).is_integer() else str(pv)))
                elif fld == "hsd":
                    gs, ps = gv.strftime("%d/%m/%Y"), (pv.strftime("%d/%m/%Y") if pv else "")
                else:
                    gs, ps = str(gv), ("" if pv is None else str(pv))
                if not r["ghep_duoc"]:
                    loai = "thiếu dòng (OCR không tách được dòng này)"
                elif fld == "ten_rf_db":
                    loai = "không khớp (dưới ngưỡng 0,75)" if pv is None else "khớp nhầm sản phẩm / khớp khi không có trong danh mục"
                    ps = ps or f"(None, điểm {r['p_ten_rf_db_diem']})"
                else:
                    loai = classify(gs, ps)
                err_rows.append(dict(bien_the=v, phieu=r["phieu"], dong=r["dong"], truong=fld, dap_an=gs,
                                     du_doan=ps, ten_tho_ocr=r["p_ten_tho"], loai_loi=loai,
                                     khoang_cach_ky_tu=(Levenshtein.distance(nfc(ps), nfc(gs)) if fld != "ten_rf_db" else "")))
    with open(O("loi_chi_tiet.csv"), "w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(err_rows[0].keys()) if err_rows else ["bien_the"])
        w.writeheader()
        w.writerows(err_rows)

    # ---------- theo_phieu.csv + tương quan
    tp_rows = []
    for v, recs in all_recs.items():
        by = defaultdict(list)
        for r in recs:
            by[r["phieu"]].append(r)
        for ph in phieu_list:
            rs, di = by[ph], det_info[ph]
            ocr = variants[v]["ocr"][ph]
            el = sum(r["ed_ten_tho"] for r in rs); nl = sum(r["n_ten"] for r in rs)
            eb = sum(r["ed_ma_lo"] for r in rs); nb = sum(r["n_lo"] for r in rs)
            tp_rows.append(dict(
                bien_the=v, phieu=ph, anh=os.path.basename(gt[ph][0]["anh"]), so_phieu_in=gt[ph][0]["so_phieu_in"],
                rong_px=di["w"], cao_px=di["h"],
                cao_chu_so_px=di["cao_chu_so_px"], co_chu_uoc_luong_px=di["co_chu_px"],
                co_chu_uoc_luong_pt_96dpi=di["co_chu_pt_96dpi"],
                cao_chu_trung_vi_px=round(di["box_h_median"], 1) if di["box_h_median"] else "",
                so_dong=len(rs), so_dong_ocr=len(ocr["lines"]),
                dung_ca_dong_tho=sum(r["ok_ca_dong_tho"] for r in rs),
                dung_ca_dong_rf=sum(r["ok_ca_dong_rf"] for r in rs),
                ty_le_dung_ca_dong_tho=round(sum(r["ok_ca_dong_tho"] for r in rs) / len(rs), 4),
                sai_ten_tho=sum(not r["ok_ten_tho"] for r in rs), sai_ten_rf_db=sum(not r["ok_ten_rf_db"] for r in rs),
                sai_so_luong=sum(not r["ok_so_luong"] for r in rs), sai_ma_lo=sum(not r["ok_ma_lo"] for r in rs),
                sai_hsd=sum(not r["ok_hsd"] for r in rs),
                cer_ten_tho_pct=round(100 * el / nl, 2), cer_ma_lo_pct=round(100 * eb / nb, 2),
                cer_ten_va_lo_pct=round(100 * (el + eb) / (nl + nb), 2),
                giay=round(ocr["giay"], 2)))
    with open(O("theo_phieu.csv"), "w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(tp_rows[0].keys()))
        w.writeheader()
        w.writerows(tp_rows)

    corr_lines = ["Tương quan hạng Spearman giữa đặc trưng ảnh và tỷ lệ dòng đúng (theo phiếu, n = 15).",
                  "CẢNH BÁO: cỡ mẫu rất nhỏ (15 phiếu) và nhiều phiếu trùng giá trị (ties) -> p-value chỉ mang tính tham khảo.",
                  "Cỡ chữ: nhóm không nhớ cỡ chữ gốc và ảnh không ghi DPI đáng tin -> ƯỚC LƯỢNG: chiều cao nét mực chữ số (px, trung vị",
                  "  các ô số lượng/HSD) / 0,72 = cỡ chữ (px); quy đổi pt theo 96 dpi chỉ để tham khảo. Kèm chiều cao trung vị box phát hiện (px).",
                  "Độ phân giải: tổng số điểm ảnh (rộng × cao).", ""]
    corr_res = {}
    for v in variants:
        rows = [r for r in tp_rows if r["bien_the"] == v]
        for target in ("ty_le_dung_ca_dong_tho", "cer_ten_va_lo_pct"):
            y = [r[target] for r in rows]
            for feat, x in (("co_chu_uoc_luong_px", [r["co_chu_uoc_luong_px"] for r in rows]),
                            ("cao_chu_trung_vi_px", [r["cao_chu_trung_vi_px"] for r in rows]),
                            ("so_diem_anh", [r["rong_px"] * r["cao_px"] for r in rows])):
                if len(set(y)) < 2:
                    rho, p = float("nan"), float("nan")
                else:
                    res = spearmanr(x, y)
                    rho, p = float(res.statistic), float(res.pvalue)
                corr_res[(v, target, feat)] = (rho, p)
                corr_lines.append(f"{v}  {feat:22s} ~ {target:24s}: rho = {rho:+.3f}, p = {p:.3f}")
        corr_lines.append("")
    with open(O("tuong_quan.txt"), "w", encoding="utf-8") as f:
        f.write("\n".join(corr_lines))

    # ---------- tóm tắt Markdown
    md = ["## Thực nghiệm OCR – 15 phiếu ảnh số, 81 dòng", "",
          "Đơn vị: % (KTC 95% bootstrap theo phiếu, 1.000 lần, seed 42). CER: % ký tự (S+D+I)/N.", "",
          "| Biến thể | Tên thô | Tên sau RF (CSDL) | Tên sau RF (DM đóng) | Số lượng | Mã lô | HSD | Cả dòng (tên thô) | Cả dòng (tên RF) | CER tên thô | CER tên RF (DM đóng) | CER mã lô | giây/ảnh |",
          "|---|---|---|---|---|---|---|---|---|---|---|---|---|"]
    for v, s in summ.items():
        m, ci = s["m"], s["ci"]
        cell = lambda k: f"{m[k][0]}/{m[k][1]} = {fmt_ci(m[k][0] / m[k][1], ci[k])}"
        cerc = lambda k: f"{100 * m[k][0] / m[k][1]:.2f} [{100 * ci[k][0]:.2f}–{100 * ci[k][1]:.2f}]"
        md.append(f"| {v} | " + " | ".join(cell(k) for k in ACC_KEYS) + " | "
                  + " | ".join(cerc(k) for k in CER_KEYS) + f" | {s['t_mean']:.2f} ± {s['t_sd']:.2f} |")
    md += ["", "**Sai 1 ký tự / sai ≥ 2 ký tự** (trong số trường sai):", ""]
    for v in variants:
        md.append(f"- {v}: tên thô {near[(v, 'ten_tho')][0]}/{near[(v, 'ten_tho')][1]}; mã lô {near[(v, 'ma_lo')][0]}/{near[(v, 'ma_lo')][1]}")
    md += ["", "**NFC** (số lỗi biến mất khi chuẩn hóa NFC so với không chuẩn hóa):", ""]
    for v, (a, b, p1, g1) in nfc_info.items():
        md.append(f"- {v}: tên {a}, mã lô {b} (chuỗi OCR không ở dạng NFC: {p1}; đáp án không ở dạng NFC: {g1})")
    md += ["", "**Loại lỗi V1** (trường: loại = số lần):", ""]
    cnt = Counter((e["truong"], e["loai_loi"]) for e in err_rows if e["bien_the"] == "V1")
    for (fld, loai), c in cnt.most_common():
        ex = [e for e in err_rows if e["bien_the"] == "V1" and e["truong"] == fld and e["loai_loi"] == loai][:2]
        md.append(f"- {fld}: {loai} = {c} (vd: " + "; ".join(f"{e['phieu']} d{e['dong']} '{e['dap_an']}' → '{e['du_doan']}'" for e in ex) + ")")
    md += ["", "**Spearman** (n = 15, chỉ tham khảo):", ""]
    for (v, t, feat), (rho, p) in corr_res.items():
        if t == "ty_le_dung_ca_dong_tho":
            md.append(f"- {v}: {feat} ~ tỷ lệ dòng đúng: ρ = {rho:+.3f}, p = {p:.3f}")
    if det_xd is not None:
        md += ["", f"Kiểm tra xác định V1 (chạy 2 lần): {'giống hệt' if det_xd else 'KHÁC'}"]
    with open(O("tom_tat.md"), "w", encoding="utf-8") as f:
        f.write("\n".join(md) + "\n")
    log("\n" + "\n".join(md))
    log(f"\nXong {datetime.now():%Y-%m-%d %H:%M:%S}. Kết quả ở {os.path.abspath(args.out_dir)}")


if __name__ == "__main__":
    main()
