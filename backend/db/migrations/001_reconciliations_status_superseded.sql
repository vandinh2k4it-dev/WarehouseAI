-- 001: cho phép reconciliations.status = 'superseded' (phiên của bản đối chiếu đã được ĐẾM LẠI).
-- Chỉ đổi lược đồ, KHÔNG sửa dữ liệu cũ (dữ liệu cũ xử lý riêng, cần người dùng xác nhận).
-- Tương đương phần ràng buộc của db/migrate_add_recon_superseded.py. An toàn để chạy lại.
-- Chạy: psql -h localhost -U postgres -d warehouse_db -f backend/db/migrations/001_reconciliations_status_superseded.sql
BEGIN;
ALTER TABLE reconciliations DROP CONSTRAINT IF EXISTS reconciliations_status_check;
ALTER TABLE reconciliations ADD CONSTRAINT reconciliations_status_check
    CHECK (status IN ('matched','flagged','resolved_manual','resolved_override','superseded'));
COMMIT;
