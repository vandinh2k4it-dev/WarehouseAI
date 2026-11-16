"""Tính chỉ số thí nghiệm 2x2 từ ketqua_doichieu/ket_qua_theo_dong.csv.

- Bảng nhầm lẫn TP/FN/FP/TN theo cấu hình (gộp mọi video, mọi d); DR = TP/(TP+FN), FAR = FP/(FP+TN).
- KTC 95%: Wilson; bootstrap theo VIDEO (2.000 lần, seed 42, phân vị 2,5–97,5).
- DR theo mức lệch |d−Q| ∈ {1, 2, 5}.
- Kiểm tra: trạng thái hệ thống trả về == quy tắc ngưỡng 0 (Q̂ ≠ d -> lệch).
- Mô phỏng OFFLINE (không phải hành vi đã cài đặt): báo lệch khi |Q̂ − d| > k, k ∈ {0, 1, 2, 5} thùng.
- So Q̂ với lần chạy v2 (giao_viec_claude/.../ketqua_v2/chi_tiet.csv).

    python -m thucnghiem.doichieu_2x2_tinh
"""
import csv
import math
import os
from collections import defaultdict

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
BACKEND = os.path.abspath(os.path.join(HERE, ".."))
OUT = os.path.join(BACKEND, "ketqua_doichieu")
V2 = os.path.join(BACKEND, "..", "giao_viec_claude", "giao_viec_claude", "ketqua_v2", "chi_tiet.csv")
CONFIGS = ["A", "B", "C", "D"]
SEED, N_BOOT = 42, 2000


def wilson(k, n, z=1.96):
    if n == 0:
        return (float("nan"), float("nan"))
    p = k / n
    d = 1 + z * z / n
    c = (p + z * z / (2 * n)) / d
    h = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / d
    return (c - h, c + h)


def pct(x):
    return "" if x != x else f"{100 * x:.1f}"


def conf(rows, flag):
    c = dict(TP=0, FN=0, FP=0, TN=0)
    for r in rows:
        lech = r["d"] != r["Q"]
        bao = flag(r)
        c[("TP" if bao else "FN") if lech else ("FP" if bao else "TN")] += 1
    return c


def boot(rows, flag, videos, rng_idx):
    by = defaultdict(list)
    for r in rows:
        by[r["video"]].append(r)
    per = np.array([[conf(by[v], flag)[k] for k in ("TP", "FN", "FP", "TN")] for v in videos])
    s = per[rng_idx].sum(1)  # (N_BOOT, 4)
    with np.errstate(invalid="ignore", divide="ignore"):
        dr = s[:, 0] / (s[:, 0] + s[:, 1])
        far = s[:, 2] / (s[:, 2] + s[:, 3])
    q = lambda a: (np.nanpercentile(a, 2.5), np.nanpercentile(a, 97.5))
    return q(dr), q(far)


