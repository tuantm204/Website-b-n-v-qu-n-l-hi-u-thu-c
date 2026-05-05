-- Dữ liệu test cho hệ thống Hiệu Thuốc
USE hieuthuoc;

-- ===== DANH MỤC =====
INSERT INTO danh_muc_thuoc (ten_danh_muc, mo_ta) VALUES
('Thuốc Ho', 'Các thuốc điều trị ho'),
('Thuốc Sốt', 'Các thuốc hạ sốt'),
('Thuốc Dạ Dày', 'Các thuốc điều trị dạ dày'),
('Vitamin & Bổ Sung', 'Vitamin và các chất bổ sung');

-- ===== LOẠI THUỐC =====
INSERT INTO loai_thuoc (ten_loai, mo_ta, danh_muc_thuoc_id) VALUES
('Thuốc Hóa Học', 'Thuốc được sản xuất từ hóa chất', 1),
('Thuốc Thảo Dược', 'Thuốc được chiết xuất từ thảo dược', 1),
('Thuốc Tiêm', 'Thuốc dạng tiêm', 2),
('Thuốc Uống', 'Thuốc dạng uống', 3),
('Viên', 'Thuốc dạng viên', 4);

-- ===== NHÀ SẢN XUẤT =====
INSERT INTO nha_san_xuat (ten_nha_san_xuat, nuoc_san_xuat, dia_chi, so_dien_thoai, email) VALUES
('Công ty Cổ phần Dược phẩm Tâm Đức', 'Việt Nam', '123 Nguyễn Huệ, Hà Nội', '0243334455', 'info@tamduc.vn'),
('Công ty Cổ phần Dược phẩm Hải Phòng', 'Việt Nam', '456 Lê Hồng Phong, Hải Phòng', '0315556677', 'info@haiphong.vn'),
('Công ty Dược Phẩm Anh Quốc', 'Anh Quốc', '789 Oxford Street, London', '+442071234567', 'info@uk-pharma.com'),
('Công ty Dược Phẩm Nhật Bản', 'Nhật Bản', '321 Tokyo Avenue, Tokyo', '+81312345678', 'info@japan-pharma.jp');

-- ===== NHÀ CUNG CẤP =====
INSERT INTO nha_cung_cap (ten_nha_cung_cap, dia_chi, so_dien_thoai, email) VALUES
('Công ty Nhập khẩu Dược Toàn Cầu', '789 Trần Hưng Đạo, TPHCM', '0289999999', 'ncc@global-pharma.vn'),
('Công ty Phân phối Dược Phẩm Miền Nam', '321 Nguyễn Hữu Cảnh, TPHCM', '0289888888', 'ncc2@pharma-vn.vn'),
('Công ty Logistics Dược Phẩm', '654 Chu Văn An, Hà Nội', '0243333333', 'ncc3@logistics.vn');

-- ===== ĐỐI TƯỢNG SỬ DỤNG =====
INSERT INTO doi_tuong (ten_doi_tuong, mo_ta) VALUES
('Trẻ em', 'Thuốc dành cho trẻ em dưới 12 tuổi'),
('Người lớn', 'Thuốc dành cho người lớn từ 18 tuổi'),
('Phụ nữ mang thai', 'Thuốc an toàn cho phụ nữ mang thai'),
('Bệnh nhân tiểu đường', 'Thuốc dành cho bệnh nhân tiểu đường');

-- ===== NHÓM QUYỀN =====
INSERT INTO nhom_quyen (ten_nhom_quyen, mo_ta) VALUES
('Admin', 'Quản trị viên hệ thống'),
('Nhân viên bán hàng', 'Nhân viên bán hàng'),
('Nhân viên kho', 'Nhân viên quản lý kho'),
('Khách hàng', 'Khách hàng');

-- ===== CHỨC NĂNG =====
INSERT INTO chuc_nang (ten_chuc_nang, mo_ta) VALUES
('Quản lý thuốc', 'Thêm, sửa, xoá thuốc'),
('Quản lý đơn hàng', 'Thêm, sửa, xoá đơn hàng'),
('Quản lý kho', 'Quản lý tồn kho'),
('Quản lý người dùng', 'Quản lý tài khoản người dùng'),
('Xem báo cáo', 'Xem các báo cáo');

-- ===== CHI TIẾT CHỨC NĂNG =====
INSERT INTO chi_tiet_chuc_nang (nhom_quyen_id, chuc_nang_id) VALUES
(1, 1), (1, 2), (1, 3), (1, 4), (1, 5),  -- Admin có tất cả quyền
(2, 2), (2, 5),  -- Nhân viên bán hàng
(3, 3);  -- Nhân viên kho

