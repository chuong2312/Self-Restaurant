-- ============================================================
-- SCRIPT KHỞI TẠO CSDL: HỆ THỐNG GỌI MÓN QR – NHÀ HÀNG A
-- Hệ quản trị: Microsoft SQL Server 2016+ (Chuẩn 3NF, 11 bảng)
-- Khớp 100% với hồ sơ Form No.5/TD/Ver 1.0
-- ============================================================

CREATE TABLE NGUOI_DUNG (
    ma_nguoi_dung        VARCHAR(20)   NOT NULL PRIMARY KEY,
    ho_ten               NVARCHAR(100) NOT NULL,
    ten_dang_nhap        VARCHAR(50)   NOT NULL UNIQUE,
    mat_khau_ma_hoa      VARCHAR(255)  NOT NULL,
    vai_tro              VARCHAR(20)   NOT NULL CHECK (vai_tro IN ('QUAN_LY', 'NHA_BEP')),
    quyen_quan_tri       NVARCHAR(50)  NULL,
    khu_vuc_bep          NVARCHAR(100) NULL,
    trang_thai_hoat_dong BIT           NOT NULL DEFAULT 1
);

CREATE TABLE BAN_AN (
    ma_ban         VARCHAR(20)   NOT NULL PRIMARY KEY,
    so_ban         INT           NOT NULL UNIQUE CHECK (so_ban > 0),
    suc_chua       INT           NOT NULL CHECK (suc_chua > 0),
    vi_tri         NVARCHAR(100) NOT NULL,
    trang_thai_ban VARCHAR(20)   NOT NULL DEFAULT 'TRONG'
                   CHECK (trang_thai_ban IN ('TRONG', 'DANG_PHUC_VU', 'BAO_TRI'))
);

CREATE TABLE MA_QR (
    ma_qr          VARCHAR(20)   NOT NULL PRIMARY KEY,
    ma_ban         VARCHAR(20)   NOT NULL UNIQUE,
    duong_dan_dich NVARCHAR(255) NOT NULL,
    du_lieu_anh_qr NVARCHAR(MAX) NOT NULL,
    thiet_ke_mau   NVARCHAR(255) NULL,
    ngay_cap_nhat  DATETIME2     NOT NULL DEFAULT GETDATE(),
    trang_thai_qr  VARCHAR(20)   NOT NULL DEFAULT 'HOAT_DONG'
                   CHECK (trang_thai_qr IN ('HOAT_DONG', 'VO_HIEU_HOA')),
    CONSTRAINT FK_MAQR_BANAN FOREIGN KEY (ma_ban) REFERENCES BAN_AN(ma_ban)
);

CREATE TABLE KHACH_HANG (
    ma_phien_khach     VARCHAR(64) NOT NULL PRIMARY KEY,
    ma_ban_hien_tai    VARCHAR(20) NULL,
    thoi_gian_truy_cap DATETIME2   NOT NULL DEFAULT GETDATE(),
    loai_truy_cap      VARCHAR(30) NOT NULL
                       CHECK (loai_truy_cap IN ('TRUC_TIEP_TAI_BAN', 'TRUC_TUYEN_TU_XA')),
    CONSTRAINT FK_KHACHHANG_BANAN FOREIGN KEY (ma_ban_hien_tai) REFERENCES BAN_AN(ma_ban),
    CONSTRAINT CK_KHACHHANG_BAN   CHECK (loai_truy_cap = 'TRUC_TUYEN_TU_XA' OR ma_ban_hien_tai IS NOT NULL)
);

CREATE TABLE DANH_MUC_MON (
    ma_danh_muc     VARCHAR(20)   NOT NULL PRIMARY KEY,
    ten_danh_muc    NVARCHAR(100) NOT NULL UNIQUE,
    mo_ta           NVARCHAR(255) NULL,
    thu_tu_hien_thi INT           NOT NULL DEFAULT 0 CHECK (thu_tu_hien_thi >= 0)
);

CREATE TABLE MON_AN (
    ma_mon                  VARCHAR(20)    NOT NULL PRIMARY KEY,
    ma_danh_muc             VARCHAR(20)    NOT NULL,
    ten_mon                 NVARCHAR(150)  NOT NULL,
    gia_tien                DECIMAL(12, 0) NOT NULL CHECK (gia_tien >= 0),
    hinh_anh_url            NVARCHAR(500)  NULL,
    mo_ta_ngan              NVARCHAR(500)  NULL,
    nguyen_lieu             NVARCHAR(500)  NULL,
    xuat_xu_lich_su         NVARCHAR(1000) NULL,
    diem_danh_gia_tb        FLOAT          NOT NULL DEFAULT 0 CHECK (diem_danh_gia_tb BETWEEN 0 AND 5),
    so_luot_dat_trong_thang INT            NOT NULL DEFAULT 0 CHECK (so_luot_dat_trong_thang >= 0),
    trang_thai_mon          VARCHAR(20)    NOT NULL DEFAULT 'CON_MON'
                            CHECK (trang_thai_mon IN ('CON_MON', 'TAM_HET', 'NGUNG_BAN')),
    CONSTRAINT FK_MONAN_DANHMUC FOREIGN KEY (ma_danh_muc) REFERENCES DANH_MUC_MON(ma_danh_muc)
);

