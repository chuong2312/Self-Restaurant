# plan.md – Kế Hoạch Triển Khai Tiếp Theo

> Trạng thái hiện tại: Đã có bản `PD – CRS – RA` (`UC01–UC12`) và **Phần 2 – Đặc tả lớp** (`ThietKeLop_Va_TrangThai_NhaHangA.pdf`). Chưa viết code vội — ưu tiên hoàn thiện trọn bộ tài liệu thiết kế Giai đoạn 1 trước.

---

## Giai đoạn 1A – Phần việc trực tiếp của bạn (`CD → SD → TD`)

### Bước 1: Hoàn thiện `4.1 CD – Class Diagram` (`Form No.4/CD`)
- [ ] Tạo trang đầu **Tờ xác nhận tiến độ `Form No.4/CD/Ver 1.0`** (điền đủ Lớp MH, Học kỳ/Năm học, đúng danh sách 4 thành viên).
- [ ] Viết bảng rà soát **Lớp thực thể ứng viên (`Candidate Classes`) → Lớp thực thể chính thức (`Entity Classes`)** bám theo Phần 2 (loại bỏ hàm hiển thị top 5 đánh giá lên menu cho khớp quy tắc đã chốt).
- [ ] Lập **Bảng tổng hợp mối quan hệ giữa các lớp** (`Nguồn | Loại quan hệ UML | Đích | Bội số | Ý nghĩa`).
- [ ] Vẽ **1 Biểu đồ Class Diagram tổng thể** (thuần lớp Thực thể) trên **Visual Paradigm / Draw.io**, xuất ảnh sắc nét chèn Word.

### Bước 2: Hoàn thiện `4.2 SD – Sequence Diagram` (chung `Form No.4/CD`)
- [ ] Rà soát khớp 100% tên lớp & phương thức với `CD` ở Bước 1.
- [ ] Vẽ lại trọn bộ **12 Biểu đồ tuần tự chuẩn UML** cho đúng `UC01 → UC12` trong `RA` (mô hình `Actor → Giao diện → Lớp Điều khiển → Lớp Thực thể`, có nhánh rẽ `alt` lỗi/hủy/thanh toán, **không** nhét URL HTTP/JSON/polling).
- [ ] Đóng bộ `Form No.4/CD` (Tờ Form + `4.1 CD` + `4.2 SD`) mang đi thông GVHD xin chữ ký.

### Bước 3: Hoàn thiện `4.3 TD – Thiết kế CSDL` (`Form No.5/TD`)
- [ ] Chốt với nhóm **Hệ quản trị CSDL** sẽ dùng (`SQL Server`, `MySQL` hay `PostgreSQL`).
- [ ] Chuyển các lớp thực thể từ `CD` sang **Sơ đồ logic ERD** trên Visual Paradigm / Draw.io *(bỏ các lớp không tạo bảng như `DieuKhien...`, `BaoCaoThongKe`; chốt `GioHang` lưu DB hay lưu phiên)*.
- [ ] Viết đủ **4 bảng mô tả theo mẫu `1.2`**: Danh sách bảng, Chi tiết từng cột (`Tên trường | Kiểu DL | Miền giá trị/Kích thước | Ràng buộc | Ý nghĩa`), Ý nghĩa lưu trữ từng bảng, và Danh sách ràng buộc liên bảng (`RTN1, RTN2...`).
- [ ] Đóng bộ `Form No.5/TD` mang đi thông GVHD xin chữ ký.

---

## Giai đoạn 1B – Hoàn tất thủ tục Giai đoạn 1 của cả nhóm

- [ ] **Xác nhận với GVHD 2 việc:** (1) Có được miễn/hoãn `Form No.6/DD` (Thiết kế giao diện & flowchart) ở đợt này không; (2) Ghi rõ công nghệ **Python + Frontend gọi API** và hoàn thiện chữ ký `Form No.1, 2, 3`.
- [ ] **Lập `Form No.7/TS` (Tasksheet) & `Coding Conventions`:**
  - Phân chia module độc lập cho 4 người (trên giấy đảm bảo mỗi người có phần DB/GUI/Test đúng tiêu chí chấm cá nhân).
  - Thống nhất quy ước Git branch, cấu trúc thư mục, định dạng JSON phản hồi và **Hợp đồng API (API Contract)** giữa Python Backend và Frontend.

---

## Giai đoạn 2 – Cài đặt, Kiểm thử & Bảo vệ *(Chưa code vội)*

### Phân công triển khai dự kiến (4 người)
- **Bạn (TV1 – Frontend toàn hệ thống):** Giao diện Khách hàng (Mobile QR + Bộ lọc + Chatbot + SePay QR + Theo dõi đơn), Vận hành chung (Tab Bếp + Tab Nhân viên), Quản lý (Dashboard + CRUD + In QR).
- **TV2 (Backend Core & Quản trị):** Dựng khung Python (`.venv`) + DB, Đăng nhập/phân quyền, CRUD Món ăn (xóa mềm) & Bàn/QR, API Báo cáo & Đánh giá/Phản ánh.
- **TV3 (Backend Đơn hàng & Thanh toán):** API Menu/Bộ lọc, Tạo đơn hàng, Tích hợp **SePay Webhook**, API Tab Bếp (đổi trạng thái, hủy món) & Tab Nhân viên (hỗ trợ bàn).
- **TV4 (Backend AI, Hạ tầng & QA):** Tích hợp **Gemini API** (Chatbot kèm ngữ cảnh menu), dựng tunnel/deploy cho SePay, lập test case & tổng hợp báo cáo cuối.

### Lộ trình code & bảo vệ
- [ ] **Vòng 1 – Khung xương:** Dựng DB + dữ liệu mẫu + API Menu/Đặt đơn + khung 3 phân hệ Frontend gọi API thật.
- [ ] **Vòng 2 – Nghiệp vụ lõi:** Nối SePay Webhook thật (qua ngrok), hoàn thiện Tab Bếp & Tab Nhân viên (polling 3–5s), nối Chatbot Gemini, hoàn thiện Admin Dashboard & tải QR bàn.
- [ ] **Vòng 3 – Ổn định & Ngoại lệ:** Kiểm tra giữ phiên khách (`localStorage`), hủy món trừ đúng doanh thu, xóa mềm món, tối ưu giao diện điện thoại & làm nút test thanh toán dự phòng.
- [ ] **Test chéo & Đóng gói nộp:** Cả nhóm test chéo đầu–cuối bằng điện thoại thật; viết Tài liệu Hướng dẫn sử dụng; đóng 1 quyển báo cáo cuối (Thuyết minh + HDSD + Tập `Form` có đủ chữ ký) và nộp mã nguồn sau bảo vệ 1 ngày.
