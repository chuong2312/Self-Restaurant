# 4.1 THIẾT KẾ CẤU TRÚC HỆ THỐNG – CLASS DIAGRAM (`Form No.4/CD/Ver 1.0`)

> **Hướng dẫn định dạng khi dán vào MS Word (theo quy chuẩn `1.1` & `1.2`):**
> - Font chữ: **Times New Roman**, cỡ chữ **12**, giãn dòng **Multiple 1.2**.
> - Đánh số trang bên phải dạng **Trang X/Y**.
> - Tờ `Form No.4/CD/Ver 1.0` đặt ở trang đầu tiên của bộ tài liệu `CD + SD` (đóng chung cùng `4.2 SD` ở Bước 2 để mang đi thông GVHD xin chữ ký).

---

## TẬP CÁC BIỂU MẪU THÔNG QUA TIẾN ĐỘ

| Mục | Nội dung |
| :--- | :--- |
| **Lớp MH:** | `<SV tự điền>` |
| **Học kỳ/ Năm học:** | `<SV tự điền>` |
| **STT Nhóm:** | 3 |
| **DS Thành viên:** | 1. Lương Anh Minh<br>2. Trần Thượng Anh Tuấn<br>3. Nguyễn Văn Chương<br>4. Nguyễn Đình Dương<br>5. Trần Anh Bảo<br>*(Lưu ý: File PD/CRS/RA gốc đang ghi 5 tên, trong khi `GEMINI.md` ghi nhóm 4 người — nhóm tự xóa đúng 1 tên không tham gia trước khi in)* |
| **Tên tài liệu:** | Thiết kế cấu trúc hệ thống & Hành vi thực hiện tính năng (`4.1 CD` & `4.2 SD`) |
| **Ký hiệu tài liệu:** | **Form No.4/CD/Ver 1.0** |

**Nội dung thực hiện:**
- Xác định và rà soát danh sách lớp thực thể ứng viên (`Candidate Classes`) và lớp thực thể chính thức (`Entity Classes`).
- Đặc tả chi tiết thuộc tính, phương thức và kiểu dữ liệu của các lớp thực thể theo chuẩn UML.
- Lập bảng tổng hợp mối quan hệ UML và xây dựng Biểu đồ lớp tổng thể (`Class Diagram`).
- Xây dựng trọn bộ 12 Biểu đồ tuần tự (`Sequence Diagram`) chuẩn UML cho `UC01–UC12` (mục `4.2 SD`).

**Nhận xét thực hiện:**

`<Phần ghi nhận xét của giáo viên>`

<br>

<p align="right">
  <b>Duyệt bởi</b><br><br><br>
  <i>Ths. Nguyễn Hồng Hạnh</i>
</p>

---

## 4.1. Thiết kế cấu trúc hệ thống (Class Diagram)

### 4.1.1. Rà soát Lớp thực thể ứng viên (`Candidate Classes`) → Lớp thực thể chính thức (`Entity Classes`)

Căn cứ vào bản mô tả bài toán (`PD`), yêu cầu khách hàng (`CRS`), phân tích yêu cầu chức năng (`RA` – `UC01–UC12`) và các quy tắc nghiệp vụ đã thống nhất của dự án **Website giới thiệu và gọi món tại bàn bằng mã QR – Nhà hàng A**, các danh từ/khái niệm ứng viên được trích xuất và rà soát như sau:

| STT | Lớp ứng viên (`Candidate Class`) | Quyết định | Lớp thực thể chính thức | Lý do giữ lại / loại bỏ / chuẩn hóa |
| :---: | :--- | :---: | :--- | :--- |
| 1 | Người dùng hệ thống | **Giữ** | `NguoiDung` *(Abstract)* | Lớp cha trừu tượng chứa thông tin định danh và xác thực chung cho nhân sự nội bộ (mật khẩu lưu dạng mã hóa/hash). |
| 2 | Quản trị viên / Quản lý | **Giữ** | `QuanLy` | Kế thừa `NguoiDung`; thực hiện quản lý thực đơn, bàn/QR, tiếp nhận phản ánh và xem báo cáo thống kê. |
| 3 | Nhà bếp / Nhân viên vận hành | **Giữ & Chuẩn hóa** | `NhaBep` | Kế thừa `NguoiDung`; đại diện cho tài khoản vận hành nội bộ dùng chung (chia 2 khu vực: Tab Bếp nhận/cập nhật/hủy đơn và Tab Nhân viên xử lý gọi hỗ trợ/hoàn tiền). |
| 4 | Nhân viên phục vụ | **Gộp** | *(Gộp vào `NhaBep`)* | Theo quy tắc nghiệp vụ đã chốt, Bếp và Nhân viên dùng chung 1 phân hệ/tài khoản vận hành, không tách bảng tài khoản riêng. |
| 5 | Khách hàng | **Giữ** | `KhachHang` | Đại diện phiên truy cập của thực khách vãng lai (không cần đăng ký tài khoản), định danh bằng `maPhienKhach` (`session_token`) gắn với `maBanHienTai`. |
| 6 | Bàn ăn | **Giữ** | `BanAn` | Quản lý thông tin vật lý của từng bàn (số bàn `1, 2, 3...`, sức chứa, vị trí, trạng thái phục vụ). |
| 7 | Mã QR bàn | **Giữ** | `MaQR` | Quản lý mã QR cố định gắn 1–1 với từng `BanAn` chứa đường dẫn đặt món (`?ban=...`) và mẫu thiết kế ảnh QR. |
| 8 | Danh mục món ăn | **Giữ** | `DanhMucMon` | Phân nhóm thực đơn (Đồ ăn Âu, Đồ ăn Á, Tráng miệng, Nước uống) phục vụ chức năng lọc món trên giao diện. |
| 9 | Món ăn | **Giữ & Điều chỉnh** | `MonAn` | Lưu thông tin chi tiết món, giá bán, nguyên liệu, xuất xứ, lượt đặt trong tháng, trạng thái (`CON_MON`, `TAM_HET`, `NGUNG_BAN` – hỗ trợ xóa mềm). **Loại bỏ** phương thức `layTop5DanhGiaMoiNhat()` vì đánh giá không hiển thị lên menu. |
| 10 | Giỏ hàng | **Giữ** | `GioHang` | Lưu tạm danh sách các món khách hàng đang chọn trong phiên trước khi xác nhận tạo đơn chính thức. |
| 11 | Chi tiết giỏ hàng | **Giữ** | `ChiTietGioHang` | Lưu từng dòng món ăn trong giỏ cùng số lượng và ghi chú chế biến riêng (`yeuCauCuThe`). |
| 12 | Đơn hàng (Order) | **Giữ** | `DonHang` | Thực thể trung tâm lưu đơn đặt món chính thức, theo dõi vòng đời từ `CHO_THANH_TOAN` → `CHO_NHAN` → `DA_NHAN` → `DANG_LAM` → `DA_XONG` / `DA_HUY`. |
| 13 | Chi tiết đơn hàng | **Giữ** | `ChiTietDonHang` | Lưu từng dòng món trong đơn kèm **đơn giá cố định tại thời điểm đặt** (`donGia`) và trạng thái từng món để hỗ trợ bếp hủy lẻ từng món khi hết nguyên liệu. |
| 14 | Giao dịch thanh toán QR | **Giữ & Bổ sung** | `ThanhToanQR` | Quản lý mã VietQR động gắn đúng số tiền/mã đơn và trạng thái xác nhận từ **SePay Webhook**; bổ sung `maGiaoDichSePay` (Unique) để chống trùng giao dịch (idempotency). |
| 15 | Đánh giá & Phản ánh | **Giữ & Điều chỉnh** | `DanhGiaPhanHoi` | Lưu đánh giá sao và phản ánh chất lượng món ăn của khách hàng gửi về trang Quản lý. **Loại bỏ** `duyetHienThi()` vì quy tắc đã chốt là **không hiển thị đánh giá lên menu**. |
| 16 | Yêu cầu gọi nhân viên hỗ trợ | **Giữ** | `YeuCauHoTro` | Ghi nhận yêu cầu gọi nhân viên hỗ trợ theo số bàn khi khách gặp vấn đề về món ăn hoặc chỗ ngồi. |
| 17 | Báo cáo thống kê | **Giữ (Phân tích)** | `BaoCaoThongKe` | Lớp tổng hợp số liệu kinh doanh (doanh thu ròng đã trừ món hủy, món bán chạy, món bị phản ánh) cho Dashboard của Quản lý *(không lưu bảng vật lý ở bước `4.3 TD`)*. |
| 18 | Nhà hàng A | **Loại** | — | Là phạm vi triển khai của toàn bộ hệ thống (chỉ có duy nhất 1 nhà hàng), không cần mô hình hóa thành lớp thực thể riêng. |
| 19 | Thực đơn (Menu) | **Loại** | — | Chỉ là tập hợp hiển thị các đối tượng `DanhMucMon` và `MonAn` đang bán; không có thuộc tính nghiệp vụ độc lập. |
| 20 | Chatbot AI (Gemini) | **Loại khỏi Entity** | — | Là dịch vụ/tác nhân hệ thống ngoài (tích hợp ở tầng dịch vụ/điều khiển phía Backend, đọc ngữ cảnh từ `MonAn`), không phải lớp thực thể lưu trữ. |
| 21 | Các lớp Điều khiển (`DieuKhien...`) | **Tách sang `4.2 SD`** | — | Là các lớp điều phối luồng xử lý (`Control Classes`), không trộn vào biểu đồ Class Diagram thuần lớp Thực thể; sẽ sử dụng trong 12 sơ đồ tuần tự ở Bước 2. |

**Tổng kết:** Hệ thống gồm **15 lớp Thực thể nghiệp vụ chính thức** (`NguoiDung`, `QuanLy`, `NhaBep`, `KhachHang`, `BanAn`, `MaQR`, `DanhMucMon`, `MonAn`, `GioHang`, `ChiTietGioHang`, `DonHang`, `ChiTietDonHang`, `ThanhToanQR`, `DanhGiaPhanHoi`, `YeuCauHoTro`) và **1 lớp Thực thể tổng hợp phân tích** (`BaoCaoThongKe`).

---

### 4.1.2. Đặc tả chi tiết các Lớp Thực thể chính thức

Quy ước mức độ truy cập (Visibility) chuẩn UML: `-` (Private), `#` (Protected), `+` (Public).

#### Nhóm 1: Người dùng và Tác nhân hệ thống

**1. Lớp `NguoiDung` *(Abstract Class)***
- **Vai trò:** Lớp cha trừu tượng chứa thông tin định danh và xác thực cho nhân sự nội bộ (`QuanLy`, `NhaBep`).
- **Thuộc tính:**
  - `# maNguoiDung : String` — Khóa chính định danh duy nhất (VD: `ND001`).
  - `# hoTen : String` — Họ và tên nhân sự, không rỗng.
  - `# tenDangNhap : String` — Tên đăng nhập duy nhất (`Unique`).
  - `# matKhauMaHoa : String` — Mật khẩu đã băm an toàn (Hash), không lưu dạng thuần.
  - `# vaiTro : EnumVaiTro` — Giá trị: `QUAN_LY`, `NHA_BEP`.
  - `# trangThaiHoatDong : boolean` — `true` nếu tài khoản đang hoạt động.
- **Phương thức:**
  - `+ dangNhap(tenDN: String, matKhau: String) : boolean`
  - `+ dangXuat() : void`
  - `+ doiMatKhau(mkCu: String, mkMoi: String) : boolean`

**2. Lớp `QuanLy` *(Kế thừa `NguoiDung`)***
- **Vai trò:** Quản trị viên/Quản lý nhà hàng, quản lý thực đơn, bàn/QR, xem phản ánh và báo cáo thống kê.
- **Thuộc tính:**
  - `- maQuanLy : String` — Mã định danh riêng của quản lý.
  - `- quyenQuanTri : String` — Cấp độ quyền hạn (mặc định `FULL_ACCESS`).