CREATE TABLE DON_HANG (
    ma_don_hang    VARCHAR(30)    NOT NULL PRIMARY KEY,
    ma_ban         VARCHAR(20)    NOT NULL,
    ma_phien_khach VARCHAR(64)    NOT NULL,
    ma_nguoi_xu_ly VARCHAR(20)    NULL,
    thoi_gian_tao  DATETIME2      NOT NULL DEFAULT GETDATE(),
    tong_tien      DECIMAL(12, 0) NOT NULL CHECK (tong_tien >= 0),
    trang_thai_don VARCHAR(25)    NOT NULL DEFAULT 'CHO_THANH_TOAN'
                   CHECK (trang_thai_don IN (
                       'MOI_TAO', 'CHO_THANH_TOAN', 'CHO_NHAN',
                       'DA_NHAN', 'DANG_LAM', 'DA_XONG', 'DA_HUY'
                   )),
    ly_do_huy      NVARCHAR(255)  NULL,
    CONSTRAINT FK_DONHANG_BANAN     FOREIGN KEY (ma_ban)         REFERENCES BAN_AN(ma_ban),
    CONSTRAINT FK_DONHANG_KHACHHANG FOREIGN KEY (ma_phien_khach) REFERENCES KHACH_HANG(ma_phien_khach),
    CONSTRAINT FK_DONHANG_NGUOIDUNG FOREIGN KEY (ma_nguoi_xu_ly) REFERENCES NGUOI_DUNG(ma_nguoi_dung)
);

CREATE TABLE CHI_TIET_DON_HANG (
    ma_chi_tiet_don          VARCHAR(30)    NOT NULL PRIMARY KEY,
    ma_don_hang              VARCHAR(30)    NOT NULL,
    ma_mon                   VARCHAR(20)    NOT NULL,
    so_luong                 INT            NOT NULL CHECK (so_luong > 0),
    don_gia                  DECIMAL(12, 0) NOT NULL CHECK (don_gia >= 0),
    yeu_cau_cu_the           NVARCHAR(255)  NULL,
    trang_thai_mon_trong_don VARCHAR(20)    NOT NULL DEFAULT 'CHO_XU_LY'
                             CHECK (trang_thai_mon_trong_don IN (
                                 'CHO_XU_LY', 'DANG_CHUAN_BI', 'HOAN_THANH', 'DA_HUY'
                             )),
    CONSTRAINT FK_CTDON_DONHANG FOREIGN KEY (ma_don_hang) REFERENCES DON_HANG(ma_don_hang),
    CONSTRAINT FK_CTDON_MONAN   FOREIGN KEY (ma_mon)      REFERENCES MON_AN(ma_mon)
);

CREATE TABLE THANH_TOAN_QR (
    ma_thanh_toan         VARCHAR(30)    NOT NULL PRIMARY KEY,
    ma_don_hang           VARCHAR(30)    NOT NULL UNIQUE,
    ma_giao_dich_sepay    VARCHAR(100)   NULL,
    so_tien_can_tra       DECIMAL(12, 0) NOT NULL CHECK (so_tien_can_tra > 0),
    so_tien_hoan_tra      DECIMAL(12, 0) NOT NULL DEFAULT 0 CHECK (so_tien_hoan_tra >= 0),
    chuoi_qr_thanh_toan   NVARCHAR(MAX)  NOT NULL,
    thoi_gian_tao         DATETIME2      NOT NULL DEFAULT GETDATE(),
    thoi_gian_xac_nhan    DATETIME2      NULL,
    trang_thai_thanh_toan VARCHAR(25)    NOT NULL DEFAULT 'CHO_CHUYEN_KHOAN'
                          CHECK (trang_thai_thanh_toan IN (
                              'KHOI_TAO', 'CHO_CHUYEN_KHOAN', 'THANH_CONG',
                              'THAT_BAI', 'HET_HAN', 'HOAN_TIEN_MOT_PHAN', 'DA_HOAN_TIEN'
                          )),
    CONSTRAINT FK_THANHTOAN_DONHANG  FOREIGN KEY (ma_don_hang) REFERENCES DON_HANG(ma_don_hang),
    CONSTRAINT CK_THANHTOAN_HOANTIEN CHECK (so_tien_hoan_tra <= so_tien_can_tra),
    CONSTRAINT CK_THANHTOAN_THOIGIAN CHECK (thoi_gian_xac_nhan IS NULL OR thoi_gian_xac_nhan >= thoi_gian_tao)
);