-- ===== CHƯƠNG TRÌNH KHUYẾN MÃI =====
INSERT INTO khuyen_mai (ten_khuyen_mai, mo_ta, ngay_bat_dau, ngay_ket_thuc, trang_thai) VALUES
('Giảm giá tháng 2', 'Khuyến mãi tháng 2', '2026-02-01', '2026-02-28', TRUE),
('Khuyến mãi Tết', 'Khuyến mãi dịp Tết Nguyên Đán', '2026-01-20', '2026-02-10', TRUE),
('Mua 2 tặng 1', 'Mua 2 sản phẩm tặng 1', '2026-03-01', '2026-03-31', FALSE);

-- ===== THUỐC =====
INSERT INTO thuoc (ten_thuoc, ma_thuoc, ma_vach, loai_thuoc_id, nha_san_xuat_id, danh_muc_thuoc_id, don_vi, che_bao, quy_cach, so_dang_ky, han_su_dung, gia_nhap, gia_ban, so_luong_ton, nguong_canh_bao, hinh_anh, cong_dung, chi_dinh, chong_chi_dinh, doi_tuong_sd, huong_dan_su_dung, mo_ta_ngan, trang_thai, ghi_chu) VALUES
('Thuốc ho Bảo Thanh', 'TH001', '1234567890001', 1, 1, 1, 'Lọ', 'Lọ 120ml', '120ml', 'DK001', '2027-12-31', 15000, 25000, 50, 10, 'thuoc_ho.jpg', 'Chữa ho khô', 'Người bị ho kéo dài', 'Không dùng cho trẻ em dưới 3 tuổi', '2,3', 'Uống 1 muỗng cà phê, 3 lần/ngày', 'Thuốc ho hiệu quả', TRUE, 'Thuốc chất lượng cao'),
('Paracetamol 500mg', 'TH002', '1234567890002', 1, 2, 2, 'Viên', 'Vỉ 10 viên', '500mg', 'DK002', '2027-06-30', 5000, 10000, 100, 20, 'paracetamol.jpg', 'Hạ sốt, giảm đau', 'Người bị sốt, đau đầu', 'Không dùng khi dị ứng paracetamol', '1,2,3', 'Uống 1 viên, 3-4 lần/ngày', 'Thuốc hạ sốt nhanh', TRUE, 'Nhập từ NSX002'),
('Tincture thảo dược', 'TH003', '1234567890003', 2, 1, 1, 'Lọ', 'Lọ 30ml', '30ml', 'DK003', '2026-12-31', 20000, 35000, 30, 5, 'tincture.jpg', 'Chữa ho, cảm cúm', 'Cảm cúm, ho', 'Không dùng cho trẻ dưới 6 tháng', '2,3', 'Uống 1 muỗng cà phê, ngày 2 lần', 'Từ thảo dược tự nhiên', TRUE, 'Sản phẩm hữu cơ'),
('Omeprazole 20mg', 'TH004', '1234567890004', 1, 3, 3, 'Viên', 'Hộp 30 viên', '20mg', 'DK004', '2027-09-30', 30000, 55000, 25, 5, 'omeprazole.jpg', 'Trị viêm dạ dày, trào ngược acid', 'Viêm dạ dày, loét dạ dày', 'Không dùng nếu dị ứng', '2,3', 'Uống 1 viên sáng, trước ăn 30 phút', 'Thuốc dạ dày hiệu quả', TRUE, 'Nhập khẩu từ Anh Quốc'),
('Vitamin C 1000mg', 'TH005', '1234567890005', 5, 4, 4, 'Viên', 'Hộp 60 viên', '1000mg', 'DK005', '2027-12-31', 50000, 85000, 40, 10, 'vitaminc.jpg', 'Bổ sung vitamin C, tăng sức đề kháng', 'Yếu miễn dịch, cảm cúm', 'Không', '1,2,3,4', 'Uống 1 viên/ngày', 'Vitamin C nguyên chất', TRUE, 'Sản phẩm chất lượng');

-- ===== THÀNH PHẦN THUỐC =====
INSERT INTO thanh_phan_thuoc (thuoc_id, ten_thanh_phan, ham_luong, don_vi) VALUES
(1, 'Codein', '10mg', 'mg'),
(1, 'Menthol', '5mg', 'mg'),
(2, 'Paracetamol', '500mg', 'mg'),
(3, 'Tinh dầu bạc hà', '15ml', 'ml'),
(4, 'Omeprazole', '20mg', 'mg'),
(5, 'Acid ascorbic', '1000mg', 'mg');

