#!/usr/bin/env python3
"""Ghép mySQL.sql đã chỉnh + insert_data_test (bỏ TRUNCATE) -> hieuthuoc_schema_and_seed_for_deploy.sql"""
from pathlib import Path

root = Path(__file__).resolve().parent
schema_path = root / "mySQL.sql"
seed_path = root / "insert_data_test.sql"
out_path = root / "hieuthuoc_schema_and_seed_for_deploy.sql"

NHASX_BLOCK_OLD = """INSERT INTO nha_san_xuat (id, ma_nsx, ten_nha_san_xuat, nuoc_san_xuat, dia_chi, so_dien_thoai, email) VALUES
(1, 'Công ty Dược phẩm Hà Nội', 'Việt Nam', 'Số 115 Trần Hưng Đạo, Hà Nội', '0243823456', 'hanoi@pharma.vn'),
(2, 'Công ty TNHH Traphaco', 'Việt Nam', 'Số 75 Phạm Văn Đồng, Hà Nội', '0243567890', 'contact@traphaco.com.vn'),
(3, 'Sanofi-Aventis', 'Pháp', 'Paris, France', '+33123456789', 'contact@sanofi.com'),
(4, 'Pfizer Inc.', 'Mỹ', 'New York, USA', '+12125551234', 'info@pfizer.com'),
(5, 'DHG Pharma', 'Việt Nam', 'TP. Hồ Chí Minh', '0282838383', 'dhg@dhgpharma.com.vn'),
(6, 'Hasan-Dermapharm', 'Đức', 'Berlin, Germany', '+49301234567', 'info@hasan.de');"""

NHASX_BLOCK_NEW = """INSERT INTO nha_san_xuat (id, ma_nsx, ten_nha_san_xuat, nuoc_san_xuat, dia_chi, so_dien_thoai, email) VALUES
(1, null, 'Công ty Dược phẩm Hà Nội', 'Việt Nam', 'Số 115 Trần Hưng Đạo, Hà Nội', '0243823456', 'hanoi@pharma.vn'),
(2, null, 'Công ty TNHH Traphaco', 'Việt Nam', 'Số 75 Phạm Văn Đồng, Hà Nội', '0243567890', 'contact@traphaco.com.vn'),
(3, null, 'Sanofi-Aventis', 'Pháp', 'Paris, France', '+33123456789', 'contact@sanofi.com'),
(4, null, 'Pfizer Inc.', 'Mỹ', 'New York, USA', '+12125551234', 'info@pfizer.com'),
(5, null, 'DHG Pharma', 'Việt Nam', 'TP. Hồ Chí Minh', '0282838383', 'dhg@dhgpharma.com.vn'),
(6, null, 'Hasan-Dermapharm', 'Đức', 'Berlin, Germany', '+49301234567', 'info@hasan.de');"""


def main():
    schema = schema_path.read_text(encoding="utf-8")

    schema = schema.replace(
        "    hinh_anh VARCHAR(255),\n",
        "    avatar VARCHAR(255),\n",
    )

    needle_nsx = """CREATE TABLE nha_san_xuat (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten_nha_san_xuat VARCHAR(255) NOT NULL,"""
    repl_nsx = """CREATE TABLE nha_san_xuat (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ma_nsx VARCHAR(255),
    ten_nha_san_xuat VARCHAR(255) NOT NULL,"""
    schema = schema.replace(needle_nsx, repl_nsx, 1)

    old_dh = """-- Bảng don_hang
CREATE TABLE don_hang (
    id INT AUTO_INCREMENT PRIMARY KEY,
    khach_hang_id INT,
    nguoi_dung_id INT,
    ten_khach_hang VARCHAR(255),
    so_dien_thoai VARCHAR(20),
    dia_chi VARCHAR(255),
    email VARCHAR(255),
    ngay_lap DATE,
    tong_tien DECIMAL(10, 2),
    trang_thai_giao_hang ENUM('Đang xử lý', 'Đang giao', 'Đã giao', 'Đã hủy', 'Trả hàng'),
    ngay_giao DATE,
    FOREIGN KEY (khach_hang_id) REFERENCES nguoi_dung(id),
    FOREIGN KEY (nguoi_dung_id) REFERENCES nguoi_dung(id)
);"""

    new_dh = """-- don_hang — VARCHAR enum theo code (TrangThaiGiaoHangConverter + EnumType.STRING)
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
);"""

    if old_dh not in schema:
        raise RuntimeError("Không tìm thấy block CREATE don_hang cũ trong mySQL.sql")
    schema = schema.replace(old_dh, new_dh, 1)

    old_hd = """    phuong_thuc_thanh_toan ENUM('Tiền mặt', 'Chuyển khoản', 'Thẻ ngân hàng', 'Ví điện tử'),
    trang_thai_thanh_toan ENUM('Chưa thanh toán', 'Đã thanh toán', 'Thanh toán một phần'),"""
    new_hd = """    phuong_thuc_thanh_toan VARCHAR(40),
    trang_thai_thanh_toan VARCHAR(40),"""
    schema = schema.replace(old_hd, new_hd, 1)

    header = """-- =====================================================================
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

"""

    seed_full = seed_path.read_text(encoding="utf-8")
    lines = seed_full.splitlines()
    start = None
    for i, ln in enumerate(lines):
        if "INSERT DATA TEST" in ln:
            start = max(0, i - 2)
            break
    if start is None:
        start = 34
    seed_body = "\n".join(lines[start:])

    seed_body = seed_body.replace(
        "INSERT INTO thuoc (id, ten_thuoc, ma_thuoc, ma_vach, loai_thuoc_id, nha_san_xuat_id, danh_muc_thuoc_id, don_vi, che_bao, quy_cach, so_dang_ky, han_su_dung, gia_nhap, gia_ban, so_luong_ton, nguong_canh_bao, hinh_anh, cong_dung,",
        "INSERT INTO thuoc (id, ten_thuoc, ma_thuoc, ma_vach, loai_thuoc_id, nha_san_xuat_id, danh_muc_thuoc_id, don_vi, che_bao, quy_cach, so_dang_ky, han_su_dung, gia_nhap, gia_ban, so_luong_ton, nguong_canh_bao, avatar, cong_dung,",
        1,
    )

    old_ins = (
        "INSERT INTO nha_san_xuat (id, ten_nha_san_xuat, nuoc_san_xuat, "
        "dia_chi, so_dien_thoai, email) VALUES"
    )
    new_ins = (
        "INSERT INTO nha_san_xuat (id, ma_nsx, ten_nha_san_xuat, nuoc_san_xuat, "
        "dia_chi, so_dien_thoai, email) VALUES"
    )
    seed_body = seed_body.replace(old_ins, new_ins, 1)
    if NHASX_BLOCK_OLD not in seed_body:
        raise RuntimeError("Block INSERT nha_san_xuat không khớp (đã đổi header?)")
    seed_body = seed_body.replace(NHASX_BLOCK_OLD, NHASX_BLOCK_NEW, 1)

    out = header + schema.rstrip() + "\n\n" + seed_body.rstrip() + "\n"
    out_path.write_text(out, encoding="utf-8")
    print("Wrote", out_path)


if __name__ == "__main__":
    main()