- **Phương thức:**
  - `+ capNhatThucDon(mon: MonAn) : boolean` — Thêm, sửa hoặc ngừng bán món ăn (`UC07`).
  - `+ quanLyBanVaQR(ban: BanAn) : MaQR` — Tạo mới hoặc cập nhật mã QR cho bàn (`UC08`).
  - `+ xemBaoCao(tuNgay: DateTime, denNgay: DateTime) : BaoCaoThongKe` — Truy xuất báo cáo doanh thu, món bán chạy, phản ánh (`UC09`).
  - `+ xemVaXuLyPhanHoi(maDG: String, ghiChu: String) : void` — Xem và đánh dấu đã xử lý phản ánh của khách trên trang Quản lý *(không công khai lên menu)*.

**3. Lớp `NhaBep` *(Kế thừa `NguoiDung`)***
- **Vai trò:** Đại diện tài khoản vận hành nội bộ dùng chung (Tab Bếp: tiếp nhận đơn đã thanh toán, cập nhật tiến độ chế biến, hủy món khi hết nguyên liệu; Tab Nhân viên: tiếp nhận yêu cầu hỗ trợ bàn, phục vụ món xong và xử lý hoàn tiền).
- **Thuộc tính:**
  - `- maNhaBep : String` — Mã định danh tài khoản vận hành bếp/nhân viên.
  - `- khuVucBep : String` — Phân khu phụ trách (Bếp Âu, Bếp Á, Pha chế, Phục vụ bàn).
- **Phương thức:**
  - `+ xemDanhSachDonHang() : List<DonHang>` — Lấy danh sách đơn hàng đã thanh toán gửi về bếp (`UC04`).
  - `+ capNhatTrangThaiDon(maDon: String, trangThaiMoi: EnumTrangThaiDon) : boolean` — Chuyển trạng thái đơn: `CHO_NHAN → DA_NHAN → DANG_LAM → DA_XONG` (`UC06`).
  - `+ huyMonHoacDon(maDon: String, maChiTiet: String, lyDo: String) : boolean` — Hủy món/đơn khi hết nguyên liệu và báo nhân viên hoàn tiền (`UC12`).
  - `+ xacNhanHoTro(maYeuCau: String) : boolean` — Tiếp nhận và xác nhận xử lý yêu cầu gọi hỗ trợ tại bàn (`UC05`).

**4. Lớp `KhachHang`**
- **Vai trò:** Đại diện phiên tương tác của khách hàng truy cập website từ xa hoặc quét QR trực tiếp tại bàn (hỗ trợ khách vãng lai qua `session_token` lưu ở client).
- **Thuộc tính:**
  - `- maPhienKhach : String` — Mã phiên truy cập duy nhất (`session_token`).
  - `- maBanHienTai : String` — Mã bàn gắn kết sau khi quét QR (`null` nếu chỉ xem từ xa).
  - `- thoiGianTruyCap : DateTime` — Thời điểm bắt đầu phiên truy cập.
  - `- loaiTruyCap : EnumLoaiTruyCap` — Giá trị: `TRUC_TIEP_TAI_BAN`, `TRUC_TUYEN_TU_XA`.
- **Phương thức:**
  - `+ ganBanTuQR(maBan: String) : void` — Liên kết phiên khách hàng với bàn vừa quét mã QR (`UC01`).
  - `+ layDanhSachDonTrongPhien() : List<DonHang>` — Truy xuất các đơn đã đặt trong phiên ngồi tại bàn (`UC04`).
  - `+ guiYeuCauHoTro(noiDung: String) : YeuCauHoTro` — Tạo yêu cầu gọi nhân viên hỗ trợ tại bàn (`UC05`).

---

#### Nhóm 2: Bàn ăn và Mã QR

**5. Lớp `BanAn`**
- **Vai trò:** Lưu trữ thông tin từng bàn phục vụ trong nhà hàng.
- **Thuộc tính:**
  - `- maBan : String` — Khóa chính định danh bàn (VD: `1`, `2`, `3` hoặc `B01`, `B02`).
  - `- soBan : int` — Số hiệu bàn hiển thị cho khách và bếp (`> 0`).
  - `- sucChua : int` — Số chỗ ngồi tối đa của bàn.
  - `- viTri : String` — Khu vực đặt bàn (Tầng 1, Tầng 2, Sân vườn).
  - `- trangThaiBan : EnumTrangThaiBan` — Giá trị: `TRONG`, `DANG_PHUC_VU`, `BAO_TRI`.
- **Phương thức:**
  - `+ capNhatTrangThai(trangThai: EnumTrangThaiBan) : void`
  - `+ kiemTraKhaDung() : boolean` — Trả về `true` nếu bàn không ở trạng thái `BAO_TRI`.
  - `+ layThongTinQR() : MaQR`

**6. Lớp `MaQR`**
- **Vai trò:** Quản lý mã QR cố định gắn 1–1 với từng bàn ăn.
- **Thuộc tính:**
  - `- maQR : String` — Khóa chính định danh mã QR.
  - `- maBan : String` — Khóa ngoại liên kết `1–1` với `BanAn`.
  - `- duongDanDich : String` — URL website nhà hàng kèm tham số bàn (VD: `.../menu?ban=1`).
  - `- duLieuAnhQR : String` — Đường dẫn hoặc chuỗi Base64 của ảnh QR.
  - `- thietKeMau : String` — Cấu hình giao diện/màu sắc/logo của mã QR.
  - `- ngayCapNhat : DateTime` — Thời điểm tạo hoặc chỉnh sửa thiết kế QR gần nhất.
  - `- trangThaiQR : EnumTrangThaiQR` — Giá trị: `HOAT_DONG`, `VO_HIEU_HOA`.
- **Phương thức:**
  - `+ sinhAnhQR(urlDich: String, thietKe: String) : String` (`UC08`)
  - `+ giaiMaLayMaBan() : String` (`UC01`)
  - `+ capNhatThietKe(thietKeMoi: String) : void`

---

#### Nhóm 3: Thực đơn và Món ăn

