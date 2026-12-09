# GEMINI.md – Quy Tắc & Kiến Trúc Dài Hạn Dự Án

## 1. Thông tin chung & Tài liệu chuẩn
- **Đề tài:** Website giới thiệu và gọi món tại bàn bằng mã QR – Nhà hàng A (Đồ án môn Công nghệ Phần mềm – HUCE, nhóm 4 người).
- **Tài liệu chuẩn bắt buộc tham chiếu:**
  - `1.1-Tai-lieu-huong-dan-lam-do-an-CNPM-_UML_hanhnh_2026_K69.pdf`: Quy trình 2 giai đoạn, biểu mẫu `Form No.1 → No.7`, quy định trình bày & chấm điểm.
  - `1.2-Maubaocaodoan_HUCE.pdf`: Khuôn mẫu trình bày báo cáo, sơ đồ UML và bảng đặc tả CSDL.
  - `DoAn_CNPM_GiaiDoan1_PD_CRS_RA (1).pdf`: Bản `PD – CRS – RA` hiện có của nhóm (`UC01–UC12`).
  - `ThietKeLop_Va_TrangThai_NhaHangA.pdf`: **Chỉ sử dụng Phần 2 (Đặc tả chi tiết các lớp, trang 5–20)** làm chuẩn tên lớp/thuộc tính/phương thức; bỏ qua các phần còn lại của file này.

## 2. Công nghệ & Kiến trúc hệ thống
- **Backend:** Python (REST API), tách rời hoàn toàn với Frontend (bật CORS, giao tiếp JSON).
- **Frontend:** Tách riêng, gọi REST API sang Python Backend; tối ưu Mobile-first cho màn hình Khách hàng và Desktop/Tablet cho màn hình Vận hành & Quản lý.
- **Thanh toán tự động:** Tích hợp **SePay Webhook** (VietQR gắn sẵn mã đơn & số tiền).
- **Chatbot AI:** Gọi **Gemini API** từ Python Backend (kèm ngữ cảnh danh sách món đang bán từ DB).
- **Đồng bộ trạng thái:** Dùng cơ chế polling định kỳ (3–5 giây) cho màn hình Bếp/Nhân viên và Khách theo dõi đơn.
- **Môi trường phát triển:** Luôn dùng tiếng Việt khi trao đổi; khi cần cài thư viện Python thì tạo môi trường ảo `.venv` riêng trong dự án để tránh xung đột.

## 3. Quy tắc nghiệp vụ cốt lõi (Đã chốt)
- **QR bàn ăn:** Mỗi bàn có 1 mã QR cố định riêng gắn ID bàn (`1, 2, 3...`, VD `?ban=1`).
- **Luồng Đặt món → Thanh toán → Bếp:** Tạo đơn ở trạng thái `CHO_THANH_TOAN` → hiển thị QR SePay → **chỉ khi SePay Webhook xác nhận thanh toán thành công** mới đổi sang `CHO_NHAN` và đẩy đơn sang Bếp.
- **Vận hành nội bộ (Bếp & Nhân viên):** Dùng chung 1 hệ thống/tài khoản vận hành, chia 2 khu vực/tab:
  - *Tab Bếp:* Nhận đơn đã thanh toán, đổi trạng thái (`CHO_NHAN → DA_NHAN → DANG_LAM → DA_XONG`), hủy món/đơn khi hết nguyên liệu.
  - *Tab Nhân viên:* Nhận thông báo gọi hỗ trợ theo số bàn, phục vụ món xong & xử lý hoàn tiền trực tiếp khi bếp hủy món.
- **Đánh giá & Phản ánh:** Khách gửi đánh giá/phản ánh về trang **Quản lý**, **KHÔNG hiển thị lên menu**.
- **Tính năng giữ lại:** Giữ **Bộ lọc món** và **Chatbot Gemini**.

## 4. Yêu cầu kỹ thuật & An toàn dữ liệu
- **Bảo mật:** Mật khẩu băm an toàn; tuyệt đối không lộ Gemini API Key hoặc SePay Webhook Secret ra Frontend.
- **Chống trùng giao dịch (Idempotency):** Kiểm tra mã giao dịch SePay duy nhất và đối chiếu đủ số tiền trước khi xác nhận đơn.
- **Bảo toàn dữ liệu lịch sử:**
  - Xóa món dùng **xóa mềm** (`NGUNG_BAN`), không `DELETE` cứng khỏi DB.
  - Lưu cố định **đơn giá tại thời điểm đặt** trong `ChiTietDonHang`; món bị hủy không cộng vào doanh thu ròng.
- **Phiên khách vãng lai:** Lưu `session_token` & `maBan` phía client (`localStorage`) để khách F5 không mất màn hình theo dõi đơn.
- **Dự phòng demo:** Dùng tunnel (`ngrok` / Cloudflare Tunnel) cho SePay Webhook khi chạy local, kèm endpoint test dự phòng (có khóa dev) phòng mạng lỗi lúc bảo vệ.

## 5. Quy tắc trình bày tài liệu & Sơ đồ UML (Theo `1.1` & `1.2`)
- **Bắt buộc hồ sơ bảo vệ:** Giữ đủ tập phiếu xác nhận tiến độ có chữ ký GVHD (`Form No.1 → No.7`, xác nhận lại với cô nếu được miễn `Form No.6/DD`).
- **Quy chuẩn Word:** Font Times New Roman cỡ 12, giãn dòng Multiple 1.2, đánh số trang bên phải dạng `Trang X/Y`.
- **Chuẩn `CD` (`4.1` – `Form No.4`):** Trình bày theo đúng thứ tự *Lớp ứng viên → Lớp thực thể chính thức → Bảng mối quan hệ → 1 hình Class Diagram chuẩn* (vẽ thuần lớp Thực thể trên Visual Paradigm / Draw.io, không trộn lẻ lớp Control).
- **Chuẩn `SD` (`4.2` – chung `Form No.4`):** Vẽ đúng cho từng Use Case trong `RA` (`UC01–UC12`), dùng chuẩn UML (`Actor → Boundary → Control → Entity` bằng lời gọi phương thức khớp 100% với `CD`), không viết đường dẫn HTTP API hay thuật ngữ JSON/polling vào sơ đồ.
- **Chuẩn `TD` (`4.3` – `Form No.5`):** Vẽ ERD từ `CD` (loại bỏ lớp không lưu DB như `DieuKhien...`, `BaoCaoThongKe`) + đủ 4 bảng mô tả chi tiết cột và ràng buộc liên bảng (`RTN`).
- **Chuẩn `Tasksheet` (`Form No.7`):** Phân công 4 người đều tay, đảm bảo mỗi thành viên có tham gia đủ các mảng theo tiêu chí chấm điểm cá nhân của cô.
