import json
import uuid


def uid():
    return str(uuid.uuid4())


def url_obj(raw_path):
    """raw_path like '/thuoc/get?id=1'"""
    full = "{{base_url}}" + raw_path
    if "?" not in raw_path:
        parts = [p for p in raw_path.strip("/").split("/") if p]
        return {"raw": full, "host": ["{{base_url}}"], "path": parts}
    path_part, qs = raw_path.split("?", 1)
    parts = [p for p in path_part.strip("/").split("/") if p]
    query = []
    for pair in qs.split("&"):
        if "=" in pair:
            k, v = pair.split("=", 1)
            query.append({"key": k, "value": v})
    return {"raw": full, "host": ["{{base_url}}"], "path": parts, "query": query}


def req(name, method, url_path, body=None, tests=None, auth_bearer=False, desc=""):
    item = {
        "name": name,
        "request": {
            "method": method,
            "header": [{"key": "Accept", "value": "application/json"}],
            "url": url_obj(url_path),
        },
    }
    rq = item["request"]
    if method in ("POST", "PUT", "PATCH") and body is not None:
        rq["header"].append({"key": "Content-Type", "value": "application/json"})
        rq["body"] = {"mode": "raw", "raw": json.dumps(body, ensure_ascii=False, indent=2)}
    if auth_bearer:
        rq["auth"] = {"type": "bearer", "bearer": [{"key": "token", "value": "{{jwt}}", "type": "string"}]}
    if desc:
        item["description"] = desc
    if tests:
        item["event"] = [{"listen": "test", "script": {"exec": tests, "type": "text/javascript"}}]
    return item


T_OK = [
    "pm.test('HTTP 2xx', function () { pm.expect(pm.response.code).to.be.oneOf([200, 201]); });",
    "const j = pm.response.json();",
    "pm.test('ResponseDTO có status', function () { pm.expect(j).to.have.property('status'); });",
]
T_LOGIN_OK = [
    "pm.test('HTTP 200', () => pm.response.to.have.status(200));",
    "const j = pm.response.json();",
    "pm.test('Có token JWT', () => pm.expect(j.data).to.be.a('string').and.to.have.lengthOf.at.least(20));",
    "pm.collectionVariables.set('jwt', pm.response.json().data);",
]
T_401 = [
    "pm.test('Sai mật khẩu trả 401', () => pm.expect(pm.response.code).to.eql(401));",
]


def folder(name, items):
    return {"name": name, "item": items}


