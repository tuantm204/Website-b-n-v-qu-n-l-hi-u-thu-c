# Kịch bản kiểm tra API (Postman) — Hệ thống hiệu thuốc

Tài liệu này bổ sung cho file collection `HieuThuoc.postman_collection.json` và environment `HieuThuoc-Local.postman_environment.json`.

## 1. Chuẩn bị môi trường

| Thành phần | Mặc định (local) | Ghi chú |
|------------|------------------|---------|
| Backend | `http://localhost:8888/hieuthuoc` | Context path `/hieuthuoc` trong `application.properties` |
| Frontend | `http://localhost:4200` | `environment.ts` trỏ `backApiUrl` tới backend |
| MySQL | `localhost:3306` / DB `hieuthuoc` | Docker compose map `3307:3306`; nếu port `8888` bị chiếm, backend trong compose có thể không khởi động được |

**Import Postman:** Import → chọn `HieuThuoc.postman_collection.json` và `HieuThuoc-Local.postman_environment.json` → chọn environment **HieuThuoc - Local** → chạy folder theo thứ tự (bắt đầu **01 Auth**).

**Tài khoản mẫu** (xem `Mysql/README_DATA_TEST.md`): `admin` / `123456`, `nhanvien1` / `123456`, `khachhang1` / `123456`.

## 2. Script kiểm tra (tab Tests) — mẫu dùng lại

Đăng nhập thành công — lưu JWT vào biến collection:

```javascript
pm.test("HTTP 200", () => pm.response.to.have.status(200));
const j = pm.response.json();
pm.test("Có JWT", () => pm.expect(j.data).to.be.a("string").that.is.not.empty);
pm.collectionVariables.set("jwt", j.data);
```

API trả `ResponseDTO`:

```javascript
pm.test("HTTP 2xx", () => pm.expect(pm.response.code).to.be.oneOf([200, 201]));
const j = pm.response.json();
pm.test("Có status", () => pm.expect(j).to.have.property("status"));
pm.test("msg hoặc data", () =>
  pm.expect(j).to.satisfy((x) => x.msg !== undefined || x.data !== undefined)
);
```

Đăng nhập sai:

```javascript
pm.test("HTTP 401", () => pm.expect(pm.response.code).to.eql(401));
```

**Header Bearer:** Các request gắn Auth Bearer `{{jwt}}` sau khi chạy TC-A01.

## 3. Ma trận kịch bản theo API

### DangNhapController

| ID | Điều kiện | Kịch bản | Kỳ vọng |
|----|-----------|----------|---------|
| TC-A01 | Username/mật khẩu đúng | POST `/dangnhap` | 200, `data` = JWT |
| TC-A02 | Sai mật khẩu | POST `/dangnhap` | 401 |
| TC-A03 | Khách hàng đúng | `khachhang1` | 200 |
| TC-A04 | User không tồn tại | | Lỗi xác thực (401) |

Collection đã có: TC-A01–A03.

### ThuocController `/thuoc`

| ID | Endpoint | Ghi chú kiểm tra DB / UI |
|----|----------|--------------------------|
| TC-T01 | GET `/get?id=` | UI chi tiết; DB `SELECT * FROM thuoc WHERE id=?` |
| TC-T02 | POST `/search` | Lọc/keyword/UI danh sách |
| TC-T03 | POST `/get_thuoc_ban_chay` | Widget bán chạy |
| TC-T04+ | `/create`,`/update`,`/delete` | Multipart (`ThuocDTO` + optional `file`); sau delete/restore bằng seed |

Collection: TC-T01–T04 (đọc/tìm). CRUD multipart thực hiện thủ công trên Postman (body → form-data, part JSON đúng `Content-Type`).

### Danh mục, loại, NSX, NCC, đối tượng

Đã cover list trong collection; CRUD và `search_by_ten_*` thêm tay tương ứng từng controller.

### DonHang `/donhang`

`get`, `list`, `changTrangThaiGiaoHang`, `changTrangThaiThanhToan`, `create`, `update`, `delete` — sau thay đổi trạng thái: `SELECT * FROM don_hang WHERE id=?`.

### Gio hang, Phieu nhap, Ton kho

Đối chiếu `gio_hang` / `chi_tiet_gio_hang`; `phieu_nhap` / `chi_tiet_phieu_nhap`; `ton_kho`.

### Bao cao `/baocao`

Bắt buộc query `ngay` / `nam` / `thang`. Thiếu `ngay` → 400 (có trong collection).

### VNPay `/payment/create`

Kịch bản sandbox; kiểm tra log backend và đơn hàng liên quan.

Chi tiết từng endpoint còn lại làm theo cùng mẫu: **thiết lập request → Assertions Postman → truy vấn SQL xác nhận → rollback bằng seed nếu cần**.

## 4. Checklist UI (trình duyệt)

1. Đăng nhập / sai mật khẩu / chuyển trang sau thành công.
2. Danh thuốc: tìm, phân trang, khớp API search.
3. Giỏ hàng: CRUD item — khớp DB.
4. Đơn hàng (quyền NV/Admin): đổi trạng thái — khớp API.
5. Báo cáo: chọn ngày/tháng/năm — khớp báo cáo API.
6. Modal/layout: không vỡ layout; console không lỗi nghiêm trọng.

## 5. Khôi phục dữ liệu

Reset về seed mẫu (có TRUNCATE — chỉ **môi trường test**):

```bash
mysql -h 127.0.0.1 -P 3306 -uroot -p hieuthuoc < ".../Mysql/insert_data_test.sql"
```

Hoặc với Docker: `docker compose down -v` rồi `up -d` để initDB chạy lại `mySQL.sql` + `insert_data_test.sql`.
