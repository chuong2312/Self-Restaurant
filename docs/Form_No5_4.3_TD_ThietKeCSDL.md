# 4.3 THIẾT KẾ CƠ SỞ DỮ LIỆU – TABLE DESIGN (`Form No.5/TD/Ver 1.0`)

> **Hướng dẫn định dạng khi dán vào MS Word (theo quy chuẩn `1.1` & `1.2`):**
> - Font chữ: **Times New Roman**, cỡ chữ **12**, giãn dòng **Multiple 1.2**.
> - Đánh số trang bên phải dạng **Trang X/Y**.
> - Hệ quản trị CSDL sử dụng: **Microsoft SQL Server 2016+** *(theo khuyến nghị trong `1.1`; cấu trúc chuẩn SQL-92/3NF, tương thích hoàn toàn khi kết nối Python Backend qua `SQLAlchemy` / `pyodbc` hoặc chuyển đổi sang PostgreSQL/MySQL)*.
> - File đi kèm: Sơ đồ logic ERD ([ERD_NhaHangA.drawio](file:///c:/Downloads/DA_CNPM/docs/ERD_NhaHangA.drawio)) và Script SQL khởi tạo DB ([schema_nhahanga_sqlserver.sql](file:///c:/Downloads/DA_CNPM/docs/schema_nhahanga_sqlserver.sql)).

---

## TẬP CÁC BIỂU MẪU THÔNG QUA TIẾN ĐỘ

| Mục | Nội dung |
| :--- | :--- |
| **Lớp MH:** | `<SV tự điền>` |
| **Học kỳ/ Năm học:** | `<SV tự điền>` |
| **STT Nhóm:** | 3 |
| **DS Thành viên:** | 1. Lương Anh Minh<br>2. Trần Thượng Anh Tuấn<br>3. Nguyễn Văn Chương<br>4. Nguyễn Đình Dương<br>5. Trần Anh Bảo<br>*(Lưu ý: File PD/CRS/RA gốc đang ghi 5 tên, trong khi `GEMINI.md` ghi nhóm 4 người — nhóm tự xóa đúng 1 tên không tham gia trước khi in)* |
| **Tên tài liệu:** | Thiết kế cơ sở dữ liệu (Table Design – TD) |
| **Ký hiệu tài liệu:** | **Form No.5/TD/Ver 1.0** |

**Nội dung thực hiện:**
- Chuyển đổi các lớp Thực thể từ `4.1 CD` sang mô hình dữ liệu quan hệ chuẩn 3NF (11 bảng vật lý trên SQL Server).
- Xây dựng Sơ đồ logic ERD (Entity Relationship Diagram).
- Trình bày đầy đủ 4 bảng mô tả theo mẫu `1.2`: Danh sách các bảng dữ liệu, Danh sách thuộc tính chi tiết từng bảng, Mô tả ý nghĩa lưu trữ từng bảng và Danh sách các ràng buộc liên bảng (`RTN1 – RTN12`).

**Nhận xét thực hiện:**

`<Phần ghi nhận xét của giáo viên>`

<br>

<p align="right">
  <b>Duyệt bởi</b><br><br><br>
  <i>Ths. Nguyễn Hồng Hạnh</i>
</p>

---

## 4.3. Thiết kế cơ sở dữ liệu (ERD & Table Design)

### 4.3.1. Quy tắc chuyển đổi từ `4.1 CD` sang `4.3 TD`

1. **Các lớp KHÔNG tạo bảng vật lý trong CSDL:**
   - **6 lớp Điều khiển (`DieuKhien...`):** Thuộc tầng xử lý nghiệp vụ (Backend), không lưu trữ dữ liệu.
   - **`BaoCaoThongKe`:** Lớp tổng hợp phân tích, số liệu được tính toán động (`SUM`, `COUNT`, `GROUP BY`) từ `DON_HANG`, `CHI_TIET_DON_HANG`, `MON_AN` và `DANH_GIA_PHAN_HOI`.
   - **`GioHang` và `ChiTietGioHang`:** Dữ liệu giỏ hàng tạm thời được lưu ở phiên trình duyệt khách hàng (`localStorage`) để phản hồi tức thì và tránh phát sinh bản ghi rác khi khách chưa đặt món; chỉ khi khách bấm xác nhận đặt đơn mới ghi chính thức vào `DON_HANG` và `CHI_TIET_DON_HANG`.
2. **Ánh xạ quan hệ kế thừa và các khóa ngoại quản trị (`4.1 CD → 4.3 TD`):**
   - Áp dụng chiến lược **Single Table Inheritance** gộp `NguoiDung`, `QuanLy`, `NhaBep` thành 1 bảng duy nhất `NGUOI_DUNG` phân biệt bằng cột `vai_tro` (`QUAN_LY` / `NHA_BEP`); hai mã định danh lớp con (`maQuanLy`, `maNhaBep`) dùng chung khóa chính `ma_nguoi_dung`.
   - 3 quan hệ Association `0..1 : 0..*` từ `NhaBep`/`QuanLy` sang `DonHang`, `YeuCauHoTro`, `DanhGiaPhanHoi` được hiện thực bằng 3 khóa ngoại tùy chọn (`ma_nguoi_xu_ly`, `ma_nguoi_tiep_nhan`, `ma_quan_ly_xu_ly`); còn quan hệ quản trị danh mục `QuanLy ..> MonAn`, `QuanLy ..> BanAn` là quan hệ phụ thuộc (`Dependency`) nên không phát sinh khóa ngoại trong `MON_AN` và `BAN_AN`.
3. **Các nguyên tắc toàn vẹn dữ liệu cốt lõi:**
   - **Xóa mềm món ăn:** Dùng cột `trang_thai_mon = 'NGUNG_BAN'`, tuyệt đối không `DELETE` cứng món ăn để bảo toàn lịch sử `CHI_TIET_DON_HANG`.
   - **Chốt đơn giá lịch sử:** Lưu cố định `don_gia` tại thời điểm đặt trong `CHI_TIET_DON_HANG`.
   - **Chống trùng giao dịch SePay (Idempotency):** Cột `ma_giao_dich_sepay` trong `THANH_TOAN_QR` có ràng buộc `UNIQUE` (cho phép `NULL` khi chưa thanh toán).

---

### 4.3.2. Sơ đồ logic ERD (Entity Relationship Diagram)

> Mở file [ERD_NhaHangA.drawio](file:///c:/Downloads/DA_CNPM/docs/ERD_NhaHangA.drawio) trên `app.diagrams.net` để xuất ảnh PNG/SVG 300dpi sắc nét chèn vào Word.

```mermaid
erDiagram
    NGUOI_DUNG {
        varchar ma_nguoi_dung PK
        nvarchar ho_ten
        varchar ten_dang_nhap UK
        varchar mat_khau_ma_hoa
        varchar vai_tro
        nvarchar quyen_quan_tri
        nvarchar khu_vuc_bep
        bit trang_thai_hoat_dong
    }

    KHACH_HANG {
        varchar ma_phien_khach PK
        varchar ma_ban_hien_tai FK
        datetime thoi_gian_truy_cap
        varchar loai_truy_cap
    }

    BAN_AN {
        varchar ma_ban PK
        int so_ban UK
        int suc_chua
        nvarchar vi_tri
        varchar trang_thai_ban
    }

    MA_QR {
        varchar ma_qr PK
        varchar ma_ban FK, UK
        nvarchar duong_dan_dich
        nvarchar du_lieu_anh_qr
        nvarchar thiet_ke_mau
        datetime ngay_cap_nhat
        varchar trang_thai_qr
    }

    DANH_MUC_MON {
        varchar ma_danh_muc PK
        nvarchar ten_danh_muc UK
        nvarchar mo_ta
        int thu_tu_hien_thi
    }

    MON_AN {
        varchar ma_mon PK
        varchar ma_danh_muc FK
        nvarchar ten_mon
        decimal gia_tien
        nvarchar hinh_anh_url
        nvarchar mo_ta_ngan
        nvarchar nguyen_lieu
        nvarchar xuat_xu_lich_su
        float diem_danh_gia_tb
        int so_luot_dat_trong_thang
        varchar trang_thai_mon
    }

    DON_HANG {
        varchar ma_don_hang PK
        varchar ma_ban FK
        varchar ma_phien_khach FK
        varchar ma_nguoi_xu_ly FK
        datetime thoi_gian_tao
        decimal tong_tien
        varchar trang_thai_don
        nvarchar ly_do_huy
    }

    CHI_TIET_DON_HANG {
        varchar ma_chi_tiet_don PK
        varchar ma_don_hang FK
        varchar ma_mon FK
        int so_luong
        decimal don_gia
        nvarchar yeu_cau_cu_the
        varchar trang_thai_mon_trong_don
    }

    THANH_TOAN_QR {
        varchar ma_thanh_toan PK
        varchar ma_don_hang FK, UK
        varchar ma_giao_dich_sepay UK
        decimal so_tien_can_tra
        decimal so_tien_hoan_tra
        nvarchar chuoi_qr_thanh_toan
        datetime thoi_gian_tao
        datetime thoi_gian_xac_nhan
        varchar trang_thai_thanh_toan
    }

    DANH_GIA_PHAN_HOI {
        varchar ma_danh_gia PK
        varchar ma_mon FK
        varchar ma_don_hang FK
        varchar ma_phien_khach FK
        varchar ma_quan_ly_xu_ly FK
        int so_sao
        nvarchar noi_dung_phan_hoi
        datetime thoi_gian_gui
        varchar trang_thai_xu_ly
    }

    YEU_CAU_HO_TRO {
        varchar ma_yeu_cau PK
        varchar ma_ban FK
        varchar ma_phien_khach FK
        varchar ma_nguoi_tiep_nhan FK
        nvarchar ly_do_ho_tro
        datetime thoi_gian_gui
        varchar trang_thai_xu_ly
    }

    BAN_AN ||--|| MA_QR : "sở hữu 1-1"
    BAN_AN |o--o{ KHACH_HANG : "gắn phiên"
    DANH_MUC_MON ||--o{ MON_AN : "phân loại"
    BAN_AN ||--o{ DON_HANG : "phát sinh"
    KHACH_HANG ||--o{ DON_HANG : "đặt"
    NGUOI_DUNG |o--o{ DON_HANG : "chế biến/xử lý"
    DON_HANG ||--|{ CHI_TIET_DON_HANG : "gồm"
    MON_AN ||--o{ CHI_TIET_DON_HANG : "xuất hiện"
    DON_HANG ||--o| THANH_TOAN_QR : "thanh toán"
    MON_AN ||--o{ DANH_GIA_PHAN_HOI : "nhận"
    DON_HANG ||--o{ DANH_GIA_PHAN_HOI : "xác minh"
    KHACH_HANG ||--o{ DANH_GIA_PHAN_HOI : "gửi"
    NGUOI_DUNG |o--o{ DANH_GIA_PHAN_HOI : "xử lý"
    BAN_AN ||--o{ YEU_CAU_HO_TRO : "phát sinh"
    KHACH_HANG ||--o{ YEU_CAU_HO_TRO : "gửi"
    NGUOI_DUNG |o--o{ YEU_CAU_HO_TRO : "tiếp nhận"
```

---

### 4.3.3. Bảng 1 – Danh sách các bảng dữ liệu

| STT | TÊN BẢNG | LOẠI | Ý NGHĨA | GHI CHÚ |
| :---: | :--- | :---: | :--- | :--- |
| 1 | `NGUOI_DUNG` | Danh mục | Lưu tài khoản nhân sự nội bộ (Quản lý và Vận hành Bếp/Nhân viên). | Gộp kế thừa `NguoiDung`, `QuanLy`, `NhaBep`. |
| 2 | `KHACH_HANG` | Nghiệp vụ | Lưu phiên truy cập của khách hàng vãng lai (`session_token`). | Hỗ trợ khách F5 không mất đơn đang theo dõi. |
| 3 | `BAN_AN` | Danh mục | Lưu danh sách bàn ăn vật lý trong nhà hàng. | Định danh cố định theo số bàn `1, 2, 3...`. |
| 4 | `MA_QR` | Danh mục | Lưu mã QR cố định gắn 1–1 với từng bàn ăn. | Gắn URL đích chứa tham số bàn (`?ban=...`). |
| 5 | `DANH_MUC_MON` | Danh mục | Lưu nhóm phân loại thực đơn (Âu, Á, Tráng miệng, Nước uống). | Phục vụ bộ lọc thực đơn trên giao diện. |
| 6 | `MON_AN` | Danh mục | Lưu thông tin chi tiết món ăn, giá bán và trạng thái phục vụ. | Áp dụng xóa mềm (`NGUNG_BAN`), không xóa cứng. |
| 7 | `DON_HANG` | Nghiệp vụ | Lưu thông tin đơn đặt món chính thức và trạng thái chế biến. | Chỉ đẩy sang Bếp khi đã thanh toán thành công. |
| 8 | `CHI_TIET_DON_HANG` | Nghiệp vụ | Lưu từng món ăn cụ thể thuộc một đơn hàng. | Chốt cứng `don_gia` lúc đặt; hỗ trợ hủy lẻ món. |
| 9 | `THANH_TOAN_QR` | Nghiệp vụ | Lưu giao dịch thanh toán VietQR tự động qua SePay Webhook. | Ràng buộc `UNIQUE(ma_giao_dich_sepay)` chống trùng. |
| 10 | `DANH_GIA_PHAN_HOI` | Nghiệp vụ | Lưu đánh giá sao và phản ánh chất lượng món ăn của khách. | Chỉ gửi về trang Quản lý, không hiển thị lên menu. |
| 11 | `YEU_CAU_HO_TRO` | Nghiệp vụ | Lưu yêu cầu gọi nhân viên hỗ trợ trực tiếp từ bàn ăn. | Gửi thông báo kèm số bàn sang Tab Nhân viên. |

---

### 4.3.4. Bảng 2 – Danh sách các thuộc tính chi tiết của từng bảng

#### 1. Bảng `NGUOI_DUNG`

| STT | Thuộc tính | Kiểu dữ liệu | Miền giá trị / Kích thước | Ràng buộc | Ý nghĩa |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 1 | `ma_nguoi_dung` | `VARCHAR` | 20 ký tự | `PK, NOT NULL` | Mã định danh nhân sự (VD: `ND001`). |
| 2 | `ho_ten` | `NVARCHAR` | 100 ký tự | `NOT NULL` | Họ và tên đầy đủ của nhân sự. |
| 3 | `ten_dang_nhap` | `VARCHAR` | 50 ký tự | `UNIQUE, NOT NULL` | Tên đăng nhập duy nhất vào hệ thống. |
| 4 | `mat_khau_ma_hoa` | `VARCHAR` | 255 ký tự | `NOT NULL` | Mật khẩu đã băm an toàn (`bcrypt`/`argon2`). |
| 5 | `vai_tro` | `VARCHAR` | 20 ký tự | `NOT NULL, CHECK ('QUAN_LY','NHA_BEP')` | Vai trò phân quyền (`QUAN_LY` hoặc `NHA_BEP`). |
| 6 | `quyen_quan_tri` | `NVARCHAR` | 50 ký tự | `NULL` | Cấp độ quyền quản trị (áp dụng cho `QUAN_LY`). |
| 7 | `khu_vuc_bep` | `NVARCHAR` | 100 ký tự | `NULL` | Phân khu phụ trách (áp dụng cho `NHA_BEP`). |
| 8 | `trang_thai_hoat_dong` | `BIT` | `0` hoặc `1` | `NOT NULL, DEFAULT 1` | `1`: đang hoạt động; `0`: đã khóa tài khoản. |

#### 2. Bảng `KHACH_HANG`

| STT | Thuộc tính | Kiểu dữ liệu | Miền giá trị / Kích thước | Ràng buộc | Ý nghĩa |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 1 | `ma_phien_khach` | `VARCHAR` | 64 ký tự | `PK, NOT NULL` | Mã phiên truy cập duy nhất (`session_token`). |
| 2 | `ma_ban_hien_tai` | `VARCHAR` | 20 ký tự | `FK → BAN_AN(ma_ban), NULL (NOT NULL khi TRUC_TIEP_TAI_BAN)` | Mã bàn đang gắn kết (`NULL` nếu xem từ xa). |
| 3 | `thoi_gian_truy_cap` | `DATETIME2` | Ngày giờ hệ thống | `NOT NULL, DEFAULT GETDATE()` | Thời điểm khởi tạo phiên truy cập. |
| 4 | `loai_truy_cap` | `VARCHAR` | 30 ký tự | `NOT NULL, CHECK ('TRUC_TIEP_TAI_BAN','TRUC_TUYEN_TU_XA')` | Phân loại khách ngồi tại bàn hay xem từ xa. |

#### 3. Bảng `BAN_AN`

| STT | Thuộc tính | Kiểu dữ liệu | Miền giá trị / Kích thước | Ràng buộc | Ý nghĩa |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 1 | `ma_ban` | `VARCHAR` | 20 ký tự | `PK, NOT NULL` | Mã định danh bàn (VD: `1`, `2`, `3` hoặc `B01`). |
| 2 | `so_ban` | `INT` | `> 0` | `UNIQUE, NOT NULL, CHECK (so_ban > 0)` | Số hiệu bàn hiển thị cho khách, bếp và nhân viên. |
| 3 | `suc_chua` | `INT` | `> 0` | `NOT NULL, CHECK (suc_chua > 0)` | Số lượng chỗ ngồi tối đa của bàn. |
| 4 | `vi_tri` | `NVARCHAR` | 100 ký tự | `NOT NULL` | Khu vực đặt bàn (Tầng 1, Tầng 2, Sân vườn). |
| 5 | `trang_thai_ban` | `VARCHAR` | 20 ký tự | `NOT NULL, DEFAULT 'TRONG', CHECK ('TRONG','DANG_PHUC_VU','BAO_TRI')` | Trạng thái sử dụng hiện tại của bàn. |

#### 4. Bảng `MA_QR`

| STT | Thuộc tính | Kiểu dữ liệu | Miền giá trị / Kích thước | Ràng buộc | Ý nghĩa |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 1 | `ma_qr` | `VARCHAR` | 20 ký tự | `PK, NOT NULL` | Mã định danh duy nhất của mã QR. |
| 2 | `ma_ban` | `VARCHAR` | 20 ký tự | `FK → BAN_AN(ma_ban), UNIQUE, NOT NULL` | Khóa ngoại 1–1 liên kết với đúng 1 bàn ăn. |
| 3 | `duong_dan_dich` | `NVARCHAR` | 255 ký tự | `NOT NULL` | Đường dẫn website kèm tham số bàn (`?ban=1`). |
| 4 | `du_lieu_anh_qr` | `NVARCHAR(MAX)` | Chuỗi URL / Base64 | `NOT NULL` | Dữ liệu ảnh QR phục vụ hiển thị và tải in. |
| 5 | `thiet_ke_mau` | `NVARCHAR` | 255 ký tự | `NULL` | Cấu hình màu sắc, khung viền, logo mã QR. |
| 6 | `ngay_cap_nhat` | `DATETIME2` | Ngày giờ hệ thống | `NOT NULL, DEFAULT GETDATE()` | Thời điểm tạo hoặc cập nhật thiết kế gần nhất. |
| 7 | `trang_thai_qr` | `VARCHAR` | 20 ký tự | `NOT NULL, DEFAULT 'HOAT_DONG', CHECK ('HOAT_DONG','VO_HIEU_HOA')` | Trạng thái hiệu lực của mã QR bàn. |

#### 5. Bảng `DANH_MUC_MON`

| STT | Thuộc tính | Kiểu dữ liệu | Miền giá trị / Kích thước | Ràng buộc | Ý nghĩa |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 1 | `ma_danh_muc` | `VARCHAR` | 20 ký tự | `PK, NOT NULL` | Mã định danh danh mục (`DM_AU`, `DM_A`, `DM_TM`, `DM_NU`). |
| 2 | `ten_danh_muc` | `NVARCHAR` | 100 ký tự | `UNIQUE, NOT NULL` | Tên nhóm món hiển thị trên thanh bộ lọc. |
| 3 | `mo_ta` | `NVARCHAR` | 255 ký tự | `NULL` | Mô tả ngắn về danh mục món ăn. |
| 4 | `thu_tu_hien_thi` | `INT` | `>= 0` | `NOT NULL, DEFAULT 0, CHECK (thu_tu_hien_thi >= 0)` | Thứ tự sắp xếp danh mục trên giao diện thực đơn. |

#### 6. Bảng `MON_AN`

| STT | Thuộc tính | Kiểu dữ liệu | Miền giá trị / Kích thước | Ràng buộc | Ý nghĩa |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 1 | `ma_mon` | `VARCHAR` | 20 ký tự | `PK, NOT NULL` | Mã định danh duy nhất của món ăn. |
| 2 | `ma_danh_muc` | `VARCHAR` | 20 ký tự | `FK → DANH_MUC_MON(ma_danh_muc), NOT NULL` | Nhóm thực đơn chứa món ăn này. |
| 3 | `ten_mon` | `NVARCHAR` | 150 ký tự | `NOT NULL` | Tên hiển thị của món ăn. |
| 4 | `gia_tien` | `DECIMAL(12,0)` | `>= 0` | `NOT NULL, CHECK (gia_tien >= 0)` | Giá bán hiện hành của món ăn (VNĐ). |
| 5 | `hinh_anh_url` | `NVARCHAR` | 500 ký tự | `NULL` | Đường dẫn ảnh minh họa món ăn. |
| 6 | `mo_ta_ngan` | `NVARCHAR` | 500 ký tự | `NULL` | Giới thiệu hương vị, đặc điểm món. |
| 7 | `nguyen_lieu` | `NVARCHAR` | 500 ký tự | `NULL` | Danh sách thành phần nguyên liệu chính. |
| 8 | `xuat_xu_lich_su` | `NVARCHAR` | 1000 ký tự | `NULL` | Thông tin xuất xứ và lịch sử ra đời món ăn. |
| 9 | `diem_danh_gia_tb` | `FLOAT` | `0.0 – 5.0` | `NOT NULL, DEFAULT 0, CHECK (diem_danh_gia_tb BETWEEN 0 AND 5)` | Điểm đánh giá trung bình nội bộ cho Quản lý theo dõi. |
| 10 | `so_luot_dat_trong_thang` | `INT` | `>= 0` | `NOT NULL, DEFAULT 0, CHECK (so_luot_dat_trong_thang >= 0)` | Số lượt đặt trong tháng hiện tại. |
| 11 | `trang_thai_mon` | `VARCHAR` | 20 ký tự | `NOT NULL, DEFAULT 'CON_MON', CHECK ('CON_MON','TAM_HET','NGUNG_BAN')` | Trạng thái phục vụ (`NGUNG_BAN` dùng cho xóa mềm). |

#### 7. Bảng `DON_HANG`

| STT | Thuộc tính | Kiểu dữ liệu | Miền giá trị / Kích thước | Ràng buộc | Ý nghĩa |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 1 | `ma_don_hang` | `VARCHAR` | 30 ký tự | `PK, NOT NULL` | Mã đơn hàng duy nhất (VD: `DH20261209_01`), dùng làm nội dung CK SePay. |
| 2 | `ma_ban` | `VARCHAR` | 20 ký tự | `FK → BAN_AN(ma_ban), NOT NULL` | Bàn ăn phát sinh đơn hàng. |
| 3 | `ma_phien_khach` | `VARCHAR` | 64 ký tự | `FK → KHACH_HANG(ma_phien_khach), NOT NULL` | Phiên khách hàng đã đặt đơn. |
| 4 | `ma_nguoi_xu_ly` | `VARCHAR` | 20 ký tự | `FK → NGUOI_DUNG(ma_nguoi_dung), NULL` | Tài khoản Bếp/Nhân viên tiếp nhận xử lý đơn. |
| 5 | `thoi_gian_tao` | `DATETIME2` | Ngày giờ hệ thống | `NOT NULL, DEFAULT GETDATE()` | Thời điểm khách xác nhận đặt đơn. |
| 6 | `tong_tien` | `DECIMAL(12,0)` | `>= 0` | `NOT NULL, CHECK (tong_tien >= 0)` | Tổng giá trị đơn hàng ròng (VNĐ, đã trừ món hủy). |
| 7 | `trang_thai_don` | `VARCHAR` | 25 ký tự | `NOT NULL, DEFAULT 'CHO_THANH_TOAN', CHECK ('MOI_TAO','CHO_THANH_TOAN','CHO_NHAN','DA_NHAN','DANG_LAM','DA_XONG','DA_HUY')` | Trạng thái vòng đời của đơn hàng. |
| 8 | `ly_do_huy` | `NVARCHAR` | 255 ký tự | `NULL` | Lý do hủy đơn nếu `trang_thai_don = 'DA_HUY'`. |

#### 8. Bảng `CHI_TIET_DON_HANG`

| STT | Thuộc tính | Kiểu dữ liệu | Miền giá trị / Kích thước | Ràng buộc | Ý nghĩa |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 1 | `ma_chi_tiet_don` | `VARCHAR` | 30 ký tự | `PK, NOT NULL` | Mã định danh dòng chi tiết đơn hàng. |
| 2 | `ma_don_hang` | `VARCHAR` | 30 ký tự | `FK → DON_HANG(ma_don_hang), NOT NULL` | Đơn hàng chứa dòng món này. |
| 3 | `ma_mon` | `VARCHAR` | 20 ký tự | `FK → MON_AN(ma_mon), NOT NULL` | Món ăn được khách đặt. |
| 4 | `so_luong` | `INT` | `> 0` | `NOT NULL, CHECK (so_luong > 0)` | Số lượng phần ăn đặt mua. |
| 5 | `don_gia` | `DECIMAL(12,0)` | `>= 0` | `NOT NULL, CHECK (don_gia >= 0)` | **Đơn giá chốt cố định tại thời điểm đặt đơn** (VNĐ). |
| 6 | `yeu_cau_cu_the` | `NVARCHAR` | 255 ký tự | `NULL` | Ghi chú chế biến riêng (VD: ít cay, không hành). |
| 7 | `trang_thai_mon_trong_don` | `VARCHAR` | 20 ký tự | `NOT NULL, DEFAULT 'CHO_XU_LY', CHECK ('CHO_XU_LY','DANG_CHUAN_BI','HOAN_THANH','DA_HUY')` | Tiến độ riêng của từng món để hỗ trợ hủy lẻ. |

#### 9. Bảng `THANH_TOAN_QR`

| STT | Thuộc tính | Kiểu dữ liệu | Miền giá trị / Kích thước | Ràng buộc | Ý nghĩa |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 1 | `ma_thanh_toan` | `VARCHAR` | 30 ký tự | `PK, NOT NULL` | Mã định danh giao dịch thanh toán QR. |
| 2 | `ma_don_hang` | `VARCHAR` | 30 ký tự | `FK → DON_HANG(ma_don_hang), UNIQUE, NOT NULL` | Đơn hàng liên kết 1–1 với giao dịch thanh toán. |
| 3 | `ma_giao_dich_sepay` | `VARCHAR` | 100 ký tự | `UNIQUE (Filtered WHERE NOT NULL), NULL` | Mã giao dịch duy nhất từ SePay Webhook chống trùng lặp. |
| 4 | `so_tien_can_tra` | `DECIMAL(12,0)` | `> 0` | `NOT NULL, CHECK (so_tien_can_tra > 0)` | Số tiền gốc gắn sẵn trên mã VietQR (= `DON_HANG.tong_tien` tại thời điểm tạo thanh toán). |
| 5 | `so_tien_hoan_tra` | `DECIMAL(12,0)` | `0 .. so_tien_can_tra` | `NOT NULL, DEFAULT 0, CHECK (so_tien_hoan_tra >= 0 AND so_tien_hoan_tra <= so_tien_can_tra)` | Tổng số tiền hoàn lại cho khách khi Bếp hủy món/đơn (`UC12`). |
| 6 | `chuoi_qr_thanh_toan` | `NVARCHAR(MAX)` | Chuỗi VietQR / URL | `NOT NULL` | Dữ liệu mã VietQR hiển thị cho khách quét. |
| 7 | `thoi_gian_tao` | `DATETIME2` | Ngày giờ hệ thống | `NOT NULL, DEFAULT GETDATE()` | Thời điểm sinh mã QR thanh toán. |
| 8 | `thoi_gian_xac_nhan` | `DATETIME2` | Ngày giờ hệ thống | `NULL, CHECK (thoi_gian_xac_nhan IS NULL OR thoi_gian_xac_nhan >= thoi_gian_tao)` | Thời điểm SePay Webhook xác nhận tiền về thành công. |
| 9 | `trang_thai_thanh_toan` | `VARCHAR` | 25 ký tự | `NOT NULL, DEFAULT 'CHO_CHUYEN_KHOAN', CHECK ('KHOI_TAO','CHO_CHUYEN_KHOAN','THANH_CONG','THAT_BAI','HET_HAN','HOAN_TIEN_MOT_PHAN','DA_HOAN_TIEN')` | Trạng thái giao dịch thanh toán (hỗ trợ hoàn tiền một phần hoặc toàn bộ). |

#### 10. Bảng `DANH_GIA_PHAN_HOI`

| STT | Thuộc tính | Kiểu dữ liệu | Miền giá trị / Kích thước | Ràng buộc | Ý nghĩa |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 1 | `ma_danh_gia` | `VARCHAR` | 30 ký tự | `PK, NOT NULL` | Mã định danh bản ghi đánh giá/phản ánh. |
| 2 | `ma_mon` | `VARCHAR` | 20 ký tự | `FK → MON_AN(ma_mon), NOT NULL, UQ(ma_don_hang, ma_mon)` | Món ăn được khách đánh giá/phản ánh. |
| 3 | `ma_don_hang` | `VARCHAR` | 30 ký tự | `FK → DON_HANG(ma_don_hang), NOT NULL, UQ(ma_don_hang, ma_mon)` | Đơn hàng xác minh khách đã đặt món này. |
| 4 | `ma_phien_khach` | `VARCHAR` | 64 ký tự | `FK → KHACH_HANG(ma_phien_khach), NOT NULL` | Phiên khách hàng gửi phản hồi. |
| 5 | `ma_quan_ly_xu_ly` | `VARCHAR` | 20 ký tự | `FK → NGUOI_DUNG(ma_nguoi_dung), NULL` | Quản lý đã xem/xử lý phản hồi trên Dashboard. |
| 6 | `so_sao` | `INT` | `1 – 5` | `NOT NULL, CHECK (so_sao BETWEEN 1 AND 5)` | Điểm đánh giá chất lượng món ăn (1–5 sao). |
| 7 | `noi_dung_phan_hoi` | `NVARCHAR` | 1000 ký tự | `NULL` | Nội dung nhận xét hoặc phản ánh chất lượng. |
| 8 | `thoi_gian_gui` | `DATETIME2` | Ngày giờ hệ thống | `NOT NULL, DEFAULT GETDATE()` | Thời điểm khách gửi đánh giá/phản ánh. |
| 9 | `trang_thai_xu_ly` | `VARCHAR` | 20 ký tự | `NOT NULL, DEFAULT 'MOI_GUI', CHECK ('MOI_GUI','DA_XEM','DA_XU_LY')` | Trạng thái xử lý nội bộ tại trang Quản lý. |

#### 11. Bảng `YEU_CAU_HO_TRO`

| STT | Thuộc tính | Kiểu dữ liệu | Miền giá trị / Kích thước | Ràng buộc | Ý nghĩa |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 1 | `ma_yeu_cau` | `VARCHAR` | 30 ký tự | `PK, NOT NULL` | Mã định danh yêu cầu gọi hỗ trợ. |
| 2 | `ma_ban` | `VARCHAR` | 20 ký tự | `FK → BAN_AN(ma_ban), NOT NULL` | Số bàn cần điều nhân viên tới hỗ trợ. |
| 3 | `ma_phien_khach` | `VARCHAR` | 64 ký tự | `FK → KHACH_HANG(ma_phien_khach), NOT NULL` | Phiên khách hàng gửi yêu cầu. |
| 4 | `ma_nguoi_tiep_nhan` | `VARCHAR` | 20 ký tự | `FK → NGUOI_DUNG(ma_nguoi_dung), NULL` | Nhân viên tiếp nhận xử lý yêu cầu (Tab Nhân viên). |
| 5 | `ly_do_ho_tro` | `NVARCHAR` | 255 ký tự | `NULL` | Nội dung ngắn vấn đề cần hỗ trợ (thêm bát đũa, đổi chỗ...). |
| 6 | `thoi_gian_gui` | `DATETIME2` | Ngày giờ hệ thống | `NOT NULL, DEFAULT GETDATE()` | Thời điểm khách bấm nút gọi hỗ trợ. |
| 7 | `trang_thai_xu_ly` | `VARCHAR` | 20 ký tự | `NOT NULL, DEFAULT 'MOI_GUI', CHECK ('MOI_GUI','DA_TIEP_NHAN','DANG_HO_TRO','DA_XU_LY')` | Tiến độ xử lý yêu cầu hỗ trợ. |

---

### 4.3.5. Mục 3 – Mô tả ý nghĩa lưu trữ của từng bảng

1. **`NGUOI_DUNG`:** Lưu trữ thông tin đăng nhập, mật khẩu đã băm và phân quyền (`QUAN_LY` / `NHA_BEP`) cho toàn bộ nhân sự nội bộ, đảm bảo chỉ tài khoản hợp lệ mới truy cập được phân hệ Quản lý hoặc Vận hành (Tab Bếp & Tab Nhân viên).
2. **`KHACH_HANG`:** Lưu trữ phiên làm việc của khách hàng vãng lai (`ma_phien_khach`) gắn với bàn vừa quét QR để khách có thể theo dõi trạng thái đơn và gửi đánh giá/hỗ trợ xuyên suốt bữa ăn mà không cần đăng ký tài khoản.
3. **`BAN_AN`:** Lưu trữ danh mục bàn ăn vật lý của Nhà hàng A (số bàn, vị trí, sức chứa, trạng thái) làm gốc định danh cho mọi đơn hàng và yêu cầu hỗ trợ tại bàn.
4. **`MA_QR`:** Lưu trữ cấu hình và hình ảnh mã QR cố định gắn 1–1 với từng bàn ăn, phục vụ khách quét mở menu đúng số bàn và cho phép Quản lý thay đổi mẫu thiết kế hoặc in lại mã QR.
5. **`DANH_MUC_MON`:** Lưu trữ cấu trúc phân nhóm thực đơn (Đồ ăn Âu, Đồ ăn Á, Tráng miệng, Nước uống) và thứ tự hiển thị nhằm hỗ trợ bộ lọc tìm kiếm món nhanh.
6. **`MON_AN`:** Lưu trữ toàn bộ thông tin giới thiệu, giá bán, lượt đặt trong tháng và trạng thái còn/hết/ngừng bán của từng món ăn; áp dụng xóa mềm (`NGUNG_BAN`) để giữ nguyên tính toàn vẹn cho hóa đơn cũ.
7. **`DON_HANG`:** Là bảng nghiệp vụ trung tâm lưu lịch sử đặt món của từng bàn và phiên khách, kiểm soát chặt chẽ tiến độ từ lúc chờ thanh toán đến khi Bếp chế biến xong hoặc hủy.
8. **`CHI_TIET_DON_HANG`:** Lưu chi tiết từng dòng món trong đơn kèm đơn giá chốt cố định tại thời điểm đặt và ghi chú chế biến, giúp tính đúng doanh thu lịch sử và cho phép Bếp hủy lẻ từng món khi hết nguyên liệu.
9. **`THANH_TOAN_QR`:** Lưu trữ lịch sử tạo mã VietQR và kết quả đối soát tự động từ SePay Webhook (`ma_giao_dich_sepay`), đảm bảo không cộng trùng giao dịch và làm căn cứ hoàn tiền khi Bếp hủy món.
10. **`DANH_GIA_PHAN_HOI`:** Lưu trữ toàn bộ đánh giá sao và phản ánh chất lượng món ăn của khách hàng về trang Quản lý để nhà hàng cải thiện dịch vụ (không hiển thị công khai lên menu).
11. **`YEU_CAU_HO_TRO`:** Lưu trữ các yêu cầu gọi nhân viên theo số bàn và trạng thái tiếp nhận/hoàn tất trên Tab Nhân viên để đảm bảo không bỏ sót yêu cầu của thực khách.

---

### 4.3.6. Bảng 4 – Danh sách các ràng buộc liên bảng (`RTN`)

| STT | Mã | Mô tả ràng buộc toàn vẹn liên bảng |
| :---: | :---: | :--- |
| 1 | `RTN1` | **Quan hệ 1–1 Bàn ăn – Mã QR:** Mỗi `BAN_AN` chỉ gắn với tối đa 1 bản ghi `MA_QR` (`UNIQUE(MA_QR.ma_ban)`). Khi `BAN_AN` ở trạng thái `BAO_TRI`, không cho phép khởi tạo `DON_HANG` mới cho bàn đó. |
| 2 | `RTN2` | **Món ăn thuộc danh mục hợp lệ:** Mọi bản ghi trong `MON_AN` phải có `ma_danh_muc` tồn tại trong `DANH_MUC_MON`. Không được xóa cứng danh mục khi vẫn còn `MON_AN` tham chiếu. |
| 3 | `RTN3` | **Bảo toàn dữ liệu lịch sử (Xóa mềm món ăn):** Không được xóa vật lý (`DELETE`) bản ghi `MON_AN` đã xuất hiện trong `CHI_TIET_DON_HANG`; chỉ được phép chuyển `MON_AN.trang_thai_mon = 'NGUNG_BAN'`. |
| 4 | `RTN4` | **Ràng buộc món khả dụng khi đặt đơn:** Chỉ các `MON_AN` có `trang_thai_mon = 'CON_MON'` mới được phép thêm mới vào `CHI_TIET_DON_HANG`. |
| 5 | `RTN5` | **Chốt đơn giá tại thời điểm đặt:** Khi tạo dòng `CHI_TIET_DON_HANG`, `CHI_TIET_DON_HANG.don_gia` được gán bằng `MON_AN.gia_tien` tại thời điểm đặt và không tự thay đổi khi Quản lý sửa `MON_AN.gia_tien` về sau. |
| 6 | `RTN6` | **Đồng bộ tổng tiền đơn hàng ròng:** `DON_HANG.tong_tien` luôn bằng tổng `(so_luong * don_gia)` của các dòng `CHI_TIET_DON_HANG` thuộc đơn đó có `trang_thai_mon_trong_don <> 'DA_HUY'`. Món bị hủy (`DA_HUY`) không được cộng vào doanh thu ròng. |
| 7 | `RTN7` | **Thanh toán trước khi đẩy sang Bếp:** `DON_HANG.trang_thai_don` chỉ được phép chuyển từ `CHO_THANH_TOAN` sang `CHO_NHAN` (và hiển thị ở Tab Bếp) khi bản ghi `THANH_TOAN_QR` tương ứng có `trang_thai_thanh_toan = 'THANH_CONG'`. |
| 8 | `RTN8` | **Chống trùng giao dịch SePay (Idempotency):** `THANH_TOAN_QR.ma_giao_dich_sepay` phải là duy nhất trên toàn bảng khi khác `NULL`; đồng thời số tiền chuyển khoản xác nhận phải `>= THANH_TOAN_QR.so_tien_can_tra` và `THANH_TOAN_QR.thoi_gian_xac_nhan >= THANH_TOAN_QR.thoi_gian_tao`. |
| 9 | `RTN9` | **Hủy món lẻ / Hủy toàn bộ đơn và Hoàn tiền:** Khi Bếp hủy lẻ 1 món trong đơn đã thanh toán, cộng dồn tiền món hủy vào `THANH_TOAN_QR.so_tien_hoan_tra`, chuyển `trang_thai_thanh_toan = 'HOAN_TIEN_MOT_PHAN'` và luôn đảm bảo `DON_HANG.tong_tien = THANH_TOAN_QR.so_tien_can_tra - THANH_TOAN_QR.so_tien_hoan_tra`. Nếu hủy toàn bộ đơn (hoặc mọi dòng `CHI_TIET_DON_HANG` đều `DA_HUY`) thì `DON_HANG.trang_thai_don = 'DA_HUY'`, `DON_HANG.tong_tien = 0` và `THANH_TOAN_QR.trang_thai_thanh_toan = 'DA_HOAN_TIEN'`. |
| 10 | `RTN10` | **Xác minh món đã đặt & chống spam đánh giá:** Một bản ghi `DANH_GIA_PHAN_HOI(ma_don_hang, ma_mon)` chỉ hợp lệ khi cặp `(ma_don_hang, ma_mon)` tồn tại trong `CHI_TIET_DON_HANG`, `DON_HANG` thuộc đúng `ma_phien_khach` đó và mỗi món trong 1 đơn chỉ được đánh giá tối đa 1 lần (`UNIQUE(ma_don_hang, ma_mon)`). |
| 11 | `RTN11` | **Phân quyền xử lý liên bảng:** `DANH_GIA_PHAN_HOI.ma_quan_ly_xu_ly` (khi khác `NULL`) phải tham chiếu tới `NGUOI_DUNG` có `vai_tro = 'QUAN_LY'`; còn `DON_HANG.ma_nguoi_xu_ly` và `YEU_CAU_HO_TRO.ma_nguoi_tiep_nhan` tham chiếu tới `NGUOI_DUNG` có `vai_tro = 'NHA_BEP'`. |
| 12 | `RTN12` | **Ràng buộc thời gian nghiệp vụ:** Mọi `DON_HANG.thoi_gian_tao` và `YEU_CAU_HO_TRO.thoi_gian_gui` phải lớn hơn hoặc bằng `KHACH_HANG.thoi_gian_truy_cap` của phiên khách hàng tương ứng. |