**7. Lớp `DanhMucMon`**
- **Vai trò:** Phân loại nhóm món ăn phục vụ bộ lọc trên menu.
- **Thuộc tính:**
  - `- maDanhMuc : String` — Khóa chính (VD: `DM_AU`, `DM_A`, `DM_TM`, `DM_NU`).
  - `- tenDanhMuc : String` — Tên hiển thị: Đồ ăn Âu, Đồ ăn Á, Tráng miệng, Nước uống.
  - `- moTa : String` — Mô tả ngắn gọn về nhóm món.
  - `- thuTuHienThi : int` — Thứ tự sắp xếp trên thanh bộ lọc menu.
- **Phương thức:**
  - `+ layDanhSachMonThuocDanhMuc() : List<MonAn>` — Trả về các món còn bán (`trangThaiMon != NGUNG_BAN`) thuộc danh mục (`UC02`).
  - `+ capNhatTen(tenMoi: String) : void`

**8. Lớp `MonAn`**
- **Vai trò:** Lưu thông tin chi tiết, giá cả, độ phổ biến và trạng thái phục vụ của món ăn (hỗ trợ xóa mềm bằng `NGUNG_BAN`).
- **Thuộc tính:**
  - `- maMon : String` — Khóa chính định danh món ăn.
  - `- maDanhMuc : String` — Khóa ngoại trỏ tới `DanhMucMon`.
  - `- tenMon : String` — Tên món ăn, không rỗng.
  - `- giaTien : double` — Đơn giá bán (VNĐ), `>= 0`.
  - `- hinhAnhURL : String` — Đường dẫn ảnh minh họa món ăn.
  - `- moTaNgan : String` — Giới thiệu chung về hương vị và đặc điểm món.
  - `- nguyenLieu : String` — Danh sách thành phần nguyên liệu chính.
  - `- xuatXuLichSu : String` — Thông tin xuất xứ và lịch sử ra đời của món ăn.
  - `- diemDanhGiaTB : float` — Điểm đánh giá trung bình từ `0.0` đến `5.0` *(phục vụ Quản lý theo dõi chất lượng trên Dashboard)*.
  - `- soLuotDatTrongThang : int` — Số phần đã được đặt trong tháng hiện tại (`>= 0`).
  - `- trangThaiMon : EnumTrangThaiMon` — Giá trị: `CON_MON`, `TAM_HET`, `NGUNG_BAN`.
- **Phương thức:**
  - `+ layChiTietMon() : MonAn` — Trả về thông tin chi tiết món hiển thị cho khách (`UC02`). *(Đã loại bỏ `layTop5DanhGiaMoiNhat()` theo quy tắc đánh giá không hiển thị lên menu).*
  - `+ tangLuotDatThang(soLuong: int) : void` — Cộng dồn lượt đặt khi đơn hàng thanh toán thành công.
  - `+ capNhatDiemDanhGia(diemMoi: float) : void` — Cập nhật lại `diemDanhGiaTB` nội bộ khi khách gửi đánh giá mới.
  - `+ doiTrangThai(trangThaiMoi: EnumTrangThaiMon) : void` — Chuyển trạng thái (`CON_MON` / `TAM_HET` / `NGUNG_BAN`).

---

#### Nhóm 4: Giỏ hàng, Đơn hàng và Thanh toán

**9. Lớp `GioHang`**
- **Vai trò:** Lưu danh sách món ăn khách đang chọn trước khi xác nhận đặt đơn.
- **Thuộc tính:**
  - `- maGioHang : String` — Khóa chính định danh giỏ hàng.
  - `- maPhienKhach : String` — Khóa ngoại gắn với phiên `KhachHang`.
  - `- maBan : String` — Mã bàn hiện tại của khách.
  - `- danhSachMonChon : List<ChiTietGioHang>` — Tập hợp các dòng món trong giỏ.
  - `- tongTienTamTinh : double` — Tổng giá trị các món trong giỏ (`>= 0`).
- **Phương thức:**
  - `+ themMon(mon: MonAn, soLuong: int, ghiChu: String) : void` (`UC03`)
  - `+ capNhatSoLuong(maMon: String, soLuongMoi: int) : void`
  - `+ xoaMon(maMon: String) : void`
  - `+ tinhTongTien() : double`
  - `+ xoaSachGio() : void`

**10. Lớp `ChiTietGioHang`**
- **Vai trò:** Biểu diễn từng dòng món ăn nằm trong `GioHang`.
- **Thuộc tính:**
  - `- maChiTietGio : String` — Khóa chính dòng giỏ hàng.
  - `- maMon : String` — Khóa ngoại trỏ tới `MonAn`.
  - `- soLuong : int` — Số lượng phần ăn (`> 0`).
  - `- yeuCauCuThe : String` — Ghi chú riêng cho món (VD: ít cay, không hành).
  - `- donGiaLucChon : double` — Đơn giá tại thời điểm thêm vào giỏ.
- **Phương thức:**
  - `+ tinhThanhTien() : double` — Trả về `soLuong * donGiaLucChon`.
  - `+ capNhatGhiChu(ghiChuMoi: String) : void`

**11. Lớp `DonHang`**
- **Vai trò:** Thực thể trung tâm lưu đơn đặt món chính thức; chỉ đẩy xuống Bếp khi thanh toán thành công.
- **Thuộc tính:**
  - `- maDonHang : String` — Khóa chính định danh đơn hàng (VD: `DH20261208_01`).
  - `- maBan : String` — Khóa ngoại xác định bàn đặt món.
  - `- maPhienKhach : String` — Khóa ngoại xác định phiên khách đặt đơn.
  - `- thoiGianTao : DateTime` — Thời điểm khách nhấn đặt đơn.
  - `- tongTien : double` — Tổng giá trị đơn hàng cần thanh toán (VNĐ).
  - `- trangThaiDon : EnumTrangThaiDon` — Giá trị: `MOI_TAO`, `CHO_THANH_TOAN`, `CHO_NHAN`, `DA_NHAN`, `DANG_LAM`, `DA_XONG`, `DA_HUY`.
  - `- lyDoHuy : String` — Ghi chú lý do nếu đơn bị hủy (mặc định rỗng).
