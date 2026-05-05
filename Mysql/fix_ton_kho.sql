-- ============================================
-- SCRIPT FIX BẢNG TON_KHO
-- Chạy script này nếu database đã tồn tại và có dữ liệu
-- ============================================

USE hieuthuoc;

-- Thêm các cột còn thiếu vào bảng ton_kho
ALTER TABLE ton_kho
ADD COLUMN IF NOT EXISTS so_lo VARCHAR(100) AFTER thuoc_id,
ADD COLUMN IF NOT EXISTS created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
ADD COLUMN IF NOT EXISTS update_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP;

-- Xóa cột ngay_nhap_kho nếu tồn tại (không còn cần thiết)
-- ALTER TABLE ton_kho DROP COLUMN IF EXISTS ngay_nhap_kho;

-- Cập nhật số lô cho các bản ghi cũ (nếu chưa có)
UPDATE ton_kho
SET so_lo = CONCAT('LO', DATE_FORMAT(COALESCE(created_at, NOW()), '%Y'), '-', LPAD(id, 3, '0'))
WHERE so_lo IS NULL OR so_lo = '';

-- Cập nhật created_at và update_at cho các bản ghi cũ
UPDATE ton_kho
SET created_at = NOW()
WHERE created_at IS NULL;

UPDATE ton_kho
SET update_at = NOW()
WHERE update_at IS NULL;

-- Kiểm tra kết quả
SELECT * FROM ton_kho LIMIT 10;

-- ============================================
-- HOÀN THÀNH FIX BẢNG TON_KHO
-- ============================================
