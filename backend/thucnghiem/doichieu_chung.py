"""Dùng chung cho kiểm thử /resolve và thí nghiệm 2x2: chạy trên BẢN SAO CSDL riêng.

- Khôi phục bản sao từ backup/truoc_sua_doichieu.sql (pg_dump dạng SQL) vào DB_TN.
- Xoá push_subscriptions trong bản sao + tắt gửi push trong tiến trình (không gửi thông báo tới thiết bị thật).
- Gọi API thật qua FastAPI TestClient (cùng router/endpoint giao diện dùng), không chạy lifespan.
"""
import os
import subprocess
import time

PG = r"C:\Program Files\PostgreSQL\18\bin"
PG_ENV = dict(os.environ, PGPASSWORD="123456")
PG_ARGS = ["-h", "localhost", "-U", "postgres"]
ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
BACKUP = os.path.join(ROOT, "backup", "truoc_sua_doichieu.sql")


def restore(db_name, log=print):
    t = time.perf_counter()
    subprocess.run([os.path.join(PG, "dropdb"), *PG_ARGS, "--if-exists", "--force", db_name], check=True, env=PG_ENV)
    subprocess.run([os.path.join(PG, "createdb"), *PG_ARGS, db_name], check=True, env=PG_ENV)
    subprocess.run([os.path.join(PG, "psql"), *PG_ARGS, "-q", "-v", "ON_ERROR_STOP=1", "-d", db_name, "-f", BACKUP],
                   check=True, env=PG_ENV, stdout=subprocess.DEVNULL)
    subprocess.run([os.path.join(PG, "psql"), *PG_ARGS, "-q", "-d", db_name, "-c", "DELETE FROM push_subscriptions"],
                   check=True, env=PG_ENV, stdout=subprocess.DEVNULL)
    log(f"Khôi phục {db_name} từ {os.path.relpath(BACKUP, ROOT)} ({time.perf_counter() - t:.1f}s), đã xoá push_subscriptions")


def make_client(db_name):
    """Phải gọi TRƯỚC khi import app ở bất kỳ đâu."""
    os.environ["DATABASE_URL"] = f"postgresql+psycopg2://postgres:123456@localhost:5432/{db_name}"
    from fastapi.testclient import TestClient
    import app.push_service as ps
    ps.send_push_to_all = lambda *a, **k: {"sent": 0, "failed": 0, "removed": 0}
    from app.main import app
    from app.database import SessionLocal
    return TestClient(app), SessionLocal
