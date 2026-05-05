-- =====================================================================
-- Hiệu thuốc — schema + dữ liệu mẫu (đồng bộ codebase Spring Boot trong repo)
-- Tạo lại file: python3 Mysql/build_deploy_sql.py
--
-- mysql -h HOST -P PORT -u USER -p < hieuthuoc_schema_and_seed_for_deploy.sql
--
-- Khác mySQL.sql gốc / insert cũ:
--   • thuoc.avatar (entity Thuoc)
--   • nha_san_xuat.ma_nsx
--   • don_hang: VARCHAR enum Java; thêm giam_gia, thanh_toán, created_at, update_at
--   • hoa_don: cột thanh_toán VARCHAR
-- =====================================================================

DROP DATABASE IF EXISTS hieuthuoc;
CREATE DATABASE hieuthuoc CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE hieuthuoc;

-- Bảng danh_muc_thuoc
CREATE TABLE danh_muc_thuoc (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten_danh_muc VARCHAR(255) NOT NULL,
    mo_ta TEXT
);

-- Bảng loai_thuoc
CREATE TABLE loai_thuoc (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten_loai VARCHAR(255) NOT NULL,
    mo_ta TEXT,
    danh_muc_thuoc_id INT,
    FOREIGN KEY (danh_muc_thuoc_id) REFERENCES danh_muc_thuoc(id)
);

-- Bảng nha_san_xuat
CREATE TABLE nha_san_xuat (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ma_nsx VARCHAR(255),
    ten_nha_san_xuat VARCHAR(255) NOT NULL,
    nuoc_san_xuat VARCHAR(100),
    dia_chi VARCHAR(255),
    so_dien_thoai VARCHAR(20),
    email VARCHAR(255)
);

-- Bảng nha_cung_cap
CREATE TABLE nha_cung_cap (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten_nha_cung_cap VARCHAR(255) NOT NULL,
    dia_chi VARCHAR(255),
    so_dien_thoai VARCHAR(20),
    email VARCHAR(255)
);

-- Bảng doi_tuong
CREATE TABLE doi_tuong (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten_doi_tuong VARCHAR(255),
    mo_ta TEXT
);

-- Bảng nhom_quyen
CREATE TABLE nhom_quyen (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten_nhom_quyen VARCHAR(255) NOT NULL,
    mo_ta TEXT
);

-- Bảng chuc_nang
CREATE TABLE chuc_nang (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten_chuc_nang VARCHAR(255) NOT NULL,
    hanh_dong VARCHAR(255),
    mo_ta TEXT
);

-- Bảng khuyen_mai
CREATE TABLE khuyen_mai (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten_khuyen_mai VARCHAR(255),
    mo_ta TEXT,
    ngay_bat_dau DATE,
    ngay_ket_thuc DATE,
    trang_thai BOOLEAN DEFAULT TRUE
);

-- Bảng thuoc
CREATE TABLE thuoc (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten_thuoc VARCHAR(255) NOT NULL,
    ma_thuoc VARCHAR(255) UNIQUE NOT NULL,
    ma_vach VARCHAR(255),
    loai_thuoc_id INT,
    nha_san_xuat_id INT,
    danh_muc_thuoc_id INT,
    don_vi VARCHAR(50),
    che_bao VARCHAR(100),
    quy_cach VARCHAR(255),
    so_dang_ky VARCHAR(100),
    han_su_dung DATE,
    gia_nhap DECIMAL(10, 2),
    gia_ban DECIMAL(10, 2),
    so_luong_ton INT,
    nguong_canh_bao INT,
    avatar VARCHAR(255),
    cong_dung TEXT,
    chi_dinh TEXT,
    chong_chi_dinh TEXT,
    doi_tuong_sd TEXT,
    huong_dan_su_dung TEXT,
    mo_ta_ngan TEXT,
    trang_thai BOOLEAN DEFAULT TRUE,
    ghi_chu TEXT,
    FOREIGN KEY (loai_thuoc_id) REFERENCES loai_thuoc(id),
    FOREIGN KEY (nha_san_xuat_id) REFERENCES nha_san_xuat(id),
    FOREIGN KEY (danh_muc_thuoc_id) REFERENCES danh_muc_thuoc(id)
);

-- Bảng thanh_phan_thuoc
CREATE TABLE thanh_phan_thuoc (
    id INT AUTO_INCREMENT PRIMARY KEY,
    thuoc_id INT,
    ten_thanh_phan VARCHAR(255),
    ham_luong VARCHAR(100),
    don_vi VARCHAR(50),
    FOREIGN KEY (thuoc_id) REFERENCES thuoc(id)
);

-- Bảng ton_kho
CREATE TABLE ton_kho (
    id INT AUTO_INCREMENT PRIMARY KEY,
    thuoc_id INT,
    so_lo VARCHAR(100),
    han_su_dung DATE,
    so_luong INT,
    vi_tri VARCHAR(100),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (thuoc_id) REFERENCES thuoc(id)
);

-- Bảng doi_tuong_sd_thuoc
CREATE TABLE doi_tuong_sd_thuoc (
    id INT AUTO_INCREMENT PRIMARY KEY,
    thuoc_id INT,
    doi_tuong_id INT,
    FOREIGN KEY (thuoc_id) REFERENCES thuoc(id),
    FOREIGN KEY (doi_tuong_id) REFERENCES doi_tuong(id)
);