-- ===== TỒN KHO =====
INSERT INTO ton_kho (thuoc_id, so_lo, han_su_dung, so_luong, vi_tri, created_at, update_at) VALUES
(1, 'LO2025-001', '2027-12-31', 50, 'Kệ A1', '2025-12-01 08:00:00', '2025-12-01 08:00:00'),
(2, 'LO2025-002', '2027-06-30', 100, 'Kệ A2', '2025-11-15 09:00:00', '2025-11-15 09:00:00'),
(3, 'LO2025-003', '2026-12-31', 30, 'Kệ B1', '2025-12-10 10:00:00', '2025-12-10 10:00:00'),
(4, 'LO2025-004', '2027-09-30', 25, 'Kệ B2', '2025-10-20 08:30:00', '2025-10-20 08:30:00'),
(5, 'LO2025-005', '2027-12-31', 40, 'Kệ C1', '2025-12-05 11:00:00', '2025-12-05 11:00:00');

-- ===== ĐỐI TƯỢNG SỬ DỤNG THUỐC =====
INSERT INTO doi_tuong_sd_thuoc (thuoc_id, doi_tuong_id) VALUES
(1, 2), (1, 3),  -- Thuốc ho: Người lớn, phụ nữ mang thai
(2, 1), (2, 2), (2, 3),  -- Paracetamol: Trẻ em, người lớn, phụ nữ mang thai
(3, 2), (3, 3),  -- Tincture: Người lớn, phụ nữ mang thai
(4, 2), (4, 4),  -- Omeprazole: Người lớn, bệnh nhân tiểu đường
(5, 1), (5, 2), (5, 3), (5, 4);  -- Vitamin C: Tất cả

-- ===== CHI TIẾT KHUYẾN MÃI =====
INSERT INTO chi_tiet_khuyen_mai (khuyen_mai_id, thuoc_id, phan_tram_giam, ngay_bat_dau, ngay_ket_thuc, trang_thai) VALUES
(1, 1, 10.00, '2026-02-01', '2026-02-28', TRUE),
(1, 2, 5.00, '2026-02-01', '2026-02-28', TRUE),
(2, 3, 15.00, '2026-01-20', '2026-02-10', TRUE),
(2, 5, 20.00, '2026-01-20', '2026-02-10', TRUE);

-- ===== NGƯỜI DÙNG =====
INSERT INTO nguoi_dung (ten_dang_nhap, mat_khau, ho_ten, email, dia_chi, so_dien_thoai, trang_thai, ngay_tao) VALUES
-- Password: admin123
('admin', '$2a$10$W9XmKJl8fN8bqH9P1K2L.eZ5X6Y7Z8A9B0C1D2E3F4G5H6I7J8K9L0', 'Nguyễn Văn Admin', 'admin@hieuthuoc.com', 'Hà Nội', '0901234567', TRUE, '2025-12-01'),
('nhanvien1', '$2a$10$W9XmKJl8fN8bqH9P1K2L.eZ5X6Y7Z8A9B0C1D2E3F4G5H6I7J8K9L0', 'Trần Thị Bán Hàng', 'nv1@hieuthuoc.com', 'TPHCM', '0912345678', TRUE, '2025-12-05'),
('nhanvien2', '$2a$10$W9XmKJl8fN8bqH9P1K2L.eZ5X6Y7Z8A9B0C1D2E3F4G5H6I7J8K9L0', 'Lê Văn Kho', 'nv2@hieuthuoc.com', 'Đà Nẵng', '0923456789', TRUE, '2025-12-05'),
('khachhang1', '$2a$10$W9XmKJl8fN8bqH9P1K2L.eZ5X6Y7Z8A9B0C1D2E3F4G5H6I7J8K9L0', 'Hoàng Anh Tú', 'khach1@email.com', '123 Nguyễn Trai, TPHCM', '0934567890', TRUE, '2025-12-10'),
('khachhang2', '$2a$10$W9XmKJl8fN8bqH9P1K2L.eZ5X6Y7Z8A9B0C1D2E3F4G5H6I7J8K9L0', 'Phạm Thị Hoa', 'khach2@email.com', '456 Lê Lợi, Hà Nội', '0945678901', TRUE, '2025-12-12');

