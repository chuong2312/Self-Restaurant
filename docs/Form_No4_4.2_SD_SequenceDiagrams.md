# 4.2 THIẾT KẾ HÀNH VI THỰC HIỆN TÍNH NĂNG – SEQUENCE DIAGRAM (`Form No.4/CD/Ver 1.0`)

> **Lưu ý khi đóng bộ `Form No.4/CD` nộp GVHD:**
>
> - Phần `4.2 SD` này đặt ngay sau phần `4.1 CD` ([Form_No4_4.1_CD_ClassDiagram.md](file:///c:/Downloads/DA_CNPM/docs/Form_No4_4.1_CD_ClassDiagram.md)), dùng chung **1 Tờ xác nhận tiến độ `Form No.4/CD/Ver 1.0`** ở trang đầu tiên.
> - Tất cả 12 biểu đồ tuần tự tuân thủ nghiêm ngặt mô hình chuẩn UML **BCE (`Actor → Boundary → Control → Entity`)**, lời gọi phương thức khớp **100%** với `4.1 CD`, có nhánh rẽ `alt` xử lý ngoại lệ và **không** chứa thuật ngữ triển khai (HTTP URL, JSON, polling).
> - Mã nguồn PlantUML xuất ảnh vector sắc nét cho cả 12 sơ đồ nằm tại: `docs/SequenceDiagrams_UC01_UC12.puml`.

---

## 4.2.1. Bảng quy ước các lớp Giao diện (`Boundary`) và Điều khiển (`Control`)

| STT | Lớp Điều khiển (`Control`)  | Phương thức điều phối chính _(đã đồng bộ với `4.1 CD`)_                                                                                                                                                                                                                                                                                  | Lớp Giao diện (`Boundary`) tương ứng                   |            Use Case            |
| :-: | :-------------------------- | :--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | :----------------------------------------------------- | :----------------------------: |
|  1  | `DieuKhienTruyCapQR`        | `+ xuLyQuetQR(chuoiQR: String): BanAn`<br>`+ khoiTaoPhienKhach(maBan: String): KhachHang`                                                                                                                                                                                                                                                | `GiaoDienQuetQR`                                       |             `UC01`             |
|  2  | `DieuKhienThucDon`          | `+ xacThucQuanLy(tenDN: String, matKhau: String): boolean`<br>`+ locMonAn(maDM: String, giaMin: double, giaMax: double): List<MonAn>`<br>`+ layChiTietMonAn(maMon: String): MonAn` _(đã bỏ lấy top 5 đánh giá)_<br>`+ luuThongTinMon(mon: MonAn): boolean`<br>`+ xoaHoacNgungBanMon(maMon: String): boolean` | `GiaoDienThucDon`, `GiaoDienQuanLyThucDon`             |         `UC02`, `UC07`         |
|  3  | `DieuKhienGioHangVaDonHang` | `+ themVaoGio(maPhien: String, maMon: String, sl: int, ghiChu: String): GioHang`<br>`+ xacNhanTaoDon(maPhien: String): DonHang`<br>`+ layTrangThaiDon(maDon: String): DonHang`<br>`+ layDanhSachDonBep(): List<DonHang>`<br>`+ capNhatTienDoBep(maDon: String, trangThai: EnumTrangThaiDon): boolean`<br>`+ xuLyHuyMonHoacDon(maDon: String, maCT: String, lyDo: String): boolean` | `GiaoDienGioHang`, `GiaoDienTheoDoiDon`, `GiaoDienBep` | `UC03`, `UC04`, `UC06`, `UC12` |
|  4  | `DieuKhienThanhToanQR`      | `+ khoiTaoThanhToanQR(maDon: String): ThanhToanQR`<br>`+ nhanXacNhanChuyenKhoan(maTT: String, maGDSePay: String, soTien: double): boolean`                                                                                                                                                                                               | `GiaoDienThanhToanQR`                                  |             `UC11`             |
|  5  | `DieuKhienHoTroVaPhanHoi`   | `+ guiThongBaoHoTro(maBan: String, maPhien: String, lyDo: String): YeuCauHoTro`<br>`+ xacNhanTiepNhanHoTro(maYeuCau: String): boolean`<br>`+ taiDanhSachMonTrongDon(maDon: String): List<MonAn>`<br>`+ luuDanhGiaKhachHang(maDon: String, maMon: String, sao: int, nd: String): boolean`<br>`+ xuLyPhanHoiQuanLy(maDG: String, ghiChu: String): void` | `GiaoDienHoTro`, `GiaoDienNhanVien`, `GiaoDienDanhGia`, `GiaoDienQuanLyPhanHoi` |         `UC05`, `UC10`         |
|  6  | `DieuKhienQuanTriVaBaoCao`  | `+ taoHoacCapNhatBanQR(ban: BanAn, thietKe: String): MaQR`<br>`+ taoBaoCaoDashboard(tuNgay: DateTime, denNgay: DateTime): BaoCaoThongKe`                                                                                                                                                                                                 | `GiaoDienQuanLyBanQR`, `GiaoDienBaoCao`                |         `UC08`, `UC09`         |

---

## 4.2.2. Trọn bộ 12 Biểu đồ tuần tự (`UC01 – UC12`)

### UC01 – Quét mã QR chuyển tới website chính

- **Tác nhân:** `KhachHang`
- **Các đối tượng tham gia:** `GiaoDienQuetQR` (`Boundary`), `DieuKhienTruyCapQR` (`Control`), `MaQR`, `BanAn`, `KhachHang` (`Entity`).

```mermaid
sequenceDiagram
    actor KH as Khách hàng
    participant UI as :GiaoDienQuetQR
    participant CTRL as :DieuKhienTruyCapQR
    participant QR as :MaQR
    participant BAN as :BanAn
    participant ENT_KH as :KhachHang

    KH->>UI: quetMaQRTaiBan(chuoiQR)
    activate UI
    UI->>CTRL: xuLyQuetQR(chuoiQR)
    activate CTRL
    CTRL->>QR: giaiMaLayMaBan()
    activate QR
    QR-->>CTRL: maBan, trangThaiQR
    deactivate QR

    alt trangThaiQR == HOAT_DONG
        CTRL->>BAN: kiemTraKhaDung()
        activate BAN
        BAN-->>CTRL: hopLe (boolean)
        deactivate BAN

        alt hopLe == true
            CTRL->>BAN: capNhatTrangThai(DANG_PHUC_VU)
            CTRL->>CTRL: khoiTaoPhienKhach(maBan)
            CTRL->>ENT_KH: <<create>> KhachHang(maPhien)
            CTRL->>ENT_KH: ganBanTuQR(maBan)
            activate ENT_KH
            ENT_KH-->>CTRL: void
            deactivate ENT_KH
            CTRL-->>UI: thongTinBan, phienKhachHang
            UI-->>KH: hienThiTrangChuVaThucDon(soBan)
        else Bàn đang bảo trì (BAO_TRI)
            CTRL-->>UI: baoLoi("Bàn tạm ngừng phục vụ")
            UI-->>KH: hienThiThongBaoLoi()
        end
    else Mã QR không hợp lệ / VO_HIEU_HOA
        CTRL-->>UI: baoLoi("Mã QR không hợp lệ")
        UI-->>KH: hienThiThongBaoLoi()
    end
    deactivate CTRL
    deactivate UI
```

---

### UC02 – Xem thông tin món ăn

- **Tác nhân:** `KhachHang`
- **Các đối tượng tham gia:** `GiaoDienThucDon` (`Boundary`), `DieuKhienThucDon` (`Control`), `DanhMucMon`, `MonAn` (`Entity`).
- **Quy tắc nghiệp vụ:** Chỉ hiển thị thông tin món đang bán (`trangThaiMon != NGUNG_BAN`), **không** truy vấn hay hiển thị đánh giá lên menu.

```mermaid
sequenceDiagram
    actor KH as Khách hàng
    participant UI as :GiaoDienThucDon
    participant CTRL as :DieuKhienThucDon
    participant DM as :DanhMucMon
    participant MON as :MonAn

    KH->>UI: chonBoLoc(maDM, giaMin, giaMax)
    activate UI
    UI->>CTRL: locMonAn(maDM, giaMin, giaMax)
    activate CTRL
    CTRL->>DM: layDanhSachMonThuocDanhMuc()
    activate DM
    DM-->>CTRL: danhSachMonDangBan
    deactivate DM
    CTRL-->>UI: ketQuaLocMon
    deactivate CTRL
    UI-->>KH: hienThiDanhSachMon()

    KH->>UI: chonXemChiTietMon(maMon)
    UI->>CTRL: layChiTietMonAn(maMon)
    activate CTRL
    CTRL->>MON: layChiTietMon()
    activate MON
    MON-->>CTRL: thongTinChiTietMon
    deactivate MON

    alt Món tồn tại và chưa NGUNG_BAN
        CTRL-->>UI: thongTinChiTietMon
        UI-->>KH: hienThiChiTietMon(gia, hinhAnh, nguyenLieu, xuatXu, luotDat)
    else Món không tồn tại hoặc NGUNG_BAN
        CTRL-->>UI: baoLoi("Món ăn không khả dụng")
        UI-->>KH: hienThiThongBaoLoi()
    end
    deactivate CTRL
    deactivate UI
```

---

### UC03 – Tạo giỏ hàng order và gọi món

- **Tác nhân:** `KhachHang`
- **Các đối tượng tham gia:** `GiaoDienGioHang` (`Boundary`), `DieuKhienGioHangVaDonHang` (`Control`), `MonAn`, `GioHang`, `ChiTietGioHang`, `DonHang`, `ChiTietDonHang` (`Entity`).
- **Quy tắc nghiệp vụ:** Đơn mới tạo ở trạng thái `CHO_THANH_TOAN`, **chưa** đẩy sang Nhà bếp (chờ `UC11` xác nhận thanh toán).

```mermaid
sequenceDiagram
    actor KH as Khách hàng
    participant UI as :GiaoDienGioHang
    participant CTRL as :DieuKhienGioHangVaDonHang
    participant MON as :MonAn
    participant GIO as :GioHang
    participant CTGIO as :ChiTietGioHang
    participant DON as :DonHang
    participant CTDON as :ChiTietDonHang

    loop Chọn nhiều món vào giỏ
        KH->>UI: chonThemMon(maMon, soLuong, ghiChu)
        activate UI
        UI->>CTRL: themVaoGio(maPhien, maMon, soLuong, ghiChu)
        activate CTRL
        CTRL->>MON: layChiTietMon()
        activate MON
        MON-->>CTRL: monAn (trangThaiMon, giaTien)
        deactivate MON

        alt monAn.trangThaiMon == CON_MON
            CTRL->>GIO: themMon(monAn, soLuong, ghiChu)
            activate GIO
            GIO->>CTGIO: tinhThanhTien()
            activate CTGIO
            CTGIO-->>GIO: thanhTien
            deactivate CTGIO
            GIO->>GIO: tinhTongTien()
            GIO-->>CTRL: gioHangCapNhat
            deactivate GIO
            CTRL-->>UI: gioHangCapNhat
            UI-->>KH: capNhatHienThiGioHang()
        else Món TAM_HET hoặc NGUNG_BAN
            CTRL-->>UI: baoLoi("Món hiện đã hết")
            UI-->>KH: hienThiCanhBaoHetMon()
        end
        deactivate CTRL
        deactivate UI
    end

    KH->>UI: nhanDatHang()
    activate UI
    UI->>CTRL: xacNhanTaoDon(maPhien)
    activate CTRL
    alt Giỏ hàng hợp lệ (>= 1 món đang CON_MON)
        CTRL->>DON: taoTuGioHang(gioHang)
        activate DON
        DON->>CTDON: <<create>> ChiTietDonHang(maMon, soLuong, donGia, yeuCauCuThe)
        DON->>DON: tinhTongTien()
        DON->>DON: chuyenTrangThai(CHO_THANH_TOAN)
        DON-->>CTRL: donHangMoi
        deactivate DON
        CTRL->>GIO: xoaSachGio()
        CTRL-->>UI: donHangMoi (maDonHang, tongTien)
        UI-->>KH: chuyenManHinhThanhToanQR(UC11)
    else Giỏ hàng trống hoặc có món vừa hết
        CTRL-->>UI: baoLoi("Vui lòng kiểm tra lại giỏ hàng")
        UI-->>KH: hienThiThongBaoLoi()
    end
    deactivate CTRL
    deactivate UI
```

---

### UC04 – Xem thông tin về order và trạng thái của order

- **Tác nhân:** `KhachHang`, `NhaBep`
- **Các đối tượng tham gia:** `GiaoDienTheoDoiDon` (`Boundary`), `GiaoDienBep` (`Boundary`), `DieuKhienGioHangVaDonHang` (`Control`), `KhachHang`, `NhaBep`, `DonHang`, `ChiTietDonHang` (`Entity`).

```mermaid
sequenceDiagram
    actor KH as Khách hàng
    actor BEP as Nhà bếp
    participant UI_KH as :GiaoDienTheoDoiDon
    participant UI_BEP as :GiaoDienBep
    participant CTRL as :DieuKhienGioHangVaDonHang
    participant ENT_KH as :KhachHang
    participant ENT_BEP as :NhaBep
    participant DON as :DonHang
    participant CTDON as :ChiTietDonHang

    alt Luồng Khách hàng theo dõi đơn
        KH->>UI_KH: chonXemDonHang(maDon)
        activate UI_KH
        UI_KH->>CTRL: layTrangThaiDon(maDon)
        activate CTRL
        CTRL->>ENT_KH: layDanhSachDonTrongPhien()
        activate ENT_KH
        ENT_KH-->>CTRL: danhSachDonTrongPhien
        deactivate ENT_KH
        CTRL->>DON: layDanhSachChiTiet()
        activate DON
        DON->>CTDON: tinhThanhTien()
        activate CTDON
        CTDON-->>DON: thanhTien
        deactivate CTDON
        DON-->>CTRL: danhSachChiTietVaTrangThai
        deactivate DON
        CTRL-->>UI_KH: danhSachChiTietVaTrangThai
        deactivate CTRL
        UI_KH-->>KH: hienThiMonVaTrangThaiDon()
        deactivate UI_KH
    else Luồng Nhà bếp xem đơn cần chế biến
        BEP->>UI_BEP: moTabDanhSachDonBep()
        activate UI_BEP
        UI_BEP->>CTRL: layDanhSachDonBep()
        activate CTRL
        CTRL->>ENT_BEP: xemDanhSachDonHang()
        activate ENT_BEP
        ENT_BEP->>DON: <<read>> donDaThanhToan
        activate DON
        DON-->>ENT_BEP: danhSachDon (CHO_NHAN -> DA_XONG)
        deactivate DON
        ENT_BEP-->>CTRL: danhSachDon (CHO_NHAN -> DA_XONG)
        deactivate ENT_BEP
        CTRL-->>UI_BEP: danhSachDon
        deactivate CTRL
        UI_BEP-->>BEP: hienThiBangDonHangTheoBan()
        deactivate UI_BEP
    end
```

---

### UC05 – Gửi yêu cầu gọi nhân viên hỗ trợ

- **Tác nhân:** `KhachHang` (tiếp nhận: `NhaBep` – Tab Nhân viên)
- **Các đối tượng tham gia:** `GiaoDienHoTro`, `GiaoDienNhanVien` (`Boundary`), `DieuKhienHoTroVaPhanHoi` (`Control`), `KhachHang`, `BanAn`, `YeuCauHoTro`, `NhaBep` (`Entity`).

```mermaid
sequenceDiagram
    actor KH as Khách hàng
    actor NV as Nhà bếp / Nhân viên
    participant UI_KH as :GiaoDienHoTro
    participant CTRL as :DieuKhienHoTroVaPhanHoi
    participant ENT_KH as :KhachHang
    participant BAN as :BanAn
    participant HT as :YeuCauHoTro
    participant UI_NV as :GiaoDienNhanVien
    participant ENT_BEP as :NhaBep

    KH->>UI_KH: nhanGoiNhanVienHoTro(lyDo)
    activate UI_KH
    UI_KH->>CTRL: guiThongBaoHoTro(maBan, maPhien, lyDo)
    activate CTRL
    CTRL->>BAN: kiemTraKhaDung()
    activate BAN
    BAN-->>CTRL: hopLe, soBan
    deactivate BAN

    alt Phiên gắn bàn hợp lệ (hopLe == true)
        CTRL->>ENT_KH: guiYeuCauHoTro(lyDo)
        activate ENT_KH
        ENT_KH->>HT: taoYeuCau(maBan, lyDo)
        activate HT
        HT-->>ENT_KH: yeuCauMoi (trangThai = MOI_GUI)
        deactivate HT
        ENT_KH-->>CTRL: yeuCauMoi
        deactivate ENT_KH
        CTRL-->>UI_KH: xacNhanDaGuiYeuCau()
        UI_KH-->>KH: hienThiThongBao("Nhân viên đang tới hỗ trợ")
        CTRL->>UI_NV: hienThiThongBaoHoTro(soBan, lyDo)
        activate UI_NV
        NV->>UI_NV: nhanXacNhanTiepNhan(maYeuCau)
        UI_NV->>CTRL: xacNhanTiepNhanHoTro(maYeuCau)
        CTRL->>ENT_BEP: xacNhanHoTro(maYeuCau)
        activate ENT_BEP
        ENT_BEP->>HT: capNhatTrangThai(DA_TIEP_NHAN)
        ENT_BEP-->>CTRL: thanhCong
        deactivate ENT_BEP
        CTRL-->>UI_NV: thanhCong
        UI_NV-->>NV: capNhatTrangThaiHoTro()
        deactivate UI_NV
    else Chưa quét QR bàn hợp lệ
        CTRL-->>UI_KH: baoLoi("Vui lòng quét mã QR tại bàn")
        UI_KH-->>KH: hienThiThongBaoLoi()
    end
    deactivate CTRL
    deactivate UI_KH
```

---

### UC06 – Cập nhật trạng thái của order

- **Tác nhân:** `NhaBep` (Tab Bếp)
- **Các đối tượng tham gia:** `GiaoDienBep` (`Boundary`), `DieuKhienGioHangVaDonHang` (`Control`), `NhaBep`, `DonHang`, `ChiTietDonHang` (`Entity`).

```mermaid
sequenceDiagram
    actor BEP as Nhà bếp
    participant UI as :GiaoDienBep
    participant CTRL as :DieuKhienGioHangVaDonHang
    participant ENT_BEP as :NhaBep
    participant DON as :DonHang
    participant CTDON as :ChiTietDonHang

    BEP->>UI: chonDonVaCapNhatTrangThai(maDon, trangThaiMoi)
    activate UI
    UI->>CTRL: capNhatTienDoBep(maDon, trangThaiMoi)
    activate CTRL
    CTRL->>ENT_BEP: capNhatTrangThaiDon(maDon, trangThaiMoi)
    activate ENT_BEP
    ENT_BEP->>DON: chuyenTrangThai(trangThaiMoi)
    activate DON

    alt Chuyển trạng thái hợp lệ (CHO_NHAN -> DA_NHAN -> DANG_LAM -> DA_XONG)
        opt trangThaiMoi == DANG_LAM hoặc DA_XONG
            DON->>CTDON: capNhatTrangThai(trangThaiChiTietMoi)
        end
        DON-->>ENT_BEP: true
        ENT_BEP-->>CTRL: true
        CTRL-->>UI: capNhatThanhCong
        UI-->>BEP: hienThiTrangThaiDonMoi()
    else Đơn chưa thanh toán hoặc đã DA_HUY / DA_XONG
        DON-->>ENT_BEP: false
        ENT_BEP-->>CTRL: false
        CTRL-->>UI: baoLoi("Không thể chuyển trạng thái đơn")
        UI-->>BEP: hienThiThongBaoLoi()
    end
    deactivate DON
    deactivate ENT_BEP
    deactivate CTRL
    deactivate UI
```

---

### UC07 – Quản lý thực đơn, món ăn

- **Tác nhân:** `QuanLy`
- **Các đối tượng tham gia:** `GiaoDienQuanLyThucDon` (`Boundary`), `DieuKhienThucDon` (`Control`), `QuanLy`, `DanhMucMon`, `MonAn` (`Entity`).
- **Quy tắc nghiệp vụ:** Xóa món dùng cơ chế **xóa mềm** (`doiTrangThai(NGUNG_BAN)`), không xóa cứng khỏi dữ liệu lịch sử.

```mermaid
sequenceDiagram
    actor QL as Quản lý
    participant UI as :GiaoDienQuanLyThucDon
    participant CTRL as :DieuKhienThucDon
    participant ENT_QL as :QuanLy
    participant DM as :DanhMucMon
    participant MON as :MonAn

    QL->>UI: dangNhapVaMoQuanLyThucDon(tenDN, matKhau)
    activate UI
    UI->>CTRL: xacThucQuanLy(tenDN, matKhau)
    activate CTRL
    CTRL->>ENT_QL: dangNhap(tenDN, matKhau)
    activate ENT_QL
    ENT_QL-->>CTRL: xacThucThanhCong (boolean)
    deactivate ENT_QL
    CTRL-->>UI: xacThucThanhCong
    deactivate CTRL

    alt xacThucThanhCong == true
        alt Thêm mới hoặc Chỉnh sửa món ăn
            QL->>UI: nhapThongTinMonVaLuu(monAn)
            UI->>CTRL: luuThongTinMon(monAn)
            activate CTRL
            CTRL->>ENT_QL: capNhatThucDon(monAn)
            activate ENT_QL
            ENT_QL-->>CTRL: xacNhanQuyenHopLe
            deactivate ENT_QL
            CTRL->>DM: <<read>> kiemTraTonTai(maDanhMuc)
            activate DM
            DM-->>CTRL: danhMucHopLe
            deactivate DM
            alt Dữ liệu món hợp lệ (tên khác rỗng, giá >= 0)
                CTRL->>MON: <<create / update>> MonAn
                activate MON
                MON-->>CTRL: true
                deactivate MON
                CTRL-->>UI: luuThanhCong
                UI-->>QL: hienThiThucDonCapNhat()
            else Thiếu trường bắt buộc hoặc giá < 0
                CTRL-->>UI: baoLoi("Dữ liệu món ăn không hợp lệ")
                UI-->>QL: hienThiThongBaoLoi()
            end
            deactivate CTRL
        else Ngừng bán / Xóa mềm món ăn
            QL->>UI: chonNgungBanMon(maMon)
            UI->>CTRL: xoaHoacNgungBanMon(maMon)
            activate CTRL
            CTRL->>MON: doiTrangThai(NGUNG_BAN)
            activate MON
            MON-->>CTRL: void
            deactivate MON
            CTRL-->>UI: anMonKhoiMenuThanhCong
            deactivate CTRL
            UI-->>QL: capNhatDanhSachMon()
        end
    else Sai tài khoản hoặc mật khẩu
        UI-->>QL: baoLoi("Đăng nhập thất bại")
    end
    deactivate UI
```

---

### UC08 – Quản lý bàn và mã QR tương ứng

- **Tác nhân:** `QuanLy`
- **Các đối tượng tham gia:** `GiaoDienQuanLyBanQR` (`Boundary`), `DieuKhienQuanTriVaBaoCao` (`Control`), `QuanLy`, `BanAn`, `MaQR` (`Entity`).

```mermaid
sequenceDiagram
    actor QL as Quản lý
    participant UI as :GiaoDienQuanLyBanQR
    participant CTRL as :DieuKhienQuanTriVaBaoCao
    participant ENT_QL as :QuanLy
    participant BAN as :BanAn
    participant QR as :MaQR

    QL->>UI: chonThemBanHoacCapNhatQR(banAn, thietKe)
    activate UI
    UI->>CTRL: taoHoacCapNhatBanQR(banAn, thietKe)
    activate CTRL
    CTRL->>ENT_QL: quanLyBanVaQR(banAn)
    activate ENT_QL
    ENT_QL-->>CTRL: xacNhanQuyenHopLe
    deactivate ENT_QL

    alt Thêm bàn mới
        CTRL->>BAN: <<create>> BanAn(soBan, sucChua, viTri)
        activate BAN
        BAN->>BAN: capNhatTrangThai(TRONG)
        BAN-->>CTRL: banAnMoi (maBan)
        deactivate BAN
        CTRL->>QR: sinhAnhQR(urlDich, thietKe)
        activate QR
        QR-->>CTRL: duLieuAnhQR (trangThai = HOAT_DONG)
        deactivate QR
        CTRL-->>UI: maQRMoi
        UI-->>QL: hienThiVaChoTaiAnhQR()
    else Cập nhật thiết kế mã QR cho bàn hiện có
        CTRL->>BAN: layThongTinQR()
        activate BAN
        BAN-->>CTRL: maQRHienTai
        deactivate BAN
        CTRL->>QR: capNhatThietKe(thietKe)
        CTRL->>QR: sinhAnhQR(urlDich, thietKe)
        activate QR
        QR-->>CTRL: duLieuAnhQRMoi
        deactivate QR
        CTRL-->>UI: maQRDaCapNhat
        UI-->>QL: hienThiAnhQRMoi()
    end
    deactivate CTRL
    deactivate UI
```

---

### UC09 – Xem báo cáo và thống kê

- **Tác nhân:** `QuanLy`
- **Các đối tượng tham gia:** `GiaoDienBaoCao` (`Boundary`), `DieuKhienQuanTriVaBaoCao` (`Control`), `QuanLy`, `BaoCaoThongKe`, `DonHang`, `MonAn`, `DanhGiaPhanHoi` (`Entity`).

```mermaid
sequenceDiagram
    actor QL as Quản lý
    participant UI as :GiaoDienBaoCao
    participant CTRL as :DieuKhienQuanTriVaBaoCao
    participant ENT_QL as :QuanLy
    participant BC as :BaoCaoThongKe
    participant DON as :DonHang
    participant MON as :MonAn
    participant DG as :DanhGiaPhanHoi

    QL->>UI: chonKhoangThoiGianThongKe(tuNgay, denNgay)
    activate UI
    UI->>CTRL: taoBaoCaoDashboard(tuNgay, denNgay)
    activate CTRL
    CTRL->>ENT_QL: xemBaoCao(tuNgay, denNgay)
    activate ENT_QL
    ENT_QL-->>CTRL: xacNhanQuyenHopLe
    deactivate ENT_QL

    alt Khoảng thời gian hợp lệ (tuNgay <= denNgay)
        CTRL->>BC: tongHopDoanhThu(tuNgay, denNgay)
        activate BC
        BC->>DON: <<read>> donHangHopLe
        activate DON
        DON-->>BC: doanhThuDonHopLe (đã trừ món DA_HUY)
        deactivate DON
        BC-->>CTRL: tongDoanhThu

        CTRL->>BC: thongKeMonPhoBien(topN)
        BC->>MON: <<read>> soLuotDatTrongThang
        activate MON
        MON-->>BC: danhSachMonBanChay
        deactivate MON
        BC-->>CTRL: danhSachMonBanChay

        CTRL->>BC: thongKeMonBiPhanAnh()
        BC->>DG: <<read>> danhSachPhanHoi
        activate DG
        DG-->>BC: danhSachPhanHoi
        deactivate DG
        BC-->>CTRL: baoCaoTongHop
        deactivate BC

        CTRL-->>UI: baoCaoTongHop
        UI-->>QL: hienThiDashboardBaoCao()
    else Khoảng thời gian không hợp lệ
        CTRL-->>UI: baoLoi("Ngày bắt đầu phải nhỏ hơn hoặc bằng ngày kết thúc")
        UI-->>QL: hienThiThongBaoLoi()
    end
    deactivate CTRL
    deactivate UI
```

---

### UC10 – Đánh giá, gửi phản hồi về món ăn

- **Tác nhân:** `KhachHang` (tiếp nhận & xử lý nội bộ: `QuanLy`)
- **Các đối tượng tham gia:** `GiaoDienDanhGia`, `GiaoDienQuanLyPhanHoi` (`Boundary`), `DieuKhienHoTroVaPhanHoi` (`Control`), `DonHang`, `DanhGiaPhanHoi`, `MonAn`, `QuanLy` (`Entity`).
- **Quy tắc nghiệp vụ:** Đánh giá/phản ánh **chỉ gửi về trang Quản lý**, **KHÔNG** hiển thị lên menu khách hàng.

```mermaid
sequenceDiagram
    actor KH as Khách hàng
    actor QL as Quản lý
    participant UI_KH as :GiaoDienDanhGia
    participant UI_QL as :GiaoDienQuanLyPhanHoi
    participant CTRL as :DieuKhienHoTroVaPhanHoi
    participant DON as :DonHang
    participant DG as :DanhGiaPhanHoi
    participant MON as :MonAn
    participant ENT_QL as :QuanLy

    KH->>UI_KH: moMucPhanHoi(maDon)
    activate UI_KH
    UI_KH->>CTRL: taiDanhSachMonTrongDon(maDon)
    activate CTRL
    CTRL->>DON: layDanhSachChiTiet()
    activate DON
    DON-->>CTRL: danhSachMonDaDat
    deactivate DON
    CTRL-->>UI_KH: danhSachMonDaDat
    deactivate CTRL
    UI_KH-->>KH: hienThiDanhSachMonDeChon()

    KH->>UI_KH: guiDanhGiaPhanHoi(maDon, maMon, soSao, noiDung)
    UI_KH->>CTRL: luuDanhGiaKhachHang(maDon, maMon, soSao, noiDung)
    activate CTRL
    CTRL->>DG: guiDanhGia(soSao, noiDung)
    activate DG
    DG-->>CTRL: hopLe (boolean)
    deactivate DG

    alt Hợp lệ (1 <= soSao <= 5, món thuộc đơn đã đặt và chưa đánh giá trùng)
        CTRL->>MON: capNhatDiemDanhGia(soSao)
        CTRL-->>UI_KH: guiThanhCong
        UI_KH-->>KH: hienThiCamOn("Phản hồi đã gửi về Quản lý")
    else Số sao ngoài [1..5], món không thuộc đơn hoặc đã đánh giá rồi
        CTRL-->>UI_KH: baoLoi("Thông tin đánh giá không hợp lệ")
        UI_KH-->>KH: hienThiThongBaoLoi()
    end
    deactivate CTRL
    deactivate UI_KH

    opt Quản lý xem và xử lý phản hồi nội bộ (khi đã lưu thành công)
        QL->>UI_QL: moTrangQuanLyPhanHoiVaXuLy(maDG, ghiChu)
        activate UI_QL
        UI_QL->>CTRL: xuLyPhanHoiQuanLy(maDG, ghiChu)
        activate CTRL
        CTRL->>ENT_QL: xemVaXuLyPhanHoi(maDG, ghiChu)
        activate ENT_QL
        ENT_QL->>DG: danhDauDaXuLy()
        activate DG
        DG-->>ENT_QL: hoanTat
        deactivate DG
        ENT_QL-->>CTRL: hoanTat
        deactivate ENT_QL
        CTRL-->>UI_QL: capNhatTrangThaiPhanHoi()
        deactivate CTRL
        UI_QL-->>QL: hienThiDaXuLy()
        deactivate UI_QL
    end
```

---

### UC11 – Thanh toán bằng QR

- **Tác nhân:** `KhachHang`, `CongThanhToanSePay` _(Hệ thống ngoài)_
- **Các đối tượng tham gia:** `GiaoDienThanhToanQR` (`Boundary`), `DieuKhienThanhToanQR` (`Control`), `DonHang`, `ThanhToanQR`, `MonAn` (`Entity`).
- **Quy tắc nghiệp vụ:** Chỉ khi xác nhận giao dịch thành công (đúng mã đơn, đủ tiền, không trùng `maGiaoDichSePay`) mới chuyển `DonHang` sang `CHO_NHAN` và đẩy sang Nhà bếp.

```mermaid
sequenceDiagram
    actor KH as Khách hàng
    actor SEPAY as Cổng thanh toán SePay
    participant UI as :GiaoDienThanhToanQR
    participant CTRL as :DieuKhienThanhToanQR
    participant DON as :DonHang
    participant TT as :ThanhToanQR
    participant MON as :MonAn

    KH->>UI: yeuCauThanhToanQR(maDon)
    activate UI
    UI->>CTRL: khoiTaoThanhToanQR(maDon)
    activate CTRL
    CTRL->>DON: tinhTongTien()
    activate DON
    DON-->>CTRL: tongTien
    deactivate DON
    CTRL->>TT: taoMaQRThanhToan(maDon, tongTien)
    activate TT
    TT-->>CTRL: chuoiQRThanhToan (trangThai = CHO_CHUYEN_KHOAN)
    deactivate TT
    CTRL-->>UI: thongTinThanhToanQR
    deactivate CTRL
    UI-->>KH: hienThiMaVietQR(soTien, maDon)
    deactivate UI

    KH->>SEPAY: quetQRVaChuyenKhoan()
    SEPAY->>CTRL: nhanXacNhanChuyenKhoan(maTT, maGDSePay, soTienNhan)
    activate CTRL
    CTRL->>TT: xacNhanThanhToanThanhCong(maGDSePay, soTienNhan)
    activate TT
    TT-->>CTRL: hopLe (boolean)
    deactivate TT

    alt Giao dịch hợp lệ (chưa trùng maGDSePay & soTienNhan >= soTienCanTra)
        CTRL->>DON: chuyenTrangThai(CHO_NHAN)
        activate DON
        DON->>DON: guiThongBaoBep()
        deactivate DON
        loop Với từng món trong DonHang
            CTRL->>MON: tangLuotDatThang(soLuong)
        end
        CTRL->>UI: thongBaoThanhToanThanhCong()
        activate UI
        UI-->>KH: chuyenManHinhTheoDoiDon(UC04)
        deactivate UI
    else Trùng giao dịch / Thiếu tiền / Hết hạn
        CTRL->>UI: thongBaoCanhBaoThanhToan()
        activate UI
        UI-->>KH: hienThiLoiVaHuongDanLienHeNhanVien()
        deactivate UI
    end
    deactivate CTRL
```

---

### UC12 – Hủy món hoặc hủy đơn hàng

- **Tác nhân:** `NhaBep` (Tab Bếp)
- **Các đối tượng tham gia:** `GiaoDienBep` (`Boundary`), `DieuKhienGioHangVaDonHang` (`Control`), `NhaBep`, `DonHang`, `ChiTietDonHang`, `MonAn`, `ThanhToanQR` (`Entity`).

```mermaid
sequenceDiagram
    actor BEP as Nhà bếp
    participant UI as :GiaoDienBep
    participant CTRL as :DieuKhienGioHangVaDonHang
    participant ENT_BEP as :NhaBep
    participant DON as :DonHang
    participant CTDON as :ChiTietDonHang
    participant MON as :MonAn
    participant TT as :ThanhToanQR

    BEP->>UI: chonHuyMonHoacDon(maDon, maChiTiet, lyDo)
    activate UI
    UI->>CTRL: xuLyHuyMonHoacDon(maDon, maChiTiet, lyDo)
    activate CTRL
    CTRL->>ENT_BEP: huyMonHoacDon(maDon, maChiTiet, lyDo)
    activate ENT_BEP
    ENT_BEP-->>CTRL: xacNhanQuyenHopLe
    deactivate ENT_BEP

    alt Món/đơn chưa hoàn thành (chưa DA_XONG)
        alt Hủy lẻ một món trong đơn (còn món hợp lệ khác)
            CTRL->>CTDON: huyMonTrongDon(lyDo)
            CTRL->>MON: doiTrangThai(TAM_HET)
            CTRL->>DON: tinhTongTien()
            activate DON
            DON-->>CTRL: tongTienMoi
            deactivate DON
            CTRL->>TT: danhDauHoanTien(soTienMonHuy)
        else Hủy toàn bộ đơn (hoặc mọi món trong đơn đều đã hủy)
            CTRL->>DON: huyDon(lyDo)
            activate DON
            loop Với từng món chưa hủy trong đơn
                DON->>CTDON: huyMonTrongDon(lyDo)
            end
            DON->>DON: tinhTongTien()
            DON-->>CTRL: true (trangThai = DA_HUY)
            deactivate DON
            CTRL->>TT: danhDauHoanTien(tongTienDon)
        end
        CTRL-->>UI: huyThanhCongVaBaoNhanVienHoanTien
        UI-->>BEP: capNhatTrangThaiDonVaThongBaoKhach()
    else Món/đơn đã DA_XONG
        CTRL-->>UI: baoLoi("Không thể hủy món đã hoàn thành")
        UI-->>BEP: hienThiThongBaoLoi()
    end
    deactivate CTRL
    deactivate UI
```
