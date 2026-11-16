"""Migration: thêm trạng thái 'superseded' cho reconciliations.status và
chuyển các bản đối chiếu 'flagged' của phiên ĐÃ ĐẾM LẠI (phiên superseded)
sang 'superseded' — trước đây khi đếm lại, bản đối chiếu cũ vẫn để 'flagged'
nên bị tính nhầm là "lệch chưa xử lý".

Chạy 1 lần (KHÔNG tự chạy khi khởi động server), nên sao lưu CSDL trước:
    python -m db.migrate_add_recon_superseded

Cả migration chạy trong 1 giao dịch: lỗi ở bước nào thì không thay đổi gì.
An toàn để chạy lại — lần sau sẽ cập nhật 0 bản ghi.
"""
from sqlalchemy import text
from app.database import engine

CONSTRAINT_STATEMENTS = [
    "ALTER TABLE reconciliations DROP CONSTRAINT IF EXISTS reconciliations_status_check",
    "ALTER TABLE reconciliations ADD CONSTRAINT reconciliations_status_check "
    "CHECK (status IN ('matched','flagged','resolved_manual','resolved_override','superseded'))",
]

UPDATE_STATEMENT = """
UPDATE reconciliations r
SET status = 'superseded'
FROM camera_count_sessions s
WHERE s.id = r.session_id
  AND r.status = 'flagged'
  AND s.status = 'superseded'
"""

COUNT_BY_STATUS = "SELECT status, count(*) FROM reconciliations GROUP BY status ORDER BY status"


def _counts(conn) -> dict:
    return {status: n for status, n in conn.execute(text(COUNT_BY_STATUS))}


def main():
    with engine.begin() as conn:
        before = _counts(conn)
        print("TRƯỚC:", before)

        for i, stmt in enumerate(CONSTRAINT_STATEMENTS, start=1):
            print(f"[{i}/{len(CONSTRAINT_STATEMENTS)}] {stmt}")
            conn.execute(text(stmt))

        updated = conn.execute(text(UPDATE_STATEMENT)).rowcount
        print(f"Đã chuyển {updated} bản đối chiếu flagged (phiên đã đếm lại) -> superseded")

        after = _counts(conn)
        print("SAU:  ", after)
        if sum(before.values()) != sum(after.values()):
            raise RuntimeError("Tổng số bản ghi thay đổi — huỷ migration.")

    print("\n✅ Migration xong.")


if __name__ == "__main__":
    main()