- **Phương thức:**
  - `+ taoTuGioHang(gio: GioHang) : DonHang` — Khởi tạo đơn hàng ở trạng thái `CHO_THANH_TOAN` (`UC03`).
  - `+ layDanhSachChiTiet() : List<ChiTietDonHang>` — Trả về danh sách các dòng món đã đặt trong đơn (`UC04`, `UC10`).
  - `+ tinhTongTien() : double` — Cộng tổng thành tiền các `ChiTietDonHang` còn hiệu lực (không tính món `DA_HUY`).
  - `+ chuyenTrangThai(trangThaiMoi: EnumTrangThaiDon) : boolean` — Chuyển trạng thái hợp lệ (`UC06`, `UC11`).
  - `+ huyDon(lyDo: String) : boolean` — Chuyển đơn sang `DA_HUY` và lưu lý do hủy (`UC12`).
  - `+ guiThongBaoBep() : void` — Đẩy đơn hàng sang màn hình Nhà bếp ngay sau khi SePay Webhook xác nhận thanh toán (`UC11`).

**12. Lớp `ChiTietDonHang`**
- **Vai trò:** Lưu từng món ăn cụ thể trong `DonHang` với đơn giá chốt cố định tại thời điểm đặt, phục vụ theo dõi và hủy lẻ từng món.
- **Thuộc tính:**
  - `- maChiTietDon : String` — Khóa chính chi tiết đơn.
  - `- maDonHang : String` — Khóa ngoại trỏ tới `DonHang`.
  - `- maMon : String` — Khóa ngoại trỏ tới `MonAn`.
  - `- soLuong : int` — Số lượng phần đặt (`> 0`).
  - `- donGia : double` — **Đơn giá cố định tại thời điểm đặt đơn** (bảo toàn lịch sử doanh thu).
  - `- yeuCauCuThe : String` — Yêu cầu chế biến riêng khách đã nhập.
  - `- trangThaiMonTrongDon : EnumTrangThaiChiTiet` — Giá trị: `CHO_XU_LY`, `DANG_CHUAN_BI`, `HOAN_THANH`, `DA_HUY`.
- **Phương thức:**
  - `+ tinhThanhTien() : double` — Trả về `soLuong * donGia` (trả về `0` nếu `DA_HUY`).
  - `+ capNhatTrangThai(trangThaiMoi: EnumTrangThaiChiTiet) : void` — Cập nhật tiến độ chế biến của từng món trong đơn (`UC06`).
  - `+ huyMonTrongDon(lyDo: String) : void` — Đánh dấu hủy món khi hết nguyên liệu (`UC12`).

**13. Lớp `ThanhToanQR`**
- **Vai trò:** Quản lý giao dịch thanh toán chuyển khoản VietQR tự động qua **SePay Webhook**.
- **Thuộc tính:**
  - `- maThanhToan : String` — Khóa chính giao dịch thanh toán.
  - `- maDonHang : String` — Khóa ngoại liên kết `1–1` với `DonHang`.
  - `- maGiaoDichSePay : String` — Mã giao dịch duy nhất từ SePay (`Unique`, chống ghi nhận trùng/idempotency).
  - `- soTienCanTra : double` — Số tiền tự động gán bằng `DonHang.tongTien`.
  - `- soTienHoanTra : double` — Tổng số tiền hoàn lại cho khách khi bếp hủy món/đơn (`>= 0`, mặc định `0`).
  - `- chuoiQRThanhToan : String` — Dữ liệu mã VietQR chứa sẵn số tiền và mã đơn hàng.
  - `- thoiGianTao : DateTime` — Thời điểm sinh mã QR thanh toán.
  - `- thoiGianXacNhan : DateTime` — Thời điểm SePay Webhook xác nhận giao dịch thành công.
  - `- trangThaiThanhToan : EnumTrangThaiTT` — Giá trị: `KHOI_TAO`, `CHO_CHUYEN_KHOAN`, `THANH_CONG`, `THAT_BAI`, `HET_HAN`, `HOAN_TIEN_MOT_PHAN`, `DA_HOAN_TIEN`.
- **Phương thức:**
  - `+ taoMaQRThanhToan(maDon: String, soTien: double) : String` (`UC11`)
  - `+ xacNhanThanhToanThanhCong(maGDSePay: String, soTienNhan: double) : boolean` — Đối chiếu mã giao dịch duy nhất và đủ số tiền trước khi chuyển `THANH_CONG` (`UC11`).
  - `+ danhDauHoanTien(soTienHoan: double) : void` — Ghi nhận hoàn tiền trực tiếp qua nhân viên khi bếp hủy món/đơn (`UC12`).

---

#### Nhóm 5: Phản hồi, Hỗ trợ và Báo cáo

**14. Lớp `DanhGiaPhanHoi`**
- **Vai trò:** Lưu đánh giá sao và phản ánh của khách hàng về món ăn đã dùng, **chỉ gửi về trang Quản lý** để kiểm soát chất lượng (không hiển thị lên menu).
- **Thuộc tính:**
  - `- maDanhGia : String` — Khóa chính định danh phản hồi.
  - `- maMon : String` — Khóa ngoại trỏ tới `MonAn` được đánh giá.
  - `- maDonHang : String` — Khóa ngoại xác minh món ăn thuộc đơn đã đặt.
  - `- maPhienKhach : String` — Khóa ngoại trỏ tới phiên `KhachHang`.
  - `- soSao : int` — Điểm đánh giá từ `1` đến `5` sao.
  - `- noiDungPhanHoi : String` — Nội dung nhận xét hoặc phản ánh chất lượng món ăn.
  - `- thoiGianGui : DateTime` — Thời điểm khách gửi đánh giá/phản ánh.
  - `- trangThaiXuLy : EnumTrangThaiDG` — Giá trị: `MOI_GUI`, `DA_XEM`, `DA_XU_LY` *(nội bộ trang Quản lý)*.