-- Bảng chi_tiet_khuyen_mai
CREATE TABLE chi_tiet_khuyen_mai (
    id INT AUTO_INCREMENT PRIMARY KEY,
    khuyen_mai_id INT,
    thuoc_id INT,
    phan_tram_giam DECIMAL(5, 2),
    ngay_bat_dau DATE,
    ngay_ket_thuc DATE,
    trang_thai BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (khuyen_mai_id) REFERENCES khuyen_mai(id),
    FOREIGN KEY (thuoc_id) REFERENCES thuoc(id)
);

-- Bảng chi_tiet_chuc_nang
CREATE TABLE chi_tiet_chuc_nang (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nhom_quyen_id INT,
    chuc_nang_id INT,
    FOREIGN KEY (nhom_quyen_id) REFERENCES nhom_quyen(id),
    FOREIGN KEY (chuc_nang_id) REFERENCES chuc_nang(id)
);

-- Bảng nguoi_dung
CREATE TABLE nguoi_dung (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten_dang_nhap VARCHAR(255) UNIQUE NOT NULL,
    mat_khau VARCHAR(255) NOT NULL,
    ho_ten VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    dia_chi VARCHAR(255),
    so_dien_thoai VARCHAR(20),
    trang_thai BOOLEAN DEFAULT TRUE,
    avatar VARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Bảng chi_tiet_nhom_quyen
CREATE TABLE chi_tiet_nhom_quyen(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nguoi_dung_id INT,
    nhom_quyen_id INT,
    FOREIGN KEY (nguoi_dung_id) REFERENCES nguoi_dung(id),
    FOREIGN KEY (nhom_quyen_id) REFERENCES nhom_quyen(id)
);

-- Bảng gio_hang
CREATE TABLE gio_hang (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nguoi_dung_id INT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (nguoi_dung_id) REFERENCES nguoi_dung(id)
);

-- Bảng chi_tiet_gio_hang
CREATE TABLE chi_tiet_gio_hang (
    id INT AUTO_INCREMENT PRIMARY KEY,
    gio_hang_id INT,
    thuoc_id INT,
    so_luong INT,
    don_gia DECIMAL(10, 2),
    FOREIGN KEY (gio_hang_id) REFERENCES gio_hang(id),
    FOREIGN KEY (thuoc_id) REFERENCES thuoc(id)
);

-- don_hang — VARCHAR enum theo code (TrangThaiGiaoHangConverter + EnumType.STRING)
CREATE TABLE don_hang (
    id INT AUTO_INCREMENT PRIMARY KEY,
    khach_hang_id INT,
    nguoi_dung_id INT,
    ten_khach_hang VARCHAR(255),
    so_dien_thoai VARCHAR(20),
    dia_chi VARCHAR(255),
    email VARCHAR(255),
    ngay_lap DATE,
    giam_gia DECIMAL(10, 2) DEFAULT 0,
    tong_tien DECIMAL(10, 2),
    trang_thai_giao_hang VARCHAR(40),
    ngay_giao DATE,
    phuong_thuc_thanh_toan VARCHAR(40),
    trang_thai_thanh_toan VARCHAR(40),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (khach_hang_id) REFERENCES nguoi_dung(id),
    FOREIGN KEY (nguoi_dung_id) REFERENCES nguoi_dung(id)
);

-- Bảng chi_tiet_don_hang
CREATE TABLE chi_tiet_don_hang (
    id INT AUTO_INCREMENT PRIMARY KEY,
    don_hang_id INT,
    thuoc_id INT,
    so_luong INT,
    don_gia DECIMAL(10, 2),
    FOREIGN KEY (don_hang_id) REFERENCES don_hang(id),
    FOREIGN KEY (thuoc_id) REFERENCES thuoc(id)
);

-- Bảng hoa_don
CREATE TABLE hoa_don (
    id INT AUTO_INCREMENT PRIMARY KEY,
    don_hang_id INT,
    khach_hang_id INT,
    nguoi_dung_id INT,
    ngay_lap DATE,
    tong_tien DECIMAL(10, 2),
    tien_thue DECIMAL(10, 2),
    giam_gia DECIMAL(10, 2),
    tong_tien_thanh_toan DECIMAL(10, 2),
    phuong_thuc_thanh_toan VARCHAR(40),
    trang_thai_thanh_toan VARCHAR(40),
    ngay_thanh_toan DATETIME,
    ghi_chu TEXT,
    FOREIGN KEY (don_hang_id) REFERENCES don_hang(id),
    FOREIGN KEY (khach_hang_id) REFERENCES nguoi_dung(id),
    FOREIGN KEY (nguoi_dung_id) REFERENCES nguoi_dung(id)
);

-- Bảng phieu_nhap
CREATE TABLE phieu_nhap (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nha_cung_cap_id INT,
    nguoi_dung_id INT,
    ngay_nhap DATE,
    tong_tien DECIMAL(10, 2),
    FOREIGN KEY (nha_cung_cap_id) REFERENCES nha_cung_cap(id),
    FOREIGN KEY (nguoi_dung_id) REFERENCES nguoi_dung(id)
);

-- Bảng chi_tiet_phieu_nhap
CREATE TABLE chi_tiet_phieu_nhap (
    id INT AUTO_INCREMENT PRIMARY KEY,
    phieu_nhap_id INT,
    thuoc_id INT,
    han_su_dung DATE,
    so_luong INT,
    don_gia DECIMAL(10, 2),
    FOREIGN KEY (phieu_nhap_id) REFERENCES phieu_nhap(id),
    FOREIGN KEY (thuoc_id) REFERENCES thuoc(id)
);

-- Bảng danh_gia
CREATE TABLE danh_gia (
    id INT AUTO_INCREMENT PRIMARY KEY,
    thuoc_id INT,
    nguoi_dung_id INT,
    danh_gia_id INT,
    danh_gia TEXT,
    diem_so INT CHECK (diem_so BETWEEN 1 AND 5),
    ngay_danh_gia DATE,
    FOREIGN KEY (thuoc_id) REFERENCES thuoc(id),
    FOREIGN KEY (nguoi_dung_id) REFERENCES nguoi_dung(id),
    FOREIGN KEY (danh_gia_id) REFERENCES danh_gia(id)
);

-- Bảng thong_bao
CREATE TABLE thong_bao (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tieu_de VARCHAR(255) NOT NULL,
    noi_dung TEXT NOT NULL,
    avatar VARCHAR(255),
    link_lien_ket VARCHAR(255),
    loai_thong_bao VARCHAR(50),
    trang_thai BOOLEAN DEFAULT FALSE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Bảng nguoi_nhan_thong_bao (join table)
CREATE TABLE nguoi_nhan_thong_bao (
    thong_bao_id INT,
    nguoi_dung_id INT,
    PRIMARY KEY (thong_bao_id, nguoi_dung_id),
    FOREIGN KEY (thong_bao_id) REFERENCES thong_bao(id),
    FOREIGN KEY (nguoi_dung_id) REFERENCES nguoi_dung(id)
);

-- Bảng tuong_tac_thuoc
CREATE TABLE tuong_tac_thuoc (
    id INT AUTO_INCREMENT PRIMARY KEY,
    thuoc_id_1 INT,
    thuoc_id_2 INT,
    muc_do VARCHAR(50),
    co_che TEXT,
    hau_qua TEXT,
    xu_tri TEXT,
    FOREIGN KEY (thuoc_id_1) REFERENCES thuoc(id),
    FOREIGN KEY (thuoc_id_2) REFERENCES thuoc(id)
);

-- Bảng lich_su_hoat_dong
CREATE TABLE lich_su_hoat_dong (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nguoi_dung_id INT,
    hanh_dong VARCHAR(255),
    doi_tuong VARCHAR(255),
    doi_tuong_id INT,
    chi_tiet TEXT,
    thoi_gian DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (nguoi_dung_id) REFERENCES nguoi_dung(id)
);


-- ============================================
-- INSERT DATA TEST - HỆ THỐNG QUẢN LÝ HIỆU THUỐC
-- ============================================

-- 1. NHÓM QUYỀN
INSERT INTO nhom_quyen (id, ten_nhom_quyen, mo_ta) VALUES
(1, 'ROLE_ADMIN', 'Quản trị viên hệ thống'),
(2, 'ROLE_STAFF', 'Nhân viên bán hàng'),
(3, 'ROLE_CUSTOMER', 'Khách hàng');

-- 2. CHỨC NĂNG
INSERT INTO chuc_nang (id, ten_chuc_nang, mo_ta) VALUES
(1, 'Quản lý thuốc', 'Quản lý danh sách thuốc'),
(2, 'Quản lý đơn hàng', 'Quản lý đơn hàng'),
(3, 'Quản lý khách hàng', 'Quản lý thông tin khách hàng'),
(4, 'Quản lý nhập hàng', 'Quản lý phiếu nhập'),
(5, 'Xem báo cáo', 'Xem báo cáo thống kê'),
(6, 'Mua hàng', 'Đặt hàng và thanh toán');

-- 3. CHI TIẾT CHỨC NĂNG (Phân quyền)
INSERT INTO chi_tiet_chuc_nang (nhom_quyen_id, chuc_nang_id) VALUES
-- Admin có tất cả quyền
(1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (1, 6),
-- Staff có quyền hạn vừa phải
(2, 1), (2, 2), (2, 3), (2, 4),
-- Customer chỉ được mua hàng
(3, 6);

-- 4. NGƯỜI DÙNG (Mật khẩu: 123456 - đã mã hóa BCrypt)
INSERT INTO nguoi_dung (id, ten_dang_nhap, mat_khau, ho_ten, email, dia_chi, so_dien_thoai, trang_thai, created_at, avatar) VALUES
(1, 'admin', '$2a$10$I2/isWPaMRkXvVcRJkXksu6w0/1GgYbGyvwSNgxULi6mxx2d8ntTC', 'Quản trị viên', 'admin@hieuthuoc.com', 'Hà Nội', '0987654321', true, '2024-01-01 08:00:00', null),
(2, 'nhanvien1', '$2a$10$I2/isWPaMRkXvVcRJkXksu6w0/1GgYbGyvwSNgxULi6mxx2d8ntTC', 'Nguyễn Văn An', 'nhanvien1@hieuthuoc.com', 'Hà Nội', '0912345678', true, '2024-01-15 08:00:00', null),
(3, 'khachhang1', '$2a$10$I2/isWPaMRkXvVcRJkXksu6w0/1GgYbGyvwSNgxULi6mxx2d8ntTC', 'Trần Thị Bình', 'khach1@gmail.com', '123 Nguyễn Trãi, Hà Nội', '0901234567', true, '2024-02-01 08:00:00', null),
(4, 'khachhang2', '$2a$10$I2/isWPaMRkXvVcRJkXksu6w0/1GgYbGyvwSNgxULi6mxx2d8ntTC', 'Lê Văn Cường', 'khach2@gmail.com', '456 Láng Hạ, Hà Nội', '0909876543', true, '2024-02-05 08:00:00', null),
(5, 'khachhang3', '$2a$10$I2/isWPaMRkXvVcRJkXksu6w0/1GgYbGyvwSNgxULi6mxx2d8ntTC', 'Phạm Thị Dung', 'khach3@gmail.com', '789 Giải Phóng, Hà Nội', '0912222333', true, '2024-02-10 08:00:00', null);

-- 5. CHI TIẾT NHÓM QUYỀN
INSERT INTO chi_tiet_nhom_quyen (nguoi_dung_id, nhom_quyen_id) VALUES
(1, 1), -- admin
(2, 2), -- nhanvien
(3, 3), -- khachhang1
(4, 3), -- khachhang2
(5, 3); -- khachhang3

-- 6. DANH MỤC THUỐC
INSERT INTO danh_muc_thuoc (id, ten_danh_muc, mo_ta) VALUES
(1, 'Thuốc kê đơn', 'Thuốc phải có đơn của bác sĩ'),
(2, 'Thuốc không kê đơn', 'Thuốc bán tự do'),
(3, 'Thực phẩm chức năng', 'Vitamin, khoáng chất, bổ sung dinh dưỡng'),
(4, 'Dược mỹ phẩm', 'Sản phẩm chăm sóc da, làm đẹp'),
(5, 'Thiết bị y tế', 'Dụng cụ y tế gia đình');

-- 7. LOẠI THUỐC
INSERT INTO loai_thuoc (id, ten_loai, mo_ta, danh_muc_thuoc_id) VALUES
(1, 'Thuốc giảm đau', 'Thuốc giảm đau, hạ sốt', 2),
(2, 'Kháng sinh', 'Thuốc kháng sinh điều trị nhiễm khuẩn', 1),
(3, 'Thuốc tiêu hóa', 'Hỗ trợ tiêu hóa, men vi sinh', 2),
(4, 'Vitamin tổng hợp', 'Bổ sung vitamin và khoáng chất', 3),
(5, 'Thuốc cảm cúm', 'Điều trị triệu chứng cảm cúm', 2),
(6, 'Thuốc tim mạch', 'Điều trị bệnh tim mạch, huyết áp', 1),
(7, 'Kem dưỡng da', 'Chăm sóc và bảo vệ da', 4),
(8, 'Thuốc dị ứng', 'Điều trị dị ứng, ngứa', 2);

-- 8. NHÀ SẢN XUẤT
INSERT INTO nha_san_xuat (id, ma_nsx, ten_nha_san_xuat, nuoc_san_xuat, dia_chi, so_dien_thoai, email) VALUES
(1, null, 'Công ty Dược phẩm Hà Nội', 'Việt Nam', 'Số 115 Trần Hưng Đạo, Hà Nội', '0243823456', 'hanoi@pharma.vn'),
(2, null, 'Công ty TNHH Traphaco', 'Việt Nam', 'Số 75 Phạm Văn Đồng, Hà Nội', '0243567890', 'contact@traphaco.com.vn'),
(3, null, 'Sanofi-Aventis', 'Pháp', 'Paris, France', '+33123456789', 'contact@sanofi.com'),
(4, null, 'Pfizer Inc.', 'Mỹ', 'New York, USA', '+12125551234', 'info@pfizer.com'),
(5, null, 'DHG Pharma', 'Việt Nam', 'TP. Hồ Chí Minh', '0282838383', 'dhg@dhgpharma.com.vn'),
(6, null, 'Hasan-Dermapharm', 'Đức', 'Berlin, Germany', '+49301234567', 'info@hasan.de');

-- 9. NHÀ CUNG CẤP
INSERT INTO nha_cung_cap (id, ten_nha_cung_cap, dia_chi, so_dien_thoai, email) VALUES
(1, 'Công ty Phân phối Dược phẩm Quốc tế', 'Hà Nội', '0241234567', 'quocte@pharma.vn'),
(2, 'Công ty TNHH Phân phối Dược TW3', 'TP.HCM', '0287654321', 'tw3@pharma.vn'),
(3, 'Công ty Cổ phần Dược Việt', 'Hà Nội', '0249876543', 'contact@duocviet.vn'),
(4, 'Công ty Phân phối Y tế Thiên Phúc', 'Hà Nội', '0243334455', 'thienphuc@medical.vn');

-- 10. ĐỐI TƯỢNG SỬ DỤNG
INSERT INTO doi_tuong (id, ten_doi_tuong, mo_ta) VALUES
(1, 'Người lớn', 'Từ 18 tuổi trở lên'),
(2, 'Trẻ em', 'Dưới 12 tuổi'),
(3, 'Phụ nữ có thai', 'Phụ nữ mang thai và cho con bú'),
(4, 'Người cao tuổi', 'Từ 60 tuổi trở lên'),
(5, 'Tất cả', 'Mọi đối tượng');

-- 11. THUỐC
INSERT INTO thuoc (id, ten_thuoc, ma_thuoc, ma_vach, loai_thuoc_id, nha_san_xuat_id, danh_muc_thuoc_id, don_vi, che_bao, quy_cach, so_dang_ky, han_su_dung, gia_nhap, gia_ban, so_luong_ton, nguong_canh_bao, avatar, cong_dung, chi_dinh, chong_chi_dinh, doi_tuong_sd, huong_dan_su_dung, mo_ta_ngan, trang_thai, ghi_chu) VALUES
(1, 'Paracetamol 500mg', 'T001', '8936036001234', 1, 1, 2, 'Viên', 'Vỉ', 'Hộp 10 vỉ x 10 viên', 'VD-123-20', '2026-12-31', 50000, 65000, 500, 50, null, 
'Giảm đau, hạ sốt hiệu quả', 'Đau đầu, sốt, đau răng, đau cơ', 'Người quá mẫn với paracetamol, suy gan nặng', 'Người lớn, trẻ em trên 6 tuổi', 'Uống 1-2 viên/lần, 3-4 lần/ngày. Không quá 8 viên/ngày', 'Thuốc giảm đau hạ sốt phổ biến, an toàn', true, null),

(2, 'Amoxicillin 500mg', 'T002', '8936036001235', 2, 2, 1, 'Viên nang', 'Vỉ', 'Hộp 10 vỉ x 10 viên', 'VD-456-20', '2026-06-30', 80000, 105000, 300, 40, null,
'Kháng sinh phổ rộng điều trị nhiễm khuẩn', 'Nhiễm khuẩn đường hô hấp, tai mũi họng, da', 'Dị ứng penicillin và các kháng sinh beta-lactam', 'Người lớn, trẻ em', 'Uống 1 viên x 3 lần/ngày sau ăn. Uống đủ liệu trình', 'Kháng sinh nhóm beta-lactam', true, 'Cần có đơn bác sĩ'),

(3, 'Tiêu hóa Hoạt Tính', 'T003', '8936036001236', 3, 2, 2, 'Viên nén', 'Chai', 'Chai 100 viên', 'VD-789-21', '2027-03-31', 120000, 158000, 200, 30, null,
'Hỗ trợ tiêu hóa, giảm đầy bụng, khó tiêu', 'Khó tiêu, đầy hơi, chướng bụng, ăn không tiêu', 'Không có', 'Người lớn, trẻ em trên 2 tuổi', 'Uống 2-3 viên sau mỗi bữa ăn', 'Men tiêu hóa từ thảo dược thiên nhiên', true, null),

(4, 'Vitamin C 1000mg', 'T004', '8936036001237', 4, 5, 3, 'Viên sủi', 'Tuýp', 'Tuýp 20 viên', 'TP-012-21', '2027-12-31', 85000, 112000, 400, 50, null,
'Tăng cường sức đề kháng, chống oxy hóa', 'Bổ sung vitamin C, phòng ngừa cảm cúm, làm đẹp da', 'Sỏi thận, rối loạn chuyển hóa sắt', 'Người lớn, người cao tuổi', 'Hòa 1 viên trong 200ml nước, uống 1 lần/ngày sau ăn sáng', 'Vitamin C liều cao dạng sủi, dễ hấp thu', true, null),

(5, 'Thuốc cảm Colden', 'T005', '8936036001238', 5, 1, 2, 'Viên nang', 'Vỉ', 'Hộp 5 vỉ x 10 viên', 'VD-345-21', '2026-09-30', 45000, 59000, 600, 80, null,
'Điều trị triệu chứng cảm cúm', 'Sốt, nhức đầu, ngạt mũi, hắt hơi do cảm cúm', 'Trẻ dưới 6 tuổi, suy gan thận nặng', 'Người lớn, trẻ em trên 6 tuổi', 'Uống 1 viên x 3 lần/ngày sau ăn', 'Thuốc cảm kết hợp nhiều hoạt chất', true, null),

(6, 'Bisolvon 8mg', 'T006', '8936036001239', 5, 3, 2, 'Viên nén', 'Vỉ', 'Hộp 3 vỉ x 10 viên', 'VD-678-20', '2026-11-30', 65000, 85000, 250, 40, null,
'Long đờm, điều trị ho có đờm', 'Ho có đờm, viêm phế quản, viêm đường hô hấp', 'Trẻ dưới 2 tuổi, dị ứng bromhexine', 'Người lớn, trẻ em trên 2 tuổi', 'Uống 1 viên x 3 lần/ngày sau ăn. Uống nhiều nước', 'Thuốc long đờm hiệu quả', true, null),

(7, 'Kem chống nắng Sunplay SPF50+', 'T007', '8936036001240', 7, 6, 4, 'Tuýp', 'Hộp', 'Tuýp 30g', 'MP-123-22', '2027-06-30', 180000, 235000, 150, 20, null,
'Bảo vệ da khỏi tia UV, chống lão hóa', 'Bảo vệ da khi ra nắng, chống cháy nắng', 'Da bị kích ứng, dị ứng với thành phần kem', 'Mọi loại da, mọi lứa tuổi', 'Thoa đều lên da trước khi ra nắng 15-20 phút. Thoa lại sau 2-3 giờ', 'Kem chống nắng cao cấp SPF 50+', true, null),

(8, 'Vitamin tổng hợp Centrum', 'T008', '8936036001241', 4, 4, 3, 'Viên nén', 'Chai', 'Chai 100 viên', 'TP-456-22', '2028-01-31', 450000, 590000, 120, 15, null,
'Bổ sung đầy đủ vitamin và khoáng chất', 'Tăng cường sức khỏe tổng quát, người thiếu dinh dưỡng', 'Dị ứng với thành phần', 'Người lớn, người cao tuổi', 'Uống 1 viên/ngày sau bữa sáng với nhiều nước', 'Vitamin tổng hợp cao cấp từ Mỹ', true, null),

(9, 'Aspirin 100mg', 'T009', '8936036001242', 6, 2, 1, 'Viên nén', 'Vỉ', 'Hộp 10 vỉ x 10 viên', 'VD-901-20', '2026-08-31', 35000, 46000, 350, 50, null,
'Chống đông máu, phòng ngừa tai biến', 'Phòng ngừa nhồi máu cơ tim, đột quỵ não', 'Loét dạ dày, xuất huyết tiêu hóa, dị ứng aspirin', 'Người lớn, người có nguy cơ tim mạch', 'Uống 1 viên/ngày sau ăn sáng, nên uống cùng thức ăn', 'Thuốc tim mạch phòng ngừa', true, 'Dùng theo chỉ định bác sĩ'),

(10, 'Probiotics Bio-25', 'T010', '8936036001243', 3, 5, 3, 'Gói bột', 'Hộp', 'Hộp 30 gói', 'TP-234-22', '2027-10-31', 320000, 420000, 180, 25, null,
'Cân bằng hệ vi sinh đường ruột', 'Rối loạn tiêu hóa, tiêu chảy, táo bón, đầy hơi', 'Suy giảm miễn dịch nặng, nhiễm trùng huyết', 'Người lớn, trẻ em, người cao tuổi', 'Uống 1-2 gói/ngày, pha với nước ấm dưới 40°C', 'Men vi sinh cao cấp 25 tỷ lợi khuẩn', true, null),

(11, 'Hapacol Extra 650mg', 'T011', '8936036001244', 1, 1, 2, 'Viên nén', 'Vỉ', 'Hộp 10 vỉ x 10 viên', 'VD-567-21', '2026-10-31', 55000, 72000, 450, 60, null,
'Giảm đau và hạ sốt nhanh', 'Đau đầu, đau răng, đau bụng kinh, sốt cao', 'Suy gan, suy thận nặng, dị ứng paracetamol', 'Người lớn', 'Uống 1 viên/lần khi đau hoặc sốt, cách 4-6 giờ/lần', 'Paracetamol liều cao 650mg', true, null),

(12, 'Cetirizine 10mg', 'T012', '8936036001245', 8, 2, 2, 'Viên nén', 'Vỉ', 'Hộp 3 vỉ x 10 viên', 'VD-890-21', '2026-07-31', 42000, 55000, 300, 45, null,
'Điều trị dị ứng, ngứa', 'Mày đay, ngứa, viêm mũi dị ứng, dị ứng da', 'Dị ứng với cetirizine, suy thận nặng', 'Người lớn, trẻ em trên 6 tuổi', 'Uống 1 viên/ngày, tốt nhất vào buổi tối', 'Thuốc chống dị ứng thế hệ mới, ít gây buồn ngủ', true, null);

-- 12. THÀNH PHẦN THUỐC
INSERT INTO thanh_phan_thuoc (thuoc_id, ten_thanh_phan, ham_luong, don_vi) VALUES
(1, 'Paracetamol', '500', 'mg'),
(2, 'Amoxicillin trihydrat', '500', 'mg'),
(3, 'Men tiêu hóa', '100', 'mg'),
(3, 'Simethicone', '40', 'mg'),
(4, 'Ascorbic acid', '1000', 'mg'),
(5, 'Paracetamol', '325', 'mg'),
(5, 'Chlorpheniramine maleate', '2', 'mg'),
(5, 'Phenylephrine HCl', '5', 'mg'),
(6, 'Bromhexine HCl', '8', 'mg'),
(7, 'Zinc oxide', '15', '%'),
(7, 'Titanium dioxide', '10', '%'),
(8, 'Vitamin A', '5000', 'IU'),
(8, 'Vitamin D3', '400', 'IU'),
(8, 'Vitamin E', '30', 'IU'),
(8, 'Vitamin C', '60', 'mg'),
(8, 'Vitamin B1', '1.5', 'mg'),
(8, 'Vitamin B6', '2', 'mg'),
(8, 'Vitamin B12', '6', 'mcg'),
(9, 'Aspirin', '100', 'mg'),
(10, 'Lactobacillus acidophilus', '10', 'tỷ CFU'),
(10, 'Bifidobacterium', '15', 'tỷ CFU'),
(11, 'Paracetamol', '650', 'mg'),
(12, 'Cetirizine dihydrochloride', '10', 'mg');

-- 13. ĐỐI TƯỢNG SỬ DỤNG THUỐC
INSERT INTO doi_tuong_sd_thuoc (thuoc_id, doi_tuong_id) VALUES
(1, 1), (1, 4), (1, 5),
(2, 1), (2, 2), (2, 4),
(3, 1), (3, 2), (3, 4), (3, 5),
(4, 1), (4, 4), (4, 5),
(5, 1), (5, 4),
(6, 1), (6, 2), (6, 4),
(7, 1), (7, 2), (7, 4), (7, 5),
(8, 1), (8, 4),
(9, 1), (9, 4),
(10, 1), (10, 2), (10, 4), (10, 5),
(11, 1), (11, 4),
(12, 1), (12, 2), (12, 4);

-- 14. TỒN KHO
INSERT INTO ton_kho (thuoc_id, so_lo, han_su_dung, so_luong, vi_tri, created_at, update_at) VALUES
(1, 'LO2024-001', '2026-12-31', 500, 'Kệ A1', '2024-01-15 08:00:00', '2024-01-15 08:00:00'),
(2, 'LO2024-002', '2026-06-30', 300, 'Kệ A2', '2024-01-20 09:00:00', '2024-01-20 09:00:00'),
(3, 'LO2024-003', '2027-03-31', 200, 'Kệ B1', '2024-02-01 10:00:00', '2024-02-01 10:00:00'),
(4, 'LO2024-004', '2027-12-31', 400, 'Kệ C1', '2024-02-05 08:30:00', '2024-02-05 08:30:00'),
(5, 'LO2024-005', '2026-09-30', 600, 'Kệ A3', '2024-01-25 11:00:00', '2024-01-25 11:00:00'),
(6, 'LO2024-006', '2026-11-30', 250, 'Kệ B2', '2024-02-10 14:00:00', '2024-02-10 14:00:00'),
(7, 'LO2024-007', '2027-06-30', 150, 'Kệ D1', '2024-02-15 09:30:00', '2024-02-15 09:30:00'),
(8, 'LO2024-008', '2028-01-31', 120, 'Kệ C2', '2024-01-30 10:30:00', '2024-01-30 10:30:00'),
(9, 'LO2024-009', '2026-08-31', 350, 'Kệ A4', '2024-02-03 08:00:00', '2024-02-03 08:00:00'),
(10, 'LO2024-010', '2027-10-31', 180, 'Kệ B3', '2024-02-08 15:00:00', '2024-02-08 15:00:00'),
(11, 'LO2024-011', '2026-10-31', 450, 'Kệ A5', '2024-02-12 09:00:00', '2024-02-12 09:00:00'),
(12, 'LO2024-012', '2026-07-31', 300, 'Kệ B4', '2024-02-14 11:00:00', '2024-02-14 11:00:00');

-- 15. PHIẾU NHẬP
INSERT INTO phieu_nhap (id, nha_cung_cap_id, nguoi_dung_id, ngay_nhap, tong_tien) VALUES
(1, 1, 1, '2024-01-15', 18500000),
(2, 2, 1, '2024-02-01', 14200000),
(3, 3, 2, '2024-02-10', 9800000);

-- 16. CHI TIẾT PHIẾU NHẬP
INSERT INTO chi_tiet_phieu_nhap (phieu_nhap_id, thuoc_id, so_luong, don_gia) VALUES
(1, 1, 200, 50000),
(1, 2, 100, 80000),
(1, 5, 300, 45000),
(1, 11, 200, 55000),
(2, 3, 100, 120000),
(2, 4, 200, 85000),
(2, 6, 150, 65000),
(2, 12, 150, 42000),
(3, 7, 80, 180000),
(3, 8, 50, 450000),
(3, 9, 150, 35000),
(3, 10, 100, 320000);

-- 17. GIỎ HÀNG
INSERT INTO gio_hang (id, nguoi_dung_id, created_at) VALUES
(1, 3, '2024-02-15 10:00:00'),
(2, 4, '2024-02-16 11:00:00'),
(3, 5, '2024-02-17 09:00:00');

-- 18. CHI TIẾT GIỎ HÀNG
INSERT INTO chi_tiet_gio_hang (gio_hang_id, thuoc_id, so_luong, don_gia) VALUES
(1, 1, 2, 65000),
(1, 4, 1, 112000),
(2, 5, 3, 59000),
(2, 3, 1, 158000),
(3, 7, 1, 235000),
(3, 12, 2, 55000);

-- 19. ĐƠN HÀNG (Dùng enum theo code hiện tại)
INSERT INTO don_hang (
    id, khach_hang_id, nguoi_dung_id, ten_khach_hang, so_dien_thoai, dia_chi, email,
    ngay_lap, tong_tien, trang_thai_giao_hang, ngay_giao, giam_gia,
    phuong_thuc_thanh_toan, trang_thai_thanh_toan, created_at, update_at
) VALUES
(1, 3, 2, 'Trần Thị Bình', '0901234567', '123 Nguyễn Trãi, Hà Nội', 'khach1@gmail.com',
 '2024-02-10', 437000, 'DA_GIAO', '2024-02-12', 0, 'TIEN_MAT', 'DA_THANH_TOAN',
 '2024-02-10 10:30:00', '2024-02-12 10:30:00'),
(2, 4, 2, 'Lê Văn Cường', '0909876543', '456 Láng Hạ, Hà Nội', 'khach2@gmail.com',
 '2024-02-14', 525000, 'DANG_GIAO', null, 25000, 'CHUYEN_KHOAN', 'DA_THANH_TOAN',
 '2024-02-14 14:20:00', '2024-02-14 14:20:00'),
(3, 3, 2, 'Trần Thị Bình', '0901234567', '123 Nguyễn Trãi, Hà Nội', 'khach1@gmail.com',
 '2024-02-16', 890000, 'DANG_XU_LY', null, 0, 'TIEN_MAT', 'CHUA_THANH_TOAN',
 '2024-02-16 09:15:00', '2024-02-16 09:15:00'),
(4, 5, 1, 'Phạm Thị Dung', '0912222333', '789 Giải Phóng, Hà Nội', 'khach3@gmail.com',
 '2024-02-17', 720000, 'DANG_XU_LY', null, 0, 'CHUYEN_KHOAN', 'CHUA_THANH_TOAN',
 '2024-02-17 15:45:00', '2024-02-17 15:45:00');

-- 20. CHI TIẾT ĐƠN HÀNG
INSERT INTO chi_tiet_don_hang (don_hang_id, thuoc_id, so_luong, don_gia) VALUES
(1, 1, 3, 65000),
(1, 5, 4, 59000),
(2, 4, 2, 112000),
(2, 3, 1, 158000),
(2, 6, 2, 85000),
(3, 7, 2, 235000),
(3, 8, 1, 590000),
(4, 11, 5, 72000),
(4, 12, 4, 55000),
(4, 10, 1, 420000);

-- 21. HÓA ĐƠN
-- Bỏ qua seed hoa_don vì schema lịch sử ở một số máy dùng enum lỗi encoding,
-- dễ gây "Data truncated". Dữ liệu test API hiện tập trung vào các bảng
-- đang được backend sử dụng trực tiếp: nguoi_dung, thuoc, ton_kho, gio_hang, don_hang...

-- 22. ĐÁNH GIÁ
INSERT INTO danh_gia (id, thuoc_id, nguoi_dung_id, danh_gia_id, danh_gia, diem_so, ngay_danh_gia) VALUES
(1, 1, 3, null, 'Thuốc rất hiệu quả, giảm đau nhanh chóng. Giá cả hợp lý, sẽ mua lại lần sau!', 5, '2024-02-13'),
(2, 5, 3, null, 'Dùng khỏi cảm rất nhanh, sau 2 ngày uống đã thấy đỡ hẳn. Rất hài lòng!', 5, '2024-02-13'),
(3, 4, 4, null, 'Vitamin C tốt, dễ uống, vị cam thơm. Con tôi rất thích uống!', 4, '2024-02-15'),
(4, 1, 4, 1, 'Mình cũng đang dùng loại này cho gia đình, rất tốt và an toàn!', 5, '2024-02-14'),
(5, 11, 5, null, 'Giảm đau rất nhanh, hiệu quả hơn paracetamol thường!', 5, '2024-02-18'),
(6, 3, 5, null, 'Ăn không tiêu uống vào là đỡ ngay, rất tốt!', 5, '2024-02-18');

-- 23. THÔNG BÁO (trang_thai: 0=Chưa đọc, 1=Đã đọc, NULL=Thông báo chung)
-- 23. THÔNG BÁO
INSERT INTO thong_bao (id, tieu_de, noi_dung, loai_thong_bao, trang_thai, created_at) VALUES
(1, 'Đơn hàng đã giao thành công', 'Đơn hàng #1 của bạn đã được giao thành công vào ngày 12/02/2024. Cảm ơn bạn đã mua hàng tại hiệu thuốc!', 'GIAO_DICH', 1, '2024-02-12 10:30:00'),
(2, 'Đơn hàng đang được vận chuyển', 'Đơn hàng #2 của bạn đang trên đường giao đến bạn. Dự kiến giao hàng trong 1-2 ngày tới.', 'GIAO_DICH', 0, '2024-02-15 09:00:00'),
(3, 'Khuyến mãi đặc biệt tháng 2', 'Giảm 15-20% cho tất cả sản phẩm vitamin và thực phẩm chức năng trong tháng 2. Nhanh tay đặt hàng!', 'KHUYEN_MAI', 1, '2024-02-01 08:00:00'),
(4, 'Đơn hàng đã được tiếp nhận', 'Đơn hàng #4 của bạn đã được tiếp nhận và đang được chuẩn bị. Chúng tôi sẽ liên hệ với bạn sớm!', 'GIAO_DICH', 0, '2024-02-17 15:45:00'),
(5, 'Thông báo nghỉ Tết Nguyên Đán', 'Hiệu thuốc nghỉ Tết từ 08/02 đến 14/02/2024. Các đơn hàng sẽ được xử lý từ 15/02. Chúc quý khách năm mới vui vẻ!', 'HE_THONG', 0, '2024-02-05 10:00:00');

-- 23b. NGƯỜI NHẬN THÔNG BÁO
INSERT INTO nguoi_nhan_thong_bao (thong_bao_id, nguoi_dung_id) VALUES
(1, 3),
(2, 4),
(3, 3),
(4, 5);

-- 24. KHUYẾN MÃI
INSERT INTO khuyen_mai (id, ten_khuyen_mai, mo_ta, ngay_bat_dau, ngay_ket_thuc, trang_thai) VALUES
(1, 'Khuyến mãi Tết 2024', 'Giảm giá các sản phẩm chăm sóc sức khỏe nhân dịp Tết Nguyên Đán', '2024-02-01', '2024-02-15', true),
(2, 'Tháng Vitamin khỏe mạnh', 'Giảm giá đặc biệt cho tất cả sản phẩm vitamin và thực phẩm chức năng', '2024-02-01', '2024-02-29', true),
(3, 'Ưu đãi thuốc cảm cúm', 'Giảm giá các sản phẩm điều trị cảm cúm mùa đông', '2024-02-10', '2024-03-10', true);

-- 25. CHI TIẾT KHUYẾN MÃI
INSERT INTO chi_tiet_khuyen_mai (khuyen_mai_id, thuoc_id, phan_tram_giam, ngay_bat_dau, ngay_ket_thuc, trang_thai) VALUES
(1, 7, 10.00, '2024-02-01', '2024-02-15', true),
(1, 8, 10.00, '2024-02-01', '2024-02-15', true),
(2, 4, 15.00, '2024-02-01', '2024-02-29', true),
(2, 8, 15.00, '2024-02-01', '2024-02-29', true),
(2, 10, 15.00, '2024-02-01', '2024-02-29', true),
(3, 5, 12.00, '2024-02-10', '2024-03-10', true),
(3, 6, 12.00, '2024-02-10', '2024-03-10', true);

-- ============================================
-- HOÀN THÀNH INSERT DỮ LIỆU TEST
-- ============================================
-- THÔNG TIN ĐĂNG NHẬP TEST:
-- Username: admin | Password: 123456 | Role: ADMIN
-- Username: nhanvien1 | Password: 123456 | Role: STAFF
-- Username: khachhang1 | Password: 123456 | Role: CUSTOMER
-- Username: khachhang2 | Password: 123456 | Role: CUSTOMER
-- Username: khachhang3 | Password: 123456 | Role: CUSTOMER
-- ============================================
