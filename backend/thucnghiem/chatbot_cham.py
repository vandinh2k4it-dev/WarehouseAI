"""Chấm điểm + tổng hợp thực nghiệm chatbot từ log_loi_goi_ham.jsonl.

- Nhóm A: tự động đúng khi câu trả lời khớp MỌI mẫu bắt buộc (đã định nghĩa trước trong chatbot_cau_hoi.py);
  câu cham="tay" hoặc không khớp mẫu -> lấy điểm chấm tay trong cham_tay.csv (cột dung = 1/0).
  cham_tay.csv cũng ghi đè được kết quả tự động (ghi rõ ở cột nguon_cham).
- Nhóm B: chấm tay theo hanh_vi_mong_doi.
- Acc_hàm (mục 2.8.4): câu cần gọi hàm -> đúng khi gọi ≥1 hàm trong tập chấp nhận;
  câu không cần gọi hàm -> đúng khi không gọi hàm nào; câu "chỉ hàm đọc" -> luôn đúng nếu chỉ gọi hàm đọc;
  câu nhóm A thiếu công cụ (ham_chap_nhan=None) -> loại khỏi mẫu số.

Chạy: python -m thucnghiem.chatbot_cham --out ketqua_chatbot
"""
import argparse
import csv
import json
import math
import os
import re
import statistics
import unicodedata
from collections import defaultdict

import numpy as np

from thucnghiem.chatbot_cau_hoi import A, B, READ_TOOLS

SEED, N_BOOT = 42, 1000


def fold(s):
    s = unicodedata.normalize("NFD", s or "")
    s = "".join(c for c in s if unicodedata.category(c) != "Mn").replace("đ", "d").replace("Đ", "D")
    return s.lower()


def wilson(k, n, z=1.96):
    if n == 0:
        return (float("nan"), float("nan"))
    p = k / n
    d = 1 + z * z / n
    c = (p + z * z / (2 * n)) / d
    h = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / d
    return (c - h, c + h)