GO

-- Chống trùng mã giao dịch SePay (Idempotency) nhưng vẫn cho phép NULL khi chưa chuyển khoản
CREATE UNIQUE INDEX UX_THANHTOAN_SEPAY_TX
ON THANH_TOAN_QR(ma_giao_dich_sepay)
WHERE ma_giao_dich_sepay IS NOT NULL;
GO

CREATE TABLE DANH_GIA_PHAN_HOI (
    ma_danh_gia       VARCHAR(30)    NOT NULL PRIMARY KEY,
    ma_mon            VARCHAR(20)    NOT NULL,
    ma_don_hang       VARCHAR(30)    NOT NULL,
    ma_phien_khach    VARCHAR(64)    NOT NULL,
    ma_quan_ly_xu_ly  VARCHAR(20)    NULL,
    so_sao            INT            NOT NULL CHECK (so_sao BETWEEN 1 AND 5),
    noi_dung_phan_hoi NVARCHAR(1000) NULL,
    thoi_gian_gui     DATETIME2      NOT NULL DEFAULT GETDATE(),
    trang_thai_xu_ly  VARCHAR(20)    NOT NULL DEFAULT 'MOI_GUI'
                      CHECK (trang_thai_xu_ly IN ('MOI_GUI', 'DA_XEM', 'DA_XU_LY')),
    CONSTRAINT FK_DANHGIA_MONAN     FOREIGN KEY (ma_mon)           REFERENCES MON_AN(ma_mon),
    CONSTRAINT FK_DANHGIA_DONHANG   FOREIGN KEY (ma_don_hang)      REFERENCES DON_HANG(ma_don_hang),
    CONSTRAINT FK_DANHGIA_KHACHHANG FOREIGN KEY (ma_phien_khach)   REFERENCES KHACH_HANG(ma_phien_khach),
    CONSTRAINT FK_DANHGIA_QUANLY    FOREIGN KEY (ma_quan_ly_xu_ly) REFERENCES NGUOI_DUNG(ma_nguoi_dung),
    CONSTRAINT UQ_DANHGIA_DON_MON   UNIQUE (ma_don_hang, ma_mon)
);

CREATE TABLE YEU_CAU_HO_TRO (
    ma_yeu_cau         VARCHAR(30)   NOT NULL PRIMARY KEY,
    ma_ban             VARCHAR(20)   NOT NULL,
    ma_phien_khach     VARCHAR(64)   NOT NULL,
    ma_nguoi_tiep_nhan VARCHAR(20)   NULL,
    ly_do_ho_tro       NVARCHAR(255) NULL,
    thoi_gian_gui      DATETIME2     NOT NULL DEFAULT GETDATE(),
    trang_thai_xu_ly   VARCHAR(20)   NOT NULL DEFAULT 'MOI_GUI'
                       CHECK (trang_thai_xu_ly IN ('MOI_GUI', 'DA_TIEP_NHAN', 'DANG_HO_TRO', 'DA_XU_LY')),
    CONSTRAINT FK_HOTRO_BANAN     FOREIGN KEY (ma_ban)             REFERENCES BAN_AN(ma_ban),
    CONSTRAINT FK_HOTRO_KHACHHANG FOREIGN KEY (ma_phien_khach)     REFERENCES KHACH_HANG(ma_phien_khach),
    CONSTRAINT FK_HOTRO_NGUOIDUNG FOREIGN KEY (ma_nguoi_tiep_nhan) REFERENCES NGUOI_DUNG(ma_nguoi_dung)
);

-- Dữ liệu khởi tạo 4 danh mục thực đơn chuẩn của Nhà hàng A
INSERT INTO DANH_MUC_MON (ma_danh_muc, ten_danh_muc, mo_ta, thu_tu_hien_thi) VALUES
('DM_AU', N'Đồ ăn Âu',        N'Các món chính phong cách châu Âu', 1),
('DM_A',  N'Đồ ăn Á',         N'Các món ăn truyền thống châu Á',   2),
('DM_TM', N'Món tráng miệng', N'Bánh ngọt và tráng miệng',         3),
('DM_NU', N'Nước uống',       N'Đồ uống pha chế và giải khát',     4);
