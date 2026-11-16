-- ĐỀ XUẤT (CHƯA CHẠY) — chờ người dùng xác nhận. Không xoá cảnh báo, chỉ đóng.
-- Cảnh báo lệch "mồ côi" = còn open/acknowledged nhưng dòng đã được xử lý
-- (phiên không còn needs_review hoặc bản đối chiếu không còn flagged).
-- Danh sách chi tiết: ketqua_doichieu/canh_bao_mo_coi.csv (101 cảnh báo, đo 16/11/2026):
--   open         + recon flagged    + phiên superseded         : 18  (đếm lại qua nút "Đếm", lỗi đã sửa ở phần 1)
--   open         + recon superseded + phiên superseded         :  2
--   acknowledged + recon superseded + phiên superseded         : 65  (mã cũ đặt 'acknowledged' thay vì đóng)
--   acknowledged + recon resolved_override + phiên resolved_override: 16
-- Sao lưu trước khi chạy: backup/truoc_sua_doichieu.sql
BEGIN;

-- (1) Bản đối chiếu còn 'flagged' nhưng phiên đã được đếm lại -> 'superseded' (18 dòng)
UPDATE reconciliations r
SET status = 'superseded'
FROM camera_count_sessions s
WHERE s.id = r.session_id AND r.status = 'flagged' AND s.status = 'superseded';

-- (2) Đóng cảnh báo lệch của các dòng đã xử lý (101 cảnh báo); resolved_at = thời điểm chạy
UPDATE alerts a
SET status = 'resolved', resolved_at = now()
FROM reconciliations r, camera_count_sessions s
WHERE r.id = a.reconciliation_id AND s.id = r.session_id
  AND a.alert_type = 'discrepancy' AND a.status IN ('open', 'acknowledged')
  AND NOT (r.status = 'flagged' AND s.status = 'needs_review');

-- Kiểm tra trước khi COMMIT: số cảnh báo lệch còn open/acknowledged phải = số phiên needs_review (19)
SELECT (SELECT count(*) FROM alerts WHERE alert_type='discrepancy' AND status IN ('open','acknowledged')) AS canh_bao_con_mo,
       (SELECT count(*) FROM camera_count_sessions WHERE status='needs_review') AS phien_cho_xu_ly;
-- Nếu khớp: COMMIT;  nếu không: ROLLBACK;
