# DỮ LIỆU TEST - HỆ THỐNG QUẢN LÝ HIỆU THUỐC

## 📊 TỔNG QUAN DỮ LIỆU

File `insert_data_test.sql` đã tạo dữ liệu mẫu cho hệ thống bao gồm:

### Dữ liệu đã import:
- ✅ **5 Người dùng** (1 Admin, 1 Nhân viên, 3 Khách hàng)
- ✅ **12 Thuốc** (đa dạng loại: giảm đau, kháng sinh, vitamin, cảm cúm...)
- ✅ **4 Đơn hàng** (Đã giao, Đang giao, Đang xử lý)
- ✅ **6 Đánh giá** từ khách hàng
- ✅ **3 Giỏ hàng** đang có sản phẩm
- ✅ **3 Khuyến mãi** đang hoạt động
- ✅ **5 Thông báo** (cá nhân và hệ thống)
- ✅ **6 Nhà sản xuất** (trong nước và quốc tế)
- ✅ **4 Nhà cung cấp**
- ✅ **8 Loại thuốc** thuộc 5 danh mục
- ✅ **3 Phiếu nhập hàng** với chi tiết

---

## 🔐 TÀI KHOẢN ĐĂNG NHẬP

### 1. Quản trị viên (Admin)
```
Username: admin
Password: 123456
Role: ROLE_ADMIN
Quyền: Toàn quyền quản lý hệ thống
```

### 2. Nhân viên (Staff)
```
Username: nhanvien1
Password: 123456
Role: ROLE_STAFF
Quyền: Quản lý thuốc, đơn hàng, nhập hàng
```

### 3. Khách hàng (Customer)
```
Username: khachhang1
Password: 123456
Role: ROLE_CUSTOMER
Người dùng: Trần Thị Bình
```

```
Username: khachhang2
Password: 123456
Role: ROLE_CUSTOMER
Người dùng: Lê Văn Cường
```

```
Username: khachhang3
Password: 123456
Role: ROLE_CUSTOMER
Người dùng: Phạm Thị Dung
```

---

## 💊 DANH SÁCH THUỐC MẪU

| Mã thuốc | Tên thuốc | Loại | Giá bán | Tồn kho | Trạng thái |
|----------|-----------|------|---------|---------|------------|
| T001 | Paracetamol 500mg | Giảm đau | 65,000đ | 500 | ✅ Còn hàng |
| T002 | Amoxicillin 500mg | Kháng sinh | 105,000đ | 300 | ✅ Còn hàng |
| T003 | Tiêu hóa Hoạt Tính | Tiêu hóa | 158,000đ | 200 | ✅ Còn hàng |
| T004 | Vitamin C 1000mg | Vitamin | 112,000đ | 400 | ✅ Còn hàng |
| T005 | Thuốc cảm Colden | Cảm cúm | 59,000đ | 600 | ✅ Còn hàng |
| T006 | Bisolvon 8mg | Long đờm | 85,000đ | 250 | ✅ Còn hàng |
| T007 | Kem chống nắng Sunplay | Dược mỹ phẩm | 235,000đ | 150 | ✅ Còn hàng |
| T008 | Vitamin Centrum | Vitamin tổng hợp | 590,000đ | 120 | ✅ Còn hàng |
| T009 | Aspirin 100mg | Tim mạch | 46,000đ | 350 | ✅ Còn hàng |
| T010 | Probiotics Bio-25 | Men vi sinh | 420,000đ | 180 | ✅ Còn hàng |
| T011 | Hapacol Extra 650mg | Giảm đau | 72,000đ | 450 | ✅ Còn hàng |
| T012 | Cetirizine 10mg | Dị ứng | 55,000đ | 300 | ✅ Còn hàng |

---

## 🛒 ĐƠN HÀNG MẪU

### Đơn hàng #1 - Đã giao ✅
- **Khách hàng:** Trần Thị Bình
- **Ngày đặt:** 10/02/2024
- **Ngày giao:** 12/02/2024
- **Tổng tiền:** 437,000đ
- **Sản phẩm:** Paracetamol x3, Colden x4

### Đơn hàng #2 - Đang giao 🚚
- **Khách hàng:** Lê Văn Cường
- **Ngày đặt:** 14/02/2024
- **Tổng tiền:** 525,000đ
- **Sản phẩm:** Vitamin C x2, Tiêu hóa x1, Bisolvon x2

### Đơn hàng #3 - Đang xử lý ⏳
- **Khách hàng:** Trần Thị Bình
- **Ngày đặt:** 16/02/2024
- **Tổng tiền:** 890,000đ
- **Sản phẩm:** Kem chống nắng x2, Centrum x1

### Đơn hàng #4 - Đang xử lý ⏳
- **Khách hàng:** Phạm Thị Dung
- **Ngày đặt:** 17/02/2024
- **Tổng tiền:** 720,000đ
- **Sản phẩm:** Hapacol x5, Cetirizine x4, Probiotics x1

---

## 🎁 KHUYẾN MÃI ĐANG ÁP DỤNG

### 1. Khuyến mãi Tết 2024
- **Thời gian:** 01/02 - 15/02/2024
- **Sản phẩm:** Kem chống nắng (-10%), Centrum (-10%)

### 2. Tháng Vitamin khỏe mạnh
- **Thời gian:** 01/02 - 29/02/2024
- **Sản phẩm:** Vitamin C (-15%), Centrum (-15%), Probiotics (-15%)