def main():
    coll = {
        "info": {
            "_postman_id": uid(),
            "name": "HieuThuoc - API kiểm thử",
            "description": "Base: context-path /hieuthuoc. Chạy TC-A01 trước để set jwt.",
            "schema": "https://schema.getpostman.com/json/collection/v2.1.0/collection.json",
        },
        "variable": [
            {"key": "base_url", "value": "http://localhost:8888/hieuthuoc"},
            {"key": "jwt", "value": ""},
        ],
        "item": [
            folder(
                "01 Auth - Đăng nhập",
                [
                    req(
                        "TC-A01 Đăng nhập thành công (admin)",
                        "POST",
                        "/dangnhap",
                        {"tenDangNhap": "admin", "matKhau": "123456"},
                        tests=T_LOGIN_OK,
                    ),
                    req(
                        "TC-A02 Sai mật khẩu",
                        "POST",
                        "/dangnhap",
                        {"tenDangNhap": "admin", "matKhau": "sai_mat_khau"},
                        tests=T_401,
                    ),
                    req(
                        "TC-A03 Đăng nhập khách hàng",
                        "POST",
                        "/dangnhap",
                        {"tenDangNhap": "khachhang1", "matKhau": "123456"},
                        tests=T_LOGIN_OK,
                    ),
                ],
            ),
            folder(
                "02 Thuoc",
                [
                    req("TC-T01 GET thuốc theo id", "GET", "/thuoc/get?id=1", tests=T_OK),
                    req(
                        "TC-T02 POST search (phân trang)",
                        "POST",
                        "/thuoc/search",
                        {"keyWord": "", "currentPage": 0, "size": 10},
                        tests=T_OK,
                        auth_bearer=True,
                    ),
                    req(
                        "TC-T03 Thuốc bán chạy",
                        "POST",
                        "/thuoc/get_thuoc_ban_chay",
                        {"currentPage": 0, "size": 5},
                        tests=T_OK,
                    ),
                    req(
                        "TC-T04 Search có lọc giá",
                        "POST",
                        "/thuoc/search",
                        {
                            "minGiaBan": 50000,
                            "maxGiaBan": 200000,
                            "currentPage": 0,
                            "size": 10,
                        },
                        tests=T_OK,
                    ),
                ],
            ),
            folder(
                "03 Danh mục & Loại & NSX & NCC & Đối tượng",
                [
                    req("TC-DM01 Danh mục list", "GET", "/danhmucthuoc/list", tests=T_OK),
                    req(
                        "TC-DM02 Danh mục + loại",
                        "GET",
                        "/danhmucthuoc/get_danh_muc_and_loai_thuoc",
                        tests=T_OK,
                    ),
                    req("TC-LT01 Loại thuốc list", "GET", "/loaithuoc/list", tests=T_OK),
                    req("TC-NSX01 NSX list", "GET", "/nhasanxuat/list", tests=T_OK),
                    req("TC-NCC01 NCC list", "GET", "/nhacungcap/list", tests=T_OK),
                    req("TC-DT01 Đối tượng list", "GET", "/doituong/list", tests=T_OK),
                ],
            ),
            folder(
                "04 Nguoi dung",
                [
                    req("TC-ND01 GET user id=1", "GET", "/nguoidung/get?id=1", tests=T_OK, auth_bearer=True),
                    req(
                        "TC-ND02 List (SearchDTO)",
                        "POST",
                        "/nguoidung/list",
                        {"keyWord": "", "currentPage": 0, "size": 10},
                        tests=T_OK,
                    ),
                ],
            ),
            folder(
                "05 Don hang",
                [
                    req("TC-DH01 GET đơn id=1", "GET", "/donhang/get?id=1", tests=T_OK),
                    req(
                        "TC-DH02 List theo trạng thái",
                        "POST",
                        "/donhang/list",
                        {"id": 0, "keyWord": "", "currentPage": 0, "size": 10},
                        tests=T_OK,
                    ),
                ],
            ),
            folder(
                "06 Gio hang",
                [
                    req(
                        "TC-GH01 Giỏ theo nguoiDungId=3",
                        "GET",
                        "/giohang/get?nguoiDungId=3",
                        tests=T_OK,
                    ),
                ],
            ),
            folder(
                "07 Phieu nhap",
                [
                    req("TC-PN01 GET phiếu id=1", "GET", "/phieunhap/get?id=1", tests=T_OK),
                    req(
                        "TC-PN02 Search",
                        "POST",
                        "/phieunhap/search",
                        {"keyWord": "", "currentPage": 0, "size": 10},
                        tests=T_OK,
                    ),
                ],
            ),
            folder(
                "08 Ton kho",
                [
                    req(
                        "TC-TK01 Search tồn kho",
                        "POST",
                        "/tonkho/search",
                        {
                            "tenThuoc": "",
                            "soLo": "",
                            "tenNhaSanXuat": "",
                            "currentPage": 0,
                            "size": 10,
                        },
                        tests=T_OK,
                    ),
                ],
            ),
            folder(
                "09 Bao cao",
                [
                    req(
                        "TC-BC01 Doanh thu theo ngày",
                        "GET",
                        "/baocao/doanhthutheongay?ngay=2024-01-15",
                        tests=T_OK,
                    ),
                    req(
                        "TC-BC02 Doanh thu theo tháng",
                        "GET",
                        "/baocao/doanhthutheothang?nam=2024&thang=1",
                        tests=T_OK,
                    ),
                    req(
                        "TC-BC03 Doanh thu theo năm",
                        "GET",
                        "/baocao/doanhthutheonam?nam=2024",
                        tests=T_OK,
                    ),
                    req(
                        "TC-BC04 Thiếu param ngày → 400",
                        "GET",
                        "/baocao/doanhthutheongay",
                        tests=[
                            "pm.test('Thiếu param', () => pm.expect(pm.response.code).to.eql(400));"
                        ],
                    ),
                ],
            ),
            folder(
                "10 Khac",
                [
                    req(
                        "TC-KH01 Tuong tac thuoc (2 hoạt chất)",
                        "GET",
                        "/tuongtacthuoc/get?hoatChat1=Paracetamol&hoatChat2=Ibuprofen",
                        tests=T_OK,
                    ),
                    req(
                        "TC-KH02 Thong bao list",
                        "POST",
                        "/thongbao/list",
                        {"currentPage": 0, "size": 5},
                        tests=T_OK,
                    ),
                    req(
                        "TC-KH03 Danh gia list",
                        "POST",
                        "/danhgia/list",
                        {"currentPage": 0, "size": 5},
                        tests=T_OK,
                    ),
                    req(
                        "TC-KH04 Chuc nang list",
                        "POST",
                        "/chucnang/list",
                        {"currentPage": 0, "size": 20},
                        tests=T_OK,
                    ),
                    req("TC-KH05 Nhom quyen get", "GET", "/nhomquyen/get?id=1", tests=T_OK),
                    req(
                        "TC-KH05b Nhom quyen list",
                        "POST",
                        "/nhomquyen/list",
                        {"currentPage": 0, "size": 10},
                        tests=T_OK,
                    ),
                    req(
                        "TC-KH06 Lich su hoat dong",
                        "POST",
                        "/lichsuhoatdong/search",
                        {"keyWord": "", "currentPage": 0, "size": 10},
                        tests=T_OK,
                    ),
                ],
            ),
        ],
    }
    out = "HieuThuoc.postman_collection.json"
    with open(out, "w", encoding="utf-8") as f:
        json.dump(coll, f, ensure_ascii=False, indent=2)
    print("OK", out)


if __name__ == "__main__":
    main()
