"""Migration: thêm cột confirmed_quantity (số nhân viên xác nhận khi ghi đè
dòng lệch, đã kiểm thủ công) vào reconciliations — tồn kho ghi theo số này
thay vì số camera đếm. KHÔNG xoá data cũ; bản ghi cũ để NULL.

Chạy 1 lần sau khi pull code mới về, TRƯỚC khi chạy lại server:
    python -m db.migrate_add_confirmed_quantity

An toàn để chạy lại nhiều lần — có "IF NOT EXISTS".
"""
from sqlalchemy import text
from app.database import engine

STATEMENTS = [
    "ALTER TABLE reconciliations ADD COLUMN IF NOT EXISTS confirmed_quantity INTEGER",
]


def main():
    with engine.begin() as conn:
        for i, stmt in enumerate(STATEMENTS, start=1):
            print(f"[{i}/{len(STATEMENTS)}] {stmt}")
            conn.execute(text(stmt))
    print("\n✅ Migration xong. Có thể `uvicorn app.main:app --reload` lại bình thường.")


if __name__ == "__main__":
    main()