-- ===== CHI TIẾT NHÓM QUYỀN =====
INSERT INTO chi_tiet_nhom_quyen (nguoi_dung_id, nhom_quyen_id) VALUES
(1, 1),  -- Admin có quyền Admin
(2, 2),  -- Nhân viên 1 có quyền nhân viên bán hàng
(3, 3),  -- Nhân viên 2 có quyền nhân viên kho
(4, 4),  -- Khách hàng 1
(5, 4);  -- Khách hàng 2

-- ===== GIỎ HÀNG =====
INSERT INTO gio_hang (khach_hang_id, ngay_tao) VALUES
(4, CURDATE()),
(5, CURDATE());

-- ===== CHI TIẾT GIỎ HÀNG =====
INSERT INTO chi_tiet_gio_hang (gio_hang_id, thuoc_id, so_luong, don_gia) VALUES
(1, 1, 2, 25000),
(1, 5, 1, 85000),
(2, 2, 3, 10000),
(2, 3, 1, 35000);

-- ===== ĐƠN HÀNG =====
INSERT INTO don_hang (khach_hang_id, nguoi_dung_id, ten_khach_hang, so_dien_thoai, dia_chi, email, ngay_lap, tong_tien, trang_thai_giao_hang) VALUES
(4, 2, 'Hoàng Anh Tú', '0934567890', '123 Nguyễn Trai, TPHCM', 'khach1@email.com', '2026-01-20', 135000, 'Đang giao'),
(5, 2, 'Phạm Thị Hoa', '0945678901', '456 Lê Lợi, Hà Nội', 'khach2@email.com', '2026-01-22', 45000, 'Đã giao');

-- ===== CHI TIẾT ĐƠN HÀNG =====
INSERT INTO chi_tiet_don_hang (don_hang_id, thuoc_id, so_luong, don_gia) VALUES
(1, 1, 2, 25000),
(1, 5, 1, 85000),
(2, 2, 3, 10000),
(2, 3, 1, 35000);

-- ===== HÓA ĐƠN =====
INSERT INTO hoa_don (don_hang_id, khach_hang_id, nguoi_dung_id, ngay_lap, tong_tien, tien_thue, giam_gia, tong_tien_thanh_toan, phuong_thuc_thanh_toan, trang_thai_thanh_toan, ngay_thanh_toan, ghi_chu) VALUES
(1, 4, 2, '2026-01-20', 135000, 13500, 5000, 143500, 'Tiền mặt', 'Đã thanh toán', '2026-01-20 11:00:00', 'Thanh toán bằng tiền mặt'),
(2, 5, 2, '2026-01-22', 45000, 4500, 0, 49500, 'Chuyển khoản', 'Đã thanh toán', '2026-01-22 15:00:00', 'Chuyển khoản qua ngân hàng');

-- ===== PHIẾU NHẬP =====
INSERT INTO phieu_nhap (nha_cung_cap_id, nguoi_dung_id, ngay_nhap, tong_tien) VALUES
(1, 3, '2025-12-01', 750000),
(2, 3, '2025-12-10', 500000);

-- ===== CHI TIẾT PHIẾU NHẬP =====
INSERT INTO chi_tiet_phieu_nhap (phieu_nhap_id, thuoc_id, so_luong, don_gia) VALUES
(1, 1, 50, 15000),
(1, 2, 100, 5000),
(2, 3, 30, 20000),
(2, 4, 25, 30000);

-- ===== ĐÁNH GIÁ =====
INSERT INTO danh_gia (thuoc_id, nguoi_dung_id, danh_gia, diem_so, ngay_danh_gia) VALUES
(1, 4, 'Thuốc rất hiệu quả, lành tính', 5, '2026-01-21'),
(2, 4, 'Hạ sốt nhanh chóng', 4, '2026-01-21'),
(3, 5, 'Chữa ho hiệu quả, không tác dụng phụ', 5, '2026-01-23'),
(2, 5, 'Bình thường, có thể tìm sản phẩm khác', 3, '2026-01-23');

-- ===== THÔNG BÁO =====
INSERT INTO thong_bao (nguoi_dung_id, tieu_de, noi_dung, loai_thong_bao, trang_thai) VALUES
(4, 'Đơn hàng đã được gửi', 'Đơn hàng #1 của bạn đã được gửi đi', 'ORDER', 'Đã đọc'),
(5, 'Khuyến mãi mới', 'Có khuyến mãi mới cho các sản phẩm yêu thích', 'PROMO', 'Chưa đọc'),
(2, 'Hàng sắp hết', 'Thuốc ho Bảo Thanh sắp hết kho', 'INVENTORY', 'Đã đọc');

COMMIT;
