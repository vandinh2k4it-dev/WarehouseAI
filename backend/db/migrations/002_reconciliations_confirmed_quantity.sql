-- 002: thêm cột confirmed_quantity (số nhân viên đã kiểm thủ công khi GHI ĐÈ một dòng lệch).
-- Ba số của một dòng: receipt_total (số phiếu), camera_total (số camera), confirmed_quantity (số xác nhận).
-- Dữ liệu cũ: để NULL, không suy diễn. Tương đương db/migrate_add_confirmed_quantity.py. An toàn để chạy lại.
-- Chạy: psql -h localhost -U postgres -d warehouse_db -f backend/db/migrations/002_reconciliations_confirmed_quantity.sql
BEGIN;
ALTER TABLE reconciliations ADD COLUMN IF NOT EXISTS confirmed_quantity INTEGER;
COMMIT;
