# Báo cáo kiểm thử (API + smoke UI/DB)

- **Ngày:** 2026-05-04  
- **Phiên bản được kiểm tra:** codebase workspace `NguyenTrungKien_B20DCCN358-dev 2`  
- **Công cụ:** Postman collection `Postman/HieuThuoc.postman_collection.json`; smoke `curl`; kiểm tra HTTP frontend `curl`

## 1. Môi trường thực tế khi kiểm tra

| Thành phần | Trạng thái |
|------------|------------|
| Backend `http://localhost:8888/hieuthuoc` | **Chạy** (phản hồi 200 trên `/dangnhap`) |
| Frontend `http://localhost:4200` | **Chạy** (HTTP 200 trên trang chủ) |
| `docker compose up` | Backend image build **thành công**; **không** bind được port `8888` vì port đã được tiến trình local sử dụng — MySQL trong compose có thể đã khởi động; BE local đang kết nối DB riêng (theo `application.properties`) |

Khuyến nghị: khi chỉ dùng Docker, dừng tiến trình chiếm `8888` hoặc đổi mapping port trong `docker-compose.yml`.

## 2. Kết quả smoke API (đã chạy)

| Kiểm tra | Kết quả |
|----------|---------|
| POST `/dangnhap` (admin đúng) | **200**, có JWT trong body |
| POST `/dangnhap` (sai mật khẩu) | **401** |
| GET `/thuoc/get?id=1` | **200**, `status` trong JSON |
| GET `/danhmucthuoc/list` | **200** |
| POST `/thuoc/search` (phân trang) | **200** |
| GET `/baocao/doanhthutheongay` **thiếu** `ngay` | **400** |
| GET `/baocao/doanhthutheongay?ngay=2024-01-15` | **200** |
| GET `/tuongtacthuoc/get?hoatChat1=...&hoatChat2=...` | **200** |

Các request trong Postman folder **09 Bao cao** và **08 Ton kho** đã chỉnh body `SearchTonKhoDTO` phù hợp controller.

## 3. Kiểm tra Postman Runner

Collection định nghĩa **Scripts** trong tab Tests cho các case chính. Trên máy phát triển:

1. Mở Postman → Import collection + environment.  
2. Chọn environment **HieuThuoc - Local**.  
3. **Collection Runner** → chọn toàn bộ collection hoặc từng folder → Run.  

**Newman:** CLI `newman` chưa cài trong môi trường kiểm tra; có thể cài global `npm i -g newman` rồi:

```bash
newman run Postman/HieuThuoc.postman_collection.json \
  -e Postman/HieuThuoc-Local.postman_environment.json
```

## 4. Kiểm tra giao diện

- HTTP `localhost:4200` **200**.  
- **Checklist tay:** xem `Postman/KICH_BAN_KIEM_TRA_API.md` mục 4 (đăng nhập, danh sách thuốc, giỏ hàng, đơn hàng, báo cáo, layout/modal).

## 5. Cơ sở dữ liệu và khôi phục

- Dữ liệu chuẩn mô tả trong `Mysql/README_DATA_TEST.md` và `Mysql/insert_data_test.sql`.  
- Sau test phá (create/delete), khôi phục bằng chạy lại `insert_data_test.sql` (có TRUNCATE) hoặc `docker compose down -v` + `up` như trong kịch bản.

## 6. Phát hiện / Rủi ro

| Mục | Mô tả |
|-----|-------|
| Bảo mật | `SecurityConfiguration` đang `permitAll` cho `/**`; JWT chỉ được gắn bởi filter nhưng không bắt buộc quyền trên endpoint — nên có kế hoạch bật lại kiểm soát theo `ApiRegistry`. |
| Cấu hình | Secrets (mail, Cloudinary…) trong `application.properties` không nên commit production; dùng biến môi trường cho triển khai thực tế. |

## 7. Kết luận

Các luồng **đọc/tìm kiếm và đăng nhập** được smoke test **PASS** trên backend đang chạy cục bộ. Suite Postman và tài liệu kịch bản **`KICH_BAN_KIEM_TRA_API.md`** hỗ trợ tái kiểm tra đầy đủ CRUD, multipart, và VNPay. UI và DB cần xác nhận bằng checklist/SQL trong kịch bản.