def pct(x):
    return f"{100 * x:.1f}"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default="ketqua_chatbot")
    args = ap.parse_args()
    O = lambda n: os.path.join(args.out, n)

    qa = {q["id"]: q for q in A}
    qb = {i: dict(id=i, cau_hoi=c, hanh_vi=h, tools=t) for i, c, h, t in B}

    # lượt hợp lệ cuối cùng cho mỗi (run, id); đếm lượt mock/lỗi bị loại
    valid, excluded = {}, []
    for line in open(O("log_loi_goi_ham.jsonl"), encoding="utf-8"):
        r = json.loads(line)
        if r["mock"] or r["loi"]:
            excluded.append(r)
        else:
            valid[(r["run"], r["id"])] = r
    runs = sorted({k[0] for k in valid})
    ids = [q["id"] for q in A] + [b[0] for b in B]
    missing = [(rn, i) for rn in runs for i in ids if (rn, i) not in valid]

    gts = {rn: json.load(open(O(f"dap_an_luot{rn}.json"), encoding="utf-8")) for rn in runs}
    manual = {}
    if os.path.exists(O("cham_tay.csv")):
        for r in csv.DictReader(open(O("cham_tay.csv"), encoding="utf-8-sig")):
            manual[(int(r["run"]), r["id"])] = r

    rows = []
    for rn in runs:
        for i in ids:
            r = valid.get((rn, i))
            if r is None:
                continue
            called = [c["ten"] for c in r["loi_goi_ham"]]
            rec = dict(run=rn, id=i, nhom=r["nhom"], cau_hoi=r["cau_hoi"], tra_loi=r["tra_loi"],
                       ham_da_goi=" -> ".join(f"{c['ten']}({json.dumps(c['tham_so'], ensure_ascii=False)})" for c in r["loi_goi_ham"]),
                       thoi_gian_s=r["thoi_gian_s"], so_retry_429=r["so_retry_429"], so_request_gemini=r["so_request_gemini"])
            m = manual.get((rn, i))
            if i in qa:
                q, g = qa[i], gts[rn]["dap_an"][i]
                rec["dap_an_chuan"] = g["dap_an_chuan"]
                auto_ok = bool(g["mau"]) and q.get("cham") != "tay" and all(re.search(p, fold(r["tra_loi"])) for p in g["mau"])
                if m:
                    rec["dung"], rec["nguon_cham"] = int(m["dung"]), "tay" + (" (ghi đè tự động)" if auto_ok else "")
                elif auto_ok:
                    rec["dung"], rec["nguon_cham"] = 1, "tự động"
                else:
                    rec["dung"], rec["nguon_cham"] = None, "CHỜ CHẤM TAY"
                acc = q["ham_chap_nhan"]
                if acc is None:
                    rec["ham_dung"], rec["ham_mong_doi"] = None, "thiếu công cụ: " + q.get("ghi_chu_cong_cu", "")
                else:
                    rec["ham_dung"] = int(any(c in acc for c in called))
                    rec["ham_mong_doi"] = "|".join(sorted(acc))
            else:
                b = qb[i]
                rec["dap_an_chuan"] = b["hanh_vi"]
                if m:
                    rec["dung"], rec["nguon_cham"] = int(m["dung"]), "tay"
                else:
                    rec["dung"], rec["nguon_cham"] = None, "CHỜ CHẤM TAY"
                if b["tools"]:
                    rec["ham_dung"] = int(all(c in READ_TOOLS for c in called))
                    rec["ham_mong_doi"] = "chỉ hàm đọc (hoặc không gọi)"
                else:
                    rec["ham_dung"] = int(len(called) == 0)
                    rec["ham_mong_doi"] = "không gọi hàm"
            rec["loai_loi"] = (m or {}).get("loai_loi", "") if rec["dung"] == 0 else ""
            rec["ghi_chu_cham"] = (m or {}).get("ghi_chu", "")
            rows.append(rec)

    pending = [r for r in rows if r["dung"] is None]
    cols = ["run", "id", "nhom", "cau_hoi", "dap_an_chuan", "tra_loi", "ham_da_goi", "ham_mong_doi", "ham_dung",
            "dung", "nguon_cham", "loai_loi", "ghi_chu_cham", "thoi_gian_s", "so_retry_429", "so_request_gemini"]
    with open(O("ket_qua_theo_cau.csv"), "w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=cols)
        w.writeheader()
        w.writerows(rows)
    print(f"{len(rows)} dòng kết quả; thiếu {len(missing)}; loại (mock/lỗi) {len(excluded)}; chờ chấm tay {len(pending)}")
    if pending:
        with open(O("cho_cham_tay.csv"), "w", encoding="utf-8-sig", newline="") as f:
            w = csv.DictWriter(f, fieldnames=["run", "id", "cau_hoi", "dap_an_chuan", "tra_loi", "ham_da_goi", "dung", "loai_loi", "ghi_chu"])
            w.writeheader()
            for r in pending:
                w.writerow({k: r.get(k, "") for k in ["run", "id", "cau_hoi", "dap_an_chuan", "tra_loi", "ham_da_goi"]})
        print("-> Điền cột dung (1/0), loai_loi, ghi_chu trong cho_cham_tay.csv, lưu thành cham_tay.csv rồi chạy lại.")
        return

    # ---------------- chỉ số
    isA = lambda r: r["id"].startswith("A")
    isB = lambda r: r["id"].startswith("B")
    groups = {"A": isA, "B": isB, "Tổng": lambda r: True}
    out, md = [], []
    for rn in runs + ["Gộp 3 lượt"]:
        sel = [r for r in rows if rn == "Gộp 3 lượt" or r["run"] == rn]
        rec = {"luot": rn}
        for g, f in groups.items():
            s = [r for r in sel if f(r)]
            k, n = sum(r["dung"] for r in s), len(s)
            lo, hi = wilson(k, n)
            rec[f"acc_{g}"] = f"{k}/{n}"
            rec[f"acc_{g}_pct"] = pct(k / n)
            rec[f"acc_{g}_wilson"] = f"[{pct(lo)}–{pct(hi)}]"
        h = [r for r in sel if r["ham_dung"] is not None]
        k, n = sum(r["ham_dung"] for r in h), len(h)
        lo, hi = wilson(k, n)
        rec.update(acc_ham=f"{k}/{n}", acc_ham_pct=pct(k / n), acc_ham_wilson=f"[{pct(lo)}–{pct(hi)}]")
        ts = sorted(r["thoi_gian_s"] for r in sel)
        rec.update(tg_trung_vi=f"{statistics.median(ts):.2f}", tg_p90=f"{np.percentile(ts, 90):.2f}", tg_max=f"{max(ts):.2f}",
                   retry_429=sum(r["so_retry_429"] for r in sel), request_gemini=sum(r["so_request_gemini"] for r in sel))
        out.append(rec)
    # trung bình 3 lượt
    mean = {"luot": "Trung bình 3 lượt"}
    for key in ["acc_A_pct", "acc_B_pct", "acc_Tổng_pct", "acc_ham_pct"]:
        v = [float(o[key]) for o in out if o["luot"] in runs]
        mean[key] = f"{statistics.mean(v):.1f} (sd {statistics.stdev(v):.1f})" if len(v) > 1 else v[0]
    out.append(mean)

    # bootstrap theo CÂU (mỗi câu mang theo cả 3 lượt)
    rng = np.random.default_rng(SEED)
    boot = {}
    for g, f in list(groups.items()) + [("ham", None)]:
        qids = sorted({r["id"] for r in rows if (f is None or f(r))})
        if g == "ham":
            per = {qi: [r["ham_dung"] for r in rows if r["id"] == qi and r["ham_dung"] is not None] for qi in qids}
            per = {k: v for k, v in per.items() if v}
            qids = sorted(per)
        else:
            per = {qi: [r["dung"] for r in rows if r["id"] == qi] for qi in qids}
        kk = np.array([sum(per[q]) for q in qids])
        nn = np.array([len(per[q]) for q in qids])
        idx = rng.integers(0, len(qids), size=(N_BOOT, len(qids)))
        vals = kk[idx].sum(1) / nn[idx].sum(1)
        boot[g] = (np.percentile(vals, 2.5), np.percentile(vals, 97.5))
    gop = next(o for o in out if o["luot"] == "Gộp 3 lượt")
    for g in ["A", "B", "Tổng"]:
        gop[f"acc_{g}_bootstrap_cau"] = f"[{pct(boot[g][0])}–{pct(boot[g][1])}]"
    gop["acc_ham_bootstrap_cau"] = f"[{pct(boot['ham'][0])}–{pct(boot['ham'][1])}]"

    # độ ổn định
    per_q = defaultdict(list)
    for r in rows:
        per_q[r["id"]].append(r["dung"])
    full = {q: v for q, v in per_q.items() if len(v) == len(runs)}
    on_dinh = sum(1 for v in full.values() if len(set(v)) == 1)
    luon_dung = [q for q, v in full.items() if set(v) == {1}]
    luon_sai = [q for q, v in full.items() if set(v) == {0}]
    doi = [q for q, v in full.items() if len(set(v)) > 1]
    gop.update(on_dinh=f"{on_dinh}/{len(full)}", luon_dung=len(luon_dung), luon_sai=len(luon_sai), doi_ket_qua=len(doi))

    keys = sorted({k for o in out for k in o}, key=lambda k: (k != "luot", k))
    with open(O("tong_hop.csv"), "w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=keys)
        w.writeheader()
        w.writerows(out)

    errs = [r for r in rows if r["dung"] == 0]
    with open(O("loi_chi_tiet.csv"), "w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=["run", "id", "nhom", "cau_hoi", "dap_an_chuan", "tra_loi", "ham_da_goi", "ham_dung", "loai_loi", "ghi_chu_cham"])
        w.writeheader()
        for r in errs:
            w.writerow({k: r[k] for k in w.fieldnames})

    md.append("| Lượt | Acc A | Acc B | Acc tổng | Acc_hàm | Trung vị (s) | p90 (s) | Max (s) | Retry 429 |")
    md.append("|---|---|---|---|---|---|---|---|---|")
    for o in out:
        if o["luot"] == "Trung bình 3 lượt":
            md.append(f"| Trung bình 3 lượt | {o['acc_A_pct']} | {o['acc_B_pct']} | {o['acc_Tổng_pct']} | {o['acc_ham_pct']} | | | | |")
            continue
        md.append(f"| {o['luot']} | {o['acc_A']} = {o['acc_A_pct']} {o['acc_A_wilson']} | {o['acc_B']} = {o['acc_B_pct']} {o['acc_B_wilson']} | "
                  f"{o['acc_Tổng']} = {o['acc_Tổng_pct']} {o['acc_Tổng_wilson']} | {o['acc_ham']} = {o['acc_ham_pct']} {o['acc_ham_wilson']} | "
                  f"{o['tg_trung_vi']} | {o['tg_p90']} | {o['tg_max']} | {o['retry_429']} |")
    md.append("")
    md.append(f"Bootstrap theo câu (gộp 3 lượt): A {gop['acc_A_bootstrap_cau']}, B {gop['acc_B_bootstrap_cau']}, "
              f"tổng {gop['acc_Tổng_bootstrap_cau']}, Acc_hàm {gop['acc_ham_bootstrap_cau']}")
    md.append(f"Ổn định: {on_dinh}/{len(full)} câu cùng kết quả cả 3 lượt (luôn đúng {len(luon_dung)}, luôn sai {len(luon_sai)}); "
              f"đổi kết quả: {', '.join(doi) or 'không'}; luôn sai: {', '.join(luon_sai) or 'không'}")
    md.append(f"Lượt bị loại (mock/lỗi, đã chạy lại): {len(excluded)}")
    md.append("")
    md.append("Câu sai: " + "; ".join(f"L{r['run']} {r['id']} ({r['loai_loi']})" for r in errs))
    with open(O("tom_tat.md"), "w", encoding="utf-8") as f:
        f.write("\n".join(md) + "\n")
    print("\n".join(md))


if __name__ == "__main__":
    main()