- **Phương thức:**
  - `+ guiDanhGia(soSao: int, noiDung: String) : boolean` — Kiểm tra hợp lệ (`1–5` sao) và lưu trạng thái `MOI_GUI` về trang Quản lý (`UC10`).
  - `+ danhDauDaXuLy() : void` — Quản lý xác nhận đã tiếp nhận/xử lý phản ánh trên trang Quản lý. *(Đã bỏ `duyetHienThi()` vì không hiển thị lên menu).*

**15. Lớp `YeuCauHoTro`**
- **Vai trò:** Ghi nhận yêu cầu gọi nhân viên hỗ trợ trực tiếp từ bàn ăn gửi tới màn hình vận hành (Tab Nhân viên).
- **Thuộc tính:**
  - `- maYeuCau : String` — Khóa chính định danh yêu cầu hỗ trợ.
  - `- maBan : String` — Khóa ngoại xác định số bàn cần điều nhân viên tới.
  - `- maPhienKhach : String` — Khóa ngoại gắn với phiên khách gửi yêu cầu.
  - `- lyDoHoTro : String` — Mô tả ngắn vấn đề (VD: cần thêm dụng cụ, đổi chỗ, hỏi món).
  - `- thoiGianGui : DateTime` — Thời điểm khách bấm nút gọi nhân viên.
  - `- trangThaiXuLy : EnumTrangThaiHT` — Giá trị: `MOI_GUI`, `DA_TIEP_NHAN`, `DANG_HO_TRO`, `DA_XU_LY`.
- **Phương thức:**
  - `+ taoYeuCau(maBan: String, lyDo: String) : YeuCauHoTro` (`UC05`)
  - `+ capNhatTrangThai(trangThaiMoi: EnumTrangThaiHT) : void`

**16. Lớp `BaoCaoThongKe` *(Entity / Analytics – không lưu bảng vật lý)***
- **Vai trò:** Tổng hợp số liệu kinh doanh và chất lượng phục vụ hiển thị trên Dashboard của Quản lý (`UC09`).
- **Thuộc tính:**
  - `- maBaoCao : String` — Mã định danh báo cáo kết xuất.
  - `- tuNgay : DateTime` — Mốc thời gian bắt đầu thống kê.
  - `- denNgay : DateTime` — Mốc thời gian kết thúc thống kê.
  - `- tongDoanhThu : double` — Tổng doanh thu ròng từ các đơn/món hợp lệ (đã trừ món `DA_HUY`).
  - `- danhSachMonBanChay : List<MonAn>` — Danh sách món có số lượt đặt cao nhất trong kỳ.
  - `- danhSachMonBiPhanAnh : List<MonAn>` — Danh sách món có phản hồi tiêu cực (`1–2` sao).
  - `- tongSoDonHoanThanh : int` — Tổng số đơn phục vụ thành công.
- **Phương thức:**
  - `+ tongHopDoanhThu(tuNgay: DateTime, denNgay: DateTime) : double` (`UC09`)
  - `+ thongKeMonPhoBien(topN: int) : List<MonAn>` (`UC09`)
  - `+ thongKeMonBiPhanAnh() : List<MonAn>` (`UC09`)

---

### 4.1.3. Bảng tổng hợp mối quan hệ giữa các lớp