### 3. Ưu đãi thuốc cảm cúm
- **Thời gian:** 10/02 - 10/03/2024
- **Sản phẩm:** Colden (-12%), Bisolvon (-12%)

---

## 📝 CÁCH SỬ DỤNG

### 1) Import dữ liệu test
```bash
cd Mysql
mysql -u root -pManhtuan04 hieuthuoc < insert_data_test.sql
```

### 2) Kiểm tra nhanh dữ liệu đã nạp
```bash
mysql -u root -pManhtuan04 -D hieuthuoc -e "SELECT id,ten_dang_nhap,ho_ten FROM nguoi_dung;"
mysql -u root -pManhtuan04 -D hieuthuoc -e "SELECT id,ma_thuoc,ten_thuoc,gia_ban,so_luong_ton FROM thuoc LIMIT 5;"
mysql -u root -pManhtuan04 -D hieuthuoc -e "SELECT id,ten_khach_hang,tong_tien,trang_thai_giao_hang FROM don_hang;"
```

### 3) Chạy API test bằng Postman

Đặt biến môi trường trong Postman:
- `baseUrl` = `http://localhost:8888/hieuthuoc`
- `token` = (để trống, sẽ gán sau khi login)

#### Bước A - Đăng nhập lấy token
- **POST** `{{baseUrl}}/dangnhap`
- Body JSON:
```json
{
  "tenDangNhap": "admin",
  "matKhau": "123456"
}
```
- Token nằm trong `data` của response.

#### Bước B - Gọi API với Authorization Bearer
Header:
- `Authorization: Bearer {{token}}`
- `Content-Type: application/json`

Ví dụ API test nhanh:

1. **Thông tin user hiện tại**
- **GET** `{{baseUrl}}/nguoidung/get?id=1`

2. **Danh sách thuốc**
- **POST** `{{baseUrl}}/thuoc/search`
```json
{
  "keyWord": "",
  "currentPage": 0,
  "size": 20,
  "sortedField": ""
}
```

3. **Danh sách đơn hàng (admin xem tất cả)**
- **POST** `{{baseUrl}}/donhang/list`
```json
{
  "keyWord": "",
  "id": 0,
  "currentPage": 0,
  "size": 50,
  "sortedField": ""
}
```

4. **Danh sách đơn theo khách hàng**
- **POST** `{{baseUrl}}/donhang/list`
```json
{
  "keyWord": "",
  "id": 3,
  "currentPage": 0,
  "size": 50,
  "sortedField": ""
}
```

5. **Chi tiết đơn hàng**
- **GET** `{{baseUrl}}/donhang/get?id=1`

6. **Giỏ hàng khách hàng**
- **GET** `{{baseUrl}}/giohang/get?nguoiDungId=3`

---

## 🧪 TEST CASES GỢI Ý

### Với tài khoản Admin:
1. ✅ Xem tổng quan dashboard với thống kê
2. ✅ Quản lý danh sách 12 thuốc
3. ✅ Xem và cập nhật 4 đơn hàng
4. ✅ Quản lý 3 phiếu nhập hàng
5. ✅ Xem báo cáo doanh thu, tồn kho
6. ✅ Quản lý 3 khuyến mãi đang chạy

### Với tài khoản Nhân viên:
1. ✅ Xử lý đơn hàng đang chờ
2. ✅ Nhập hàng mới
3. ✅ Cập nhật tồn kho
4. ✅ Thêm/sửa thông tin thuốc

### Với tài khoản Khách hàng:
1. ✅ Xem danh sách 12 thuốc
2. ✅ Thêm sản phẩm vào giỏ hàng (đã có 3 giỏ hàng mẫu)
3. ✅ Đặt hàng và thanh toán
4. ✅ Xem lịch sử đơn hàng của mình
5. ✅ Đánh giá sản phẩm (đã có 6 đánh giá mẫu)
6. ✅ Xem thông báo (5 thông báo)
7. ✅ Xem sản phẩm đang giảm giá

---

## 📊 THỐNG KÊ DỮ LIỆU

```
📦 Tổng số thuốc: 12 sản phẩm
💰 Tổng giá trị tồn kho: ~50 triệu đồng
📋 Đơn hàng: 4 (1 đã giao, 1 đang giao, 2 đang xử lý)
💵 Tổng doanh thu (đã giao): 437,000đ
⭐ Đánh giá trung bình: 4.83/5 (từ 6 đánh giá)
👥 Tổng người dùng: 5 (1 admin, 1 staff, 3 customers)
🏭 Nhà sản xuất: 6 công ty
🚚 Nhà cung cấp: 4 công ty
```

---

## ⚠️ LƯU Ý

- Mật khẩu mã hóa BCrypt cho tất cả tài khoản đều là: **123456**
- Dữ liệu có mối quan hệ đầy đủ với khóa ngoại
- Có dữ liệu cho tất cả các chức năng chính của hệ thống
- Giá cả và số lượng chỉ là ước tính, có thể điều chỉnh
- Tất cả ngày tháng đều trong năm 2024 để phù hợp với môi trường test

---

## 🔄 XÓA DỮ LIỆU TEST

Nếu muốn xóa toàn bộ dữ liệu test và bắt đầu lại:

```bash
mysql -u root -p hieuthuoc < insert_data_test.sql
```

Script sẽ tự động:
1. Xóa toàn bộ dữ liệu cũ (TRUNCATE)
2. Import dữ liệu mới

---

**Chúc bạn test thành công! 🎉**
