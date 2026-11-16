"""Chạy thực nghiệm chatbot (mục 4.6): 37 câu x 3 lượt qua đúng endpoint POST /chatbot/ask.

KHÔNG sửa logic chatbot. Chỉ:
- trỏ DATABASE_URL sang CSDL thực nghiệm (khôi phục từ bản chụp trước MỖI lượt);
- đếm số request Gemini và số lần retry 429 bằng cách bọc hàm từ bên ngoài (đo đạc, không đổi hành vi);
- ghi log từng lượt hỏi vào log_loi_goi_ham.jsonl.

Chạy (trong thư mục backend):
    python -m thucnghiem.chatbot_chay --out ketqua_chatbot --runs 1,2,3
Có thể chạy tiếp phần dở (bỏ qua các (lượt, câu) đã có kết quả hợp lệ) bằng --tiep-tuc.
"""
import argparse
import json
import os
import subprocess
import sys
import time
from datetime import datetime

PG = r"C:\Program Files\PostgreSQL\18\bin"
DB_TN = "warehouse_db_tn_chatbot"
PG_ENV = dict(os.environ, PGPASSWORD="123456")
PG_ARGS = ["-h", "localhost", "-U", "postgres"]

# Trỏ app sang CSDL thực nghiệm TRƯỚC khi import app (load_dotenv không ghi đè biến đã có)
os.environ["DATABASE_URL"] = f"postgresql+psycopg2://postgres:123456@localhost:5432/{DB_TN}"
os.environ.pop("CHATBOT_MOCK", None)