| STT | Lớp nguồn (`Source`) | Loại quan hệ UML | Lớp đích (`Target`) | Bội số (`Source : Target`) | Ý nghĩa nghiệp vụ |
| :---: | :--- | :--- | :--- | :---: | :--- |
| 1 | `QuanLy` | Kế thừa (`Generalization`) | `NguoiDung` | — | `QuanLy` kế thừa thông tin định danh và phương thức xác thực từ `NguoiDung`. |
| 2 | `NhaBep` | Kế thừa (`Generalization`) | `NguoiDung` | — | `NhaBep` (tài khoản vận hành Bếp & Nhân viên) kế thừa từ `NguoiDung`. |
| 3 | `BanAn` | Hợp thành (`Composition`) | `MaQR` | `1 : 1` | Mỗi bàn sở hữu duy nhất 1 mã QR cố định; xóa bàn thì mã QR hết hiệu lực. |
| 4 | `DanhMucMon` | Kết tập (`Aggregation`) | `MonAn` | `1 : 0..*` | Một danh mục gồm nhiều món ăn; món ăn có thể chuyển sang danh mục khác. |
| 5 | `GioHang` | Hợp thành (`Composition`) | `ChiTietGioHang` | `1 : 0..*` | Giỏ hàng chứa các dòng món chọn; xóa giỏ hàng thì chi tiết giỏ bị xóa theo. |
| 6 | `DonHang` | Hợp thành (`Composition`) | `ChiTietDonHang` | `1 : 1..*` | Đơn hàng bắt buộc chứa ít nhất 1 món ăn; không tồn tại chi tiết rời rạc ngoài đơn. |
| 7 | `BanAn` | Kết hợp (`Association`) | `KhachHang` | `0..1 : 0..*` | Một bàn gắn với nhiều phiên khách quét QR; khách xem từ xa chưa gắn bàn (`0..1`). |
| 8 | `KhachHang` | Kết hợp (`Association`) | `GioHang` | `1 : 0..1` | Mỗi phiên khách hàng có tối đa 1 giỏ hàng đang thao tác. |
| 9 | `KhachHang` | Kết hợp (`Association`) | `DonHang` | `1 : 0..*` | Một phiên khách có thể đặt một hoặc nhiều đơn hàng khi ngồi tại bàn. |
| 10 | `BanAn` | Kết hợp (`Association`) | `DonHang` | `1 : 0..*` | Một bàn tiếp nhận nhiều đơn hàng theo thời gian; mỗi đơn gắn với đúng 1 bàn. |
| 11 | `DonHang` | Kết hợp (`Association`) | `ThanhToanQR` | `1 : 0..1` | Mỗi đơn hàng phát sinh 1 giao dịch thanh toán VietQR tương ứng tổng tiền. |
| 12 | `MonAn` | Kết hợp (`Association`) | `ChiTietGioHang` | `1 : 0..*` | Một món ăn có thể được chọn vào nhiều dòng chi tiết giỏ hàng khác nhau. |
| 13 | `MonAn` | Kết hợp (`Association`) | `ChiTietDonHang` | `1 : 0..*` | Một món ăn xuất hiện trong nhiều dòng chi tiết đơn hàng của nhiều khách. |
| 14 | `MonAn` | Kết hợp (`Association`) | `DanhGiaPhanHoi` | `1 : 0..*` | Một món ăn có thể nhận nhiều đánh giá sao và phản ánh từ khách hàng. |
| 15 | `DonHang` | Kết hợp (`Association`) | `DanhGiaPhanHoi` | `1 : 0..*` | Đánh giá/phản ánh gắn với các món ăn thực tế có trong đơn hàng đã đặt. |
| 16 | `KhachHang` | Kết hợp (`Association`) | `DanhGiaPhanHoi` | `1 : 0..*` | Một phiên khách hàng có thể gửi đánh giá/phản ánh về các món đã dùng. |
| 17 | `BanAn` | Kết hợp (`Association`) | `YeuCauHoTro` | `1 : 0..*` | Một bàn có thể phát sinh nhiều yêu cầu gọi nhân viên hỗ trợ. |
| 18 | `KhachHang` | Kết hợp (`Association`) | `YeuCauHoTro` | `1 : 0..*` | Khách hàng gửi yêu cầu gọi nhân viên hỗ trợ trong phiên ngồi tại bàn. |
| 19 | `NhaBep` | Kết hợp (`Association`) | `DonHang` | `0..1 : 0..*` | Bộ phận Bếp tiếp nhận, cập nhật trạng thái hoặc hủy các đơn đã thanh toán (`0..1` khi đơn chưa giao bếp). |
| 20 | `NhaBep` | Kết hợp (`Association`) | `YeuCauHoTro` | `0..1 : 0..*` | Bộ phận Nhân viên (Tab Nhân viên) tiếp nhận và xử lý yêu cầu hỗ trợ bàn (`0..1` khi mới gửi). |
| 21 | `QuanLy` | Kết hợp (`Association`) | `DanhGiaPhanHoi` | `0..1 : 0..*` | Quản lý xem và xử lý toàn bộ đánh giá/phản ánh gửi về trang Quản lý (`0..1` khi mới gửi). |
| 22 | `QuanLy` | Phụ thuộc (`Dependency`) | `MonAn` | — | Quản lý thực hiện thêm, sửa, bật/tắt trạng thái hoặc xóa mềm (`NGUNG_BAN`) món ăn (`UC07`). |
| 23 | `QuanLy` | Phụ thuộc (`Dependency`) | `BanAn` | — | Quản lý thực hiện thêm, sửa bàn và sinh/cập nhật mã QR tương ứng (`UC08`). |
| 24 | `QuanLy` | Phụ thuộc (`Dependency`) | `BaoCaoThongKe` | — | Quản lý truy xuất và xem báo cáo tổng hợp trên Dashboard (`UC09`). |
| 25 | `BaoCaoThongKe` | Phụ thuộc (`Dependency`) | `DonHang`, `MonAn`, `DanhGiaPhanHoi` | — | `BaoCaoThongKe` đọc và tổng hợp dữ liệu từ 3 lớp này mà không sở hữu vòng đời của chúng. |

---

### 4.1.4. Biểu đồ Lớp tổng thể (`Class Diagram` – thuần lớp Thực thể)