def main():
    import argparse
    ap = argparse.ArgumentParser()
    ap.add_argument("--vao", default="ket_qua_theo_dong.csv",
                    help="1 hoặc nhiều file trong ketqua_doichieu, dạng ten.csv[:CẤU_HÌNH,...], cách nhau dấu ;")
    ap.add_argument("--hau-to", default="", help="hậu tố tên file ra, vd _Dvachdoc")
    args = ap.parse_args()
    rows = []
    for item in args.vao.split(";"):
        ten, _, chon = item.partition(":")
        keep = set(chon.split(",")) if chon else None
        rows += [r for r in csv.DictReader(open(os.path.join(OUT, ten), encoding="utf-8-sig"))
                 if keep is None or r["cau_hinh"] in keep]
    H = args.hau_to
    for r in rows:
        for k in ("Q", "d", "delta", "Q_hat"):
            r[k] = int(r[k])
    videos = sorted({r["video"] for r in rows}, key=lambda v: int(v.replace("video", "")))
    rng = np.random.default_rng(SEED)
    idx = rng.integers(0, len(videos), size=(N_BOOT, len(videos)))
    he_thong = lambda r: r["trang_thai"] == "flagged"

    # kiểm tra nhất quán với quy tắc ngưỡng 0
    lech_quy_tac = [r for r in rows if (r["trang_thai"] == "flagged") != (r["Q_hat"] != r["d"])]
    alert_sai = [r for r in rows if int(r["alert_phat_sinh"]) != (1 if r["trang_thai"] == "flagged" else 0)]

    tong, bang, md = [], [], []
    md.append("| Cấu hình | TP | FN | FP | TN | DR (Wilson) [bootstrap video] | FAR (Wilson) [bootstrap video] | DR |δ|=1 | DR |δ|=2 | DR |δ|=5 |")
    md.append("|---|---|---|---|---|---|---|---|---|---|")
    for cfg in CONFIGS:
        rs = [r for r in rows if r["cau_hinh"] == cfg]
        c = conf(rs, he_thong)
        dr = c["TP"] / (c["TP"] + c["FN"]) if c["TP"] + c["FN"] else float("nan")
        far = c["FP"] / (c["FP"] + c["TN"]) if c["FP"] + c["TN"] else float("nan")
        wdr, wfar = wilson(c["TP"], c["TP"] + c["FN"]), wilson(c["FP"], c["FP"] + c["TN"])
        (bdr, bfar) = boot(rs, he_thong, videos, idx)
        bang.append(dict(cau_hinh=cfg, **c, so_dong=len(rs), so_video=len({r["video"] for r in rs})))
        rec = dict(cau_hinh=cfg, so_video=len({r["video"] for r in rs}), so_dong=len(rs),
                   so_dong_lech=c["TP"] + c["FN"], so_dong_khop=c["FP"] + c["TN"],
                   DR_pct=pct(dr), DR_wilson=f"[{pct(wdr[0])}–{pct(wdr[1])}]", DR_bootstrap_video=f"[{pct(bdr[0])}–{pct(bdr[1])}]",
                   FAR_pct=pct(far), FAR_wilson=f"[{pct(wfar[0])}–{pct(wfar[1])}]", FAR_bootstrap_video=f"[{pct(bfar[0])}–{pct(bfar[1])}]")
        for m in (1, 2, 5):
            sub = [r for r in rs if abs(r["delta"]) == m]
            cm = conf(sub, he_thong)
            n = cm["TP"] + cm["FN"]
            w = wilson(cm["TP"], n)
            rec[f"DR_muc{m}"] = f"{cm['TP']}/{n} = {pct(cm['TP'] / n) if n else ''} [{pct(w[0])}–{pct(w[1])}]"
        tong.append(rec)
        md.append(f"| {cfg} | {c['TP']} | {c['FN']} | {c['FP']} | {c['TN']} | {pct(dr)} {rec['DR_wilson']} {rec['DR_bootstrap_video']} | "
                  f"{pct(far)} {rec['FAR_wilson']} {rec['FAR_bootstrap_video']} | {rec['DR_muc1']} | {rec['DR_muc2']} | {rec['DR_muc5']} |")

    with open(os.path.join(OUT, f"bang_2x2{H}.csv"), "w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(bang[0])); w.writeheader(); w.writerows(bang)
    with open(os.path.join(OUT, f"tong_hop{H}.csv"), "w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(tong[0])); w.writeheader(); w.writerows(tong)

    # mô phỏng ngưỡng tuyệt đối k (offline)
    mp, md2 = [], ["", "Mô phỏng OFFLINE (không phải hành vi đã cài đặt): báo lệch khi |Q̂ − d| > k thùng", "",
                   "| Cấu hình | k | TP | FN | FP | TN | DR | FAR |", "|---|---|---|---|---|---|---|---|"]
    for cfg in CONFIGS:
        rs = [r for r in rows if r["cau_hinh"] == cfg]
        for k in (0, 1, 2, 5):
            c = conf(rs, lambda r, k=k: abs(r["Q_hat"] - r["d"]) > k)
            dr = c["TP"] / (c["TP"] + c["FN"]); far = c["FP"] / (c["FP"] + c["TN"])
            wd, wf = wilson(c["TP"], c["TP"] + c["FN"]), wilson(c["FP"], c["FP"] + c["TN"])
            mp.append(dict(cau_hinh=cfg, k=k, **c, DR_pct=pct(dr), DR_wilson=f"[{pct(wd[0])}–{pct(wd[1])}]",
                           FAR_pct=pct(far), FAR_wilson=f"[{pct(wf[0])}–{pct(wf[1])}]", ghi_chu="mô phỏng offline từ Q̂, không phải hành vi đã cài đặt"))
            md2.append(f"| {cfg} | {k} | {c['TP']} | {c['FN']} | {c['FP']} | {c['TN']} | {pct(dr)} {mp[-1]['DR_wilson']} | {pct(far)} {mp[-1]['FAR_wilson']} |")
    with open(os.path.join(OUT, f"mo_phong_nguong{H}.csv"), "w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(mp[0])); w.writeheader(); w.writerows(mp)

    # Q̂ theo video x cấu hình + so với v2
    v2 = {}
    if os.path.exists(V2):
        for r in csv.DictReader(open(V2, encoding="utf-8-sig")):
            v2[(r["video"].replace(".mp4", ""), r["cfg"])] = int(float(r["pred"]))
    qh, md3 = [], ["", "Q̂ theo video (so với lần chạy v2)", "", "| Video | Q | " + " | ".join(f"Q̂ {c} (v2)" for c in CONFIGS) + " |",
                   "|---|---|" + "---|" * len(CONFIGS)]
    for v in videos:
        r0 = {c: next(r for r in rows if r["video"] == v and r["cau_hinh"] == c) for c in CONFIGS}
        cells = []
        for c in CONFIGS:
            a, b = r0[c]["Q_hat"], v2.get((v, c))
            qh.append(dict(video=v, Q=r0[c]["Q"], cau_hinh=c, Q_hat=a, Q_hat_v2=b, khac_v2=int(b is not None and a != b)))
            cells.append(f"{a} ({b})" + (" ≠" if b is not None and a != b else ""))
        md3.append(f"| {v} | {r0['A']['Q']} | " + " | ".join(cells) + " |")
    with open(os.path.join(OUT, f"q_hat_theo_video{H}.csv"), "w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(qh[0])); w.writeheader(); w.writerows(qh)

    duong = defaultdict(int)
    for r in rows:
        duong[r["duong_doi_chieu"]] += 1
    md.insert(0, f"{len(videos)} video, {len(rows)} dòng ({len(rows) // len(CONFIGS)} dòng/cấu hình); "
                 f"đường đối chiếu: " + "; ".join(f"{k}: {v}" for k, v in duong.items()))
    md.insert(1, f"Kiểm tra: trạng thái hệ thống khác quy tắc ngưỡng 0 (Q̂≠d) ở {len(lech_quy_tac)} dòng; "
                 f"số alert không khớp trạng thái: {len(alert_sai)} dòng; Q̂ khác v2: {sum(x['khac_v2'] for x in qh)}/{len(qh)}")
    md.insert(2, "")
    txt = "\n".join(md + md2 + md3) + "\n"
    open(os.path.join(OUT, f"tom_tat{H}.md"), "w", encoding="utf-8").write(txt)
    print(txt)


if __name__ == "__main__":
    main()