def restore_db(dump, log):
    t = time.perf_counter()
    subprocess.run([os.path.join(PG, "dropdb"), *PG_ARGS, "--if-exists", "--force", DB_TN], check=True, env=PG_ENV)
    subprocess.run([os.path.join(PG, "createdb"), *PG_ARGS, DB_TN], check=True, env=PG_ENV)
    subprocess.run([os.path.join(PG, "pg_restore"), *PG_ARGS, "-d", DB_TN, "--no-owner", dump], check=True, env=PG_ENV)
    log(f"  Khôi phục {DB_TN} từ {os.path.basename(dump)} ({time.perf_counter() - t:.1f}s)")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default="ketqua_chatbot")
    ap.add_argument("--dump", default=os.path.join("ketqua_chatbot", "csdl_snapshot_20261116.dump"))
    ap.add_argument("--runs", default="1,2,3")
    ap.add_argument("--gian-cach", type=float, default=4.0, help="giây nghỉ giữa 2 câu (tránh 429 theo phút)")
    ap.add_argument("--tiep-tuc", action="store_true")
    args = ap.parse_args()
    runs = [int(x) for x in args.runs.split(",")]
    os.makedirs(args.out, exist_ok=True)
    O = lambda n: os.path.join(args.out, n)
    logf = open(O("run.log"), "a", encoding="utf-8")

    def log(*a):
        s = " ".join(str(x) for x in a)
        print(s, flush=True)
        logf.write(s + "\n"); logf.flush()

    log(f"\n===== Bắt đầu {datetime.now():%Y-%m-%d %H:%M:%S}, lượt {runs} =====")

    # ---- import app SAU khi đặt DATABASE_URL
    from fastapi.testclient import TestClient
    from sqlalchemy import create_engine, text
    import app.chatbot.retry_429 as r429
    import app.chatbot.service as svc
    from google.genai import models as gmodels
    from app.main import app
    from thucnghiem.chatbot_cau_hoi import A, B

    log(f"  Mô hình: {svc.MODEL_NAME}; MAX_TOOL_ROUNDS={svc.MAX_TOOL_ROUNDS}; "
        "GenerateContentConfig chỉ đặt system_instruction + tools (temperature/top_p/top_k/thinking = mặc định của mô hình)")

    counters = {"retry": 0, "request": 0}

    class _CountingTime:  # thay module time trong retry_429: chỉ đếm số lần ngủ-chờ-retry
        @staticmethod
        def sleep(s):
            counters["retry"] += 1
            time.sleep(s)
    r429.time = _CountingTime

    _orig_gc = gmodels.Models.generate_content

    def _counting_gc(self, *a, **k):
        counters["request"] += 1
        return _orig_gc(self, *a, **k)
    gmodels.Models.generate_content = _counting_gc

    client = TestClient(app)  # KHÔNG dùng "with" -> không chạy lifespan (create_all, nạp OCR)

    questions = [dict(id=q["id"], nhom=q["nhom"], cau_hoi=q["cau_hoi"]) for q in A] + \
                [dict(id=i, nhom="B – cần từ chối/không có dữ liệu", cau_hoi=c) for i, c, _, _ in B]

    done = set()
    jl = O("log_loi_goi_ham.jsonl")
    if args.tiep_tuc and os.path.exists(jl):
        for line in open(jl, encoding="utf-8"):
            r = json.loads(line)
            if not r.get("mock") and not r.get("loi"):
                done.add((r["run"], r["id"]))
        log(f"  Tiếp tục: đã có {len(done)} lượt hợp lệ")

    eng = create_engine(os.environ["DATABASE_URL"])
    for run in runs:
        if all((run, q["id"]) in done for q in questions):
            continue
        log(f"\n== Lượt {run} ==")
        restore_db(args.dump, log)
        eng.dispose()
        # đáp án chuẩn tính trên chính CSDL vừa khôi phục
        gts = {}
        with eng.connect() as c:
            for q in A:
                rows = [tuple(r) for r in c.execute(text(q["sql"])).fetchall()]
                txt, pats = q["auto"](rows)
                gts[q["id"]] = dict(dap_an_chuan=txt, mau=pats, rows=[[str(v) for v in r] for r in rows])
            ngay = str(c.execute(text("select current_date")).scalar())
        with open(O(f"dap_an_luot{run}.json"), "w", encoding="utf-8") as f:
            json.dump(dict(ngay_chay=ngay, dap_an=gts), f, ensure_ascii=False, indent=1)

        for q in questions:
            if (run, q["id"]) in done:
                continue
            for attempt in range(1, 4):
                counters.update(retry=0, request=0)
                t = time.perf_counter()
                err, data = None, None
                try:
                    resp = client.post("/chatbot/ask", json={"message": q["cau_hoi"], "history": None})
                    if resp.status_code != 200:
                        err = f"HTTP {resp.status_code}: {resp.text[:300]}"
                    else:
                        data = resp.json()
                except Exception as e:  # noqa: BLE001
                    err = f"{type(e).__name__}: {e}"
                dt = time.perf_counter() - t
                reply = (data or {}).get("reply", "")
                mock = reply.startswith("[MOCK")
                rec = dict(
                    run=run, id=q["id"], nhom=q["nhom"], cau_hoi=q["cau_hoi"], lan_thu=attempt,
                    thoi_diem=datetime.now().isoformat(timespec="seconds"),
                    loi_goi_ham=[dict(ten=tc["tool"], tham_so=tc["input"],
                                      ket_qua=json.dumps(tc["output"], ensure_ascii=False, default=str)[:2000])
                                 for tc in (data or {}).get("tool_calls", [])],
                    tra_loi=reply, thoi_gian_s=round(dt, 3), so_retry_429=counters["retry"],
                    so_request_gemini=counters["request"], loi=err, mock=mock)
                with open(jl, "a", encoding="utf-8") as f:
                    f.write(json.dumps(rec, ensure_ascii=False) + "\n")
                tools = ",".join(x["ten"] for x in rec["loi_goi_ham"]) or "-"
                log(f"  L{run} {q['id']} {dt:5.1f}s req={counters['request']} retry={counters['retry']}"
                    f"{' MOCK' if mock else ''}{' LỖI ' + err if err else ''} | {tools} | {reply[:90]!r}")
                if not mock and not err:
                    break
                if mock and "429" in reply and "per day" in reply.lower():
                    log("  Hết hạn mức THEO NGÀY -> dừng. Chạy lại sau với --tiep-tuc.")
                    sys.exit(2)
                log(f"  -> lượt mock/lỗi bị loại, chờ 65s rồi thử lại (lần {attempt + 1})")
                time.sleep(65)
            time.sleep(args.gian_cach)
    log(f"\n===== Xong {datetime.now():%Y-%m-%d %H:%M:%S} =====")


if __name__ == "__main__":
    main()