> **File sơ đồ đi kèm để mở/xuất ảnh sắc nét chèn vào Word:**
> - **Draw.io:** `docs/ClassDiagram_NhaHangA.drawio` *(mở trực tiếp bằng [app.diagrams.net](https://app.diagrams.net) → File → Export as → PNG 300% hoặc SVG)*.
> - **PlantUML:** `docs/ClassDiagram_NhaHangA.puml` *(dùng để render ảnh vector SVG/PNG hoặc đối chiếu nhanh)*.

```mermaid
classDiagram
    direction TB

    class NguoiDung {
        <<abstract>>
        #maNguoiDung : String
        #hoTen : String
        #tenDangNhap : String
        #matKhauMaHoa : String
        #vaiTro : EnumVaiTro
        #trangThaiHoatDong : boolean
        +dangNhap(tenDN, matKhau) boolean
        +dangXuat() void
        +doiMatKhau(mkCu, mkMoi) boolean
    }

    class QuanLy {
        -maQuanLy : String
        -quyenQuanTri : String
        +capNhatThucDon(mon) boolean
        +quanLyBanVaQR(ban) MaQR
        +xemBaoCao(tuNgay, denNgay) BaoCaoThongKe
        +xemVaXuLyPhanHoi(maDG, ghiChu) void
    }

    class NhaBep {
        -maNhaBep : String
        -khuVucBep : String
        +xemDanhSachDonHang() List~DonHang~
        +capNhatTrangThaiDon(maDon, trangThaiMoi) boolean
        +huyMonHoacDon(maDon, maChiTiet, lyDo) boolean
        +xacNhanHoTro(maYeuCau) boolean
    }

    class KhachHang {
        -maPhienKhach : String
        -maBanHienTai : String
        -thoiGianTruyCap : DateTime
        -loaiTruyCap : EnumLoaiTruyCap
        +ganBanTuQR(maBan) void
        +layDanhSachDonTrongPhien() List~DonHang~
        +guiYeuCauHoTro(noiDung) YeuCauHoTro
    }

    class BanAn {
        -maBan : String
        -soBan : int
        -sucChua : int
        -viTri : String
        -trangThaiBan : EnumTrangThaiBan
        +capNhatTrangThai(trangThai) void
        +kiemTraKhaDung() boolean
        +layThongTinQR() MaQR
    }

    class MaQR {
        -maQR : String
        -maBan : String
        -duongDanDich : String
        -duLieuAnhQR : String
        -thietKeMau : String
        -ngayCapNhat : DateTime
        -trangThaiQR : EnumTrangThaiQR
        +sinhAnhQR(urlDich, thietKe) String
        +giaiMaLayMaBan() String
        +capNhatThietKe(thietKeMoi) void
    }

    class DanhMucMon {
        -maDanhMuc : String
        -tenDanhMuc : String
        -moTa : String
        -thuTuHienThi : int
        +layDanhSachMonThuocDanhMuc() List~MonAn~
        +capNhatTen(tenMoi) void
    }

    class MonAn {
        -maMon : String
        -maDanhMuc : String
        -tenMon : String
        -giaTien : double
        -hinhAnhURL : String
        -moTaNgan : String
        -nguyenLieu : String
        -xuatXuLichSu : String
        -diemDanhGiaTB : float
        -soLuotDatTrongThang : int
        -trangThaiMon : EnumTrangThaiMon
        +layChiTietMon() MonAn
        +tangLuotDatThang(soLuong) void
        +capNhatDiemDanhGia(diemMoi) void
        +doiTrangThai(trangThaiMoi) void
    }

    class GioHang {
        -maGioHang : String
        -maPhienKhach : String
        -maBan : String
        -danhSachMonChon : List~ChiTietGioHang~
        -tongTienTamTinh : double
        +themMon(mon, soLuong, ghiChu) void
        +capNhatSoLuong(maMon, soLuongMoi) void
        +xoaMon(maMon) void
        +tinhTongTien() double
        +xoaSachGio() void
    }

    class ChiTietGioHang {
        -maChiTietGio : String
        -maMon : String
        -soLuong : int
        -yeuCauCuThe : String
        -donGiaLucChon : double
        +tinhThanhTien() double
        +capNhatGhiChu(ghiChuMoi) void
    }

    class DonHang {
        -maDonHang : String
        -maBan : String
        -maPhienKhach : String
        -thoiGianTao : DateTime
        -tongTien : double
        -trangThaiDon : EnumTrangThaiDon
        -lyDoHuy : String
        +taoTuGioHang(gio) DonHang
        +layDanhSachChiTiet() List~ChiTietDonHang~
        +tinhTongTien() double
        +chuyenTrangThai(trangThaiMoi) boolean
        +huyDon(lyDo) boolean
        +guiThongBaoBep() void
    }

    class ChiTietDonHang {
        -maChiTietDon : String
        -maDonHang : String
        -maMon : String
        -soLuong : int
        -donGia : double
        -yeuCauCuThe : String
        -trangThaiMonTrongDon : EnumTrangThaiChiTiet
        +tinhThanhTien() double
        +capNhatTrangThai(trangThaiMoi) void
        +huyMonTrongDon(lyDo) void
    }

    class ThanhToanQR {
        -maThanhToan : String
        -maDonHang : String
        -maGiaoDichSePay : String
        -soTienCanTra : double
        -soTienHoanTra : double
        -chuoiQRThanhToan : String
        -thoiGianTao : DateTime
        -thoiGianXacNhan : DateTime
        -trangThaiThanhToan : EnumTrangThaiTT
        +taoMaQRThanhToan(maDon, soTien) String
        +xacNhanThanhToanThanhCong(maGDSePay, soTienNhan) boolean
        +danhDauHoanTien(soTienHoan) void
    }

    class DanhGiaPhanHoi {
        -maDanhGia : String
        -maMon : String
        -maDonHang : String
        -maPhienKhach : String
        -soSao : int
        -noiDungPhanHoi : String
        -thoiGianGui : DateTime
        -trangThaiXuLy : EnumTrangThaiDG
        +guiDanhGia(soSao, noiDung) boolean
        +danhDauDaXuLy() void
    }

    class YeuCauHoTro {
        -maYeuCau : String
        -maBan : String
        -maPhienKhach : String
        -lyDoHoTro : String
        -thoiGianGui : DateTime
        -trangThaiXuLy : EnumTrangThaiHT
        +taoYeuCau(maBan, lyDo) YeuCauHoTro
        +capNhatTrangThai(trangThaiMoi) void
    }

    class BaoCaoThongKe {
        -maBaoCao : String
        -tuNgay : DateTime
        -denNgay : DateTime
        -tongDoanhThu : double
        -danhSachMonBanChay : List~MonAn~
        -danhSachMonBiPhanAnh : List~MonAn~
        -tongSoDonHoanThanh : int
        +tongHopDoanhThu(tuNgay, denNgay) double
        +thongKeMonPhoBien(topN) List~MonAn~
        +thongKeMonBiPhanAnh() List~MonAn~
    }

    NguoiDung <|-- QuanLy
    NguoiDung <|-- NhaBep

    BanAn "1" *-- "1" MaQR : sở hữu
    DanhMucMon "1" o-- "0..*" MonAn : phân loại
    GioHang "1" *-- "0..*" ChiTietGioHang : chứa
    DonHang "1" *-- "1..*" ChiTietDonHang : gồm

    BanAn "0..1" -- "0..*" KhachHang : gắn phiên
    KhachHang "1" -- "0..1" GioHang : tạo
    KhachHang "1" -- "0..*" DonHang : đặt
    BanAn "1" -- "0..*" DonHang : phát sinh
    DonHang "1" -- "0..1" ThanhToanQR : thanh toán

    MonAn "1" -- "0..*" ChiTietGioHang : được chọn
    MonAn "1" -- "0..*" ChiTietDonHang : xuất hiện
    MonAn "1" -- "0..*" DanhGiaPhanHoi : nhận
    DonHang "1" -- "0..*" DanhGiaPhanHoi : xác minh
    KhachHang "1" -- "0..*" DanhGiaPhanHoi : gửi

    BanAn "1" -- "0..*" YeuCauHoTro : phát sinh
    KhachHang "1" -- "0..*" YeuCauHoTro : gửi
    NhaBep "0..1" -- "0..*" DonHang : chế biến
    NhaBep "0..1" -- "0..*" YeuCauHoTro : xử lý

    QuanLy "0..1" -- "0..*" DanhGiaPhanHoi : xem/xử lý

    QuanLy ..> MonAn : quản lý
    QuanLy ..> BanAn : quản lý
    QuanLy ..> BaoCaoThongKe : xem
    BaoCaoThongKe ..> DonHang : tổng hợp
    BaoCaoThongKe ..> MonAn : thống kê
    BaoCaoThongKe ..> DanhGiaPhanHoi : lọc phản ánh
```
