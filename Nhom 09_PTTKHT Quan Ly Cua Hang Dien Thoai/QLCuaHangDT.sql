-- ============================================================
-- H? TH?NG QU?N LÝ C?A HÀNG ?I?N THO?I
-- Sinh t? Class Diagram - D? li?u ?i?n tho?i m?i nh?t 2024-2025
-- ============================================================
create database QLCuaHangDT

Use QLCuaHangDT
-- ============================================================
-- PH?N 1: XÓA B?NG C?
-- ============================================================
DROP TABLE IF EXISTS ChiTietHoaDon;
DROP TABLE IF EXISTS PhieuXuatKho;
DROP TABLE IF EXISTS PhieuNhapKho;
DROP TABLE IF EXISTS KeToan;
DROP TABLE IF EXISTS PhieuBaoHanh;
DROP TABLE IF EXISTS BaoHanh;
DROP TABLE IF EXISTS BangBaoCaoDoanhThu;
DROP TABLE IF EXISTS HoaDon;
DROP TABLE IF EXISTS KhuyenMai;
DROP TABLE IF EXISTS Voucher;
DROP TABLE IF EXISTS DSSanPham;
DROP TABLE IF EXISTS NhanVienKho;
DROP TABLE IF EXISTS Kho;
DROP TABLE IF EXISTS NhanVienThuNgan;
DROP TABLE IF EXISTS NhanVienSale;
DROP TABLE IF EXISTS NhanVienKyThuat;
DROP TABLE IF EXISTS NhanVienTiepTan;
DROP TABLE IF EXISTS GiamDoc;
DROP TABLE IF EXISTS NhanVien;
DROP TABLE IF EXISTS KhachHang;

-- ============================================================
-- PH?N 2: T?O C?U TRÚC B?NG (CREATE TABLE)
-- ============================================================

CREATE TABLE KhachHang (
    MaKH        VARCHAR(10) PRIMARY KEY,
    TenKH       VARCHAR(100) NOT NULL,
    SDT         VARCHAR(15),
    DiemTichLuy INT DEFAULT 0
);

CREATE TABLE NhanVien (
    MaNV        VARCHAR(10) PRIMARY KEY,
    TenNV       VARCHAR(100) NOT NULL,
    SDT         VARCHAR(15),
    CCCD        VARCHAR(12),
    DiaChi      VARCHAR(200),
    NgayVaoLam  DATE,
    Luong       INT,
    TrangThai   VARCHAR(20) DEFAULT 'DangLam'
);

CREATE TABLE GiamDoc (
    MaNV VARCHAR(10) PRIMARY KEY,
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV)
);

CREATE TABLE NhanVienTiepTan (
    MaNV VARCHAR(10) PRIMARY KEY,
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV)
);

CREATE TABLE NhanVienSale (
    MaNV VARCHAR(10) PRIMARY KEY,
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV)
);

CREATE TABLE NhanVienThuNgan (
    MaNV VARCHAR(10) PRIMARY KEY,
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV)
);

CREATE TABLE NhanVienKyThuat (
    MaNV VARCHAR(10) PRIMARY KEY,
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV)
);

CREATE TABLE Voucher (
    MaVoucher   VARCHAR(10) PRIMARY KEY,
    NgayHetHan  DATE
);

CREATE TABLE KhuyenMai (
    MaKhuyenMai     VARCHAR(10) PRIMARY KEY,
    TenKhuyenMai    VARCHAR(100),
    LoaiKhuyenMai   VARCHAR(50),
    MucGiamGia      INT,
    DieuKienApDung  VARCHAR(200),
    NgayBD          DATE,
    NgayKT          DATE,
    TrangThai       VARCHAR(20),
    MaVoucher       VARCHAR(10),
    MaKH            VARCHAR(10),
    MaNV_GiamDoc    VARCHAR(10),
    FOREIGN KEY (MaVoucher)    REFERENCES Voucher(MaVoucher),
    FOREIGN KEY (MaKH)         REFERENCES KhachHang(MaKH),
    FOREIGN KEY (MaNV_GiamDoc) REFERENCES GiamDoc(MaNV)
);

CREATE TABLE DSSanPham (
    MaSp        VARCHAR(10) PRIMARY KEY,
    TenSP       VARCHAR(150) NOT NULL,
    LoaiSP      VARCHAR(50),
    HangSanXuat VARCHAR(50),
    GiaBan      INT,
    MoTa        VARCHAR(300)
);

CREATE TABLE Kho (
    MaKho       VARCHAR(10) PRIMARY KEY,
    TenKho      VARCHAR(100),
    SLTonKho    INT DEFAULT 0,
    DiaChi      VARCHAR(200),
    TrangThai   VARCHAR(20) DEFAULT 'HoatDong'
);

CREATE TABLE NhanVienKho (
    MaNV    VARCHAR(10),
    MaKho   VARCHAR(10),
    PRIMARY KEY (MaNV, MaKho),
    FOREIGN KEY (MaNV)  REFERENCES NhanVien(MaNV),
    FOREIGN KEY (MaKho) REFERENCES Kho(MaKho)
);

CREATE TABLE HoaDon (
    MaHD                VARCHAR(10) PRIMARY KEY,
    NgayLapHD           DATE,
    HinhThucThanhToan   VARCHAR(50),
    MaKH                VARCHAR(10),
    MaNV_ThuNgan        VARCHAR(10),
    MaKhuyenMai         VARCHAR(10),
    FOREIGN KEY (MaKH)          REFERENCES KhachHang(MaKH),
    FOREIGN KEY (MaNV_ThuNgan)  REFERENCES NhanVienThuNgan(MaNV),
    FOREIGN KEY (MaKhuyenMai)   REFERENCES KhuyenMai(MaKhuyenMai)
);

CREATE TABLE ChiTietHoaDon (
    MaHD        VARCHAR(10),
    MaSp        VARCHAR(10),
    SoLuong     INT,
    NgayIn      DATE,
    DonGia      INT,
    ThanhTien   INT,
    PRIMARY KEY (MaHD, MaSp),
    FOREIGN KEY (MaHD) REFERENCES HoaDon(MaHD),
    FOREIGN KEY (MaSp) REFERENCES DSSanPham(MaSp)
);

CREATE TABLE KeToan (
    MaKT    VARCHAR(10) PRIMARY KEY,
    MaHD    VARCHAR(10) UNIQUE,
    MaNV    VARCHAR(10),
    FOREIGN KEY (MaHD) REFERENCES HoaDon(MaHD),
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV)
);

CREATE TABLE PhieuNhapKho (
    MaPN            VARCHAR(10) PRIMARY KEY,
    NCC             VARCHAR(100),
    TenSP           VARCHAR(150),
    CauHinhChiTiet  VARCHAR(200),
    SoLuong         INT,
    GiaNhap         INT,
    MaKho           VARCHAR(10),
    MaKT            VARCHAR(10),
    FOREIGN KEY (MaKho) REFERENCES Kho(MaKho),
    FOREIGN KEY (MaKT)  REFERENCES KeToan(MaKT)
);

CREATE TABLE PhieuXuatKho (
    MaPX    VARCHAR(10) PRIMARY KEY,
    SoLuong INT,
    MaKho   VARCHAR(10),
    MaKT    VARCHAR(10),
    FOREIGN KEY (MaKho) REFERENCES Kho(MaKho),
    FOREIGN KEY (MaKT)  REFERENCES KeToan(MaKT)
);

CREATE TABLE BaoHanh (
    MaBH            VARCHAR(10) PRIMARY KEY,
    IMEI            VARCHAR(20),
    NgayBD          DATE,
    NgayKetThuc     DATE,
    TrangThai       VARCHAR(20),
    GhiChu          VARCHAR(200),
    MaNV_KyThuat    VARCHAR(10),
    FOREIGN KEY (MaNV_KyThuat) REFERENCES NhanVienKyThuat(MaNV)
);

CREATE TABLE PhieuBaoHanh (
    MaPhieuBH       VARCHAR(10) PRIMARY KEY,
    IMEI            VARCHAR(20),
    NgayNhan        DATE,
    TinhTrangLoi    VARCHAR(200),
    NguyenNhan      VARCHAR(200),
    HuongXuLy       VARCHAR(200),
    MaBH            VARCHAR(10),
    FOREIGN KEY (MaBH) REFERENCES BaoHanh(MaBH)
);

CREATE TABLE BangBaoCaoDoanhThu (
    MaBaoCao        VARCHAR(10) PRIMARY KEY,
    SoDonHang       INT,
    SoLuongBan      INT,
    SoLuongTonKho   INT,
    SoLuongBaoHanh  INT,
    SoLuongDoiTra   INT,
    MaNV_GiamDoc    VARCHAR(10),
    FOREIGN KEY (MaNV_GiamDoc) REFERENCES GiamDoc(MaNV)
);

-- ============================================================
-- PH?N 3: CHÈN D? LI?U M?U (INSERT INTO)
-- ============================================================

INSERT INTO KhachHang VALUES
('KH001', 'Nguy?n V?n An',   '0901234567', 1500),
('KH002', 'Tr?n Th? Bình',   '0912345678',  800),
('KH003', 'Lê Hoàng C??ng',  '0923456789', 3200),
('KH004', 'Ph?m Th? Dung',   '0934567890',  450),
('KH005', 'Võ Minh Khoa',    '0945678901', 2100);

INSERT INTO NhanVien VALUES
('NV001', 'Nguy?n Th? Hoa', '0901111111', '079201001001', '12 Lý Th??ng Ki?t, Q1, TP.HCM',    '2022-01-15', 12000000, 'DangLam'),
('NV002', 'Tr?n V?n B?o',   '0902222222', '079201001002', '45 Nguy?n Hu?, Q1, TP.HCM',        '2021-06-01', 15000000, 'DangLam'),
('NV003', 'Lê Th? C?m',     '0903333333', '079201001003', '78 ?inh Tiên Hoàng, BT, TP.HCM',   '2023-03-10', 10000000, 'DangLam'),
('NV004', 'Ph?m V?n ??c',   '0904444444', '079201001004', '99 Cách M?ng Tháng 8, Q3, TP.HCM', '2020-09-20', 18000000, 'DangLam'),
('NV005', 'Hoàng Th? Em',   '0905555555', '079201001005', '23 Võ V?n T?n, Q3, TP.HCM',        '2022-11-05', 11000000, 'DangLam');

INSERT INTO GiamDoc         VALUES ('NV004');
INSERT INTO NhanVienTiepTan VALUES ('NV001');
INSERT INTO NhanVienSale    VALUES ('NV002');
INSERT INTO NhanVienThuNgan VALUES ('NV003');
INSERT INTO NhanVienKyThuat VALUES ('NV005');

INSERT INTO Voucher VALUES
('VC001', '2025-06-30'),
('VC002', '2025-07-15'),
('VC003', '2025-08-01'),
('VC004', '2025-05-31'),
('VC005', '2025-09-30');

INSERT INTO KhuyenMai VALUES
('KM001', 'Gi?m giá iPhone 16',       'GiamTheoSP',   10, 'Mua iPhone 16 series',        '2025-04-01', '2025-04-30', 'DangAp',  'VC001', 'KH001', 'NV004'),
('KM002', '?u ?ãi Samsung S25',       'GiamTheoHang',  8, 'Mua Samsung S25 series',      '2025-04-01', '2025-05-15', 'DangAp',  'VC002', 'KH002', 'NV004'),
('KM003', 'Flash Sale Xiaomi 15',     'FlashSale',     15, 'Mua Xiaomi 15 trong ngày',    '2025-04-17', '2025-04-17', 'DangAp',  'VC003', 'KH003', 'NV004'),
('KM004', 'M?ng sinh nh?t c?a hàng', 'SinhNhat',      20, 'T?t c? SP, t?i ?a 2tr',       '2025-03-01', '2025-03-31', 'KetThuc', 'VC004', 'KH004', 'NV004'),
('KM005', 'Tr? góp 0% OPPO Reno13',  'TraGop',         0, 'Mua OPPO Reno13 tr? góp 12T', '2025-04-10', '2025-06-10', 'DangAp',  'VC005', 'KH005', 'NV004');

INSERT INTO DSSanPham VALUES
('SP001', 'iPhone 16 Pro Max 256GB',        'DienThoai', 'Apple',   34990000, 'Chip A18 Pro, màn 6.9" OLED 120Hz, camera 48MP, pin 4685mAh'),
('SP002', 'Samsung Galaxy S25 Ultra 512GB', 'DienThoai', 'Samsung', 31990000, 'Chip Snapdragon 8 Elite, màn 6.9" Dynamic AMOLED, camera 200MP, S Pen'),
('SP003', 'Xiaomi 15 Ultra 512GB',          'DienThoai', 'Xiaomi',  26990000, 'Chip Snapdragon 8 Elite, camera Leica 50MP, pin 6000mAh s?c 90W'),
('SP004', 'OPPO Reno13 Pro 256GB',          'DienThoai', 'OPPO',    14990000, 'Chip Dimensity 8350, màn 6.83" AMOLED 120Hz, camera 50MP AI, pin 5800mAh'),
('SP005', 'Google Pixel 9 Pro XL 256GB',    'DienThoai', 'Google',  24990000, 'Chip Tensor G4, AI camera 50MP, màn 6.8" LTPO OLED, 7 n?m c?p nh?t');

INSERT INTO Kho VALUES
('KHO01', 'Kho Chính Q1',        500, '10 Nguy?n Công Tr?, Q1, TP.HCM',      'HoatDong'),
('KHO02', 'Kho Ph? Bình Th?nh', 300, '55 ?inh B? L?nh, Bình Th?nh, TP.HCM', 'HoatDong'),
('KHO03', 'Kho Gò V?p',         200, '120 Quang Trung, Gò V?p, TP.HCM',      'HoatDong'),
('KHO04', 'Kho Th? ??c',        150, '88 Võ V?n Ngân, TP.Th? ??c, TP.HCM',   'HoatDong'),
('KHO05', 'Kho Tân Bình',       250, '45 Hoàng V?n Th?, Tân Bình, TP.HCM',   'HoatDong');

INSERT INTO NhanVienKho VALUES
('NV001', 'KHO01'),
('NV002', 'KHO02'),
('NV003', 'KHO03'),
('NV004', 'KHO04'),
('NV005', 'KHO05');

INSERT INTO HoaDon VALUES
('HD001', '2025-04-10', 'TienMat',     'KH001', 'NV003', 'KM001'),
('HD002', '2025-04-11', 'ChuyenKhoan', 'KH002', 'NV003', 'KM002'),
('HD003', '2025-04-12', 'The',         'KH003', 'NV003', 'KM003'),
('HD004', '2025-04-15', 'TienMat',     'KH004', 'NV003',  NULL),
('HD005', '2025-04-17', 'MoMo',        'KH005', 'NV003', 'KM005');

INSERT INTO ChiTietHoaDon VALUES
-- ThanhTien = SoLuong * DonGia * (1 - MucGiamGia/100)
('HD001', 'SP001', 1, '2025-04-10', 34990000, 31491000),  -- gi?m 10%
('HD002', 'SP002', 1, '2025-04-11', 31990000, 29430800),  -- gi?m 8%
('HD003', 'SP003', 2, '2025-04-12', 26990000, 45883000),  -- gi?m 15%
('HD004', 'SP004', 1, '2025-04-15', 14990000, 14990000),  -- không gi?m
('HD005', 'SP005', 1, '2025-04-17', 24990000, 24990000);  -- tr? góp 0%

INSERT INTO KeToan VALUES
('KT001', 'HD001', 'NV004'),
('KT002', 'HD002', 'NV004'),
('KT003', 'HD003', 'NV004'),
('KT004', 'HD004', 'NV004'),
('KT005', 'HD005', 'NV004');

INSERT INTO PhieuNhapKho VALUES
('PN001', 'Apple Vi?t Nam',   'iPhone 16 Pro Max 256GB',        'A18 Pro, 8GB RAM, 256GB',    50, 28000000, 'KHO01', 'KT001'),
('PN002', 'Samsung Vi?t Nam', 'Samsung Galaxy S25 Ultra 512GB', 'SD8Elite, 12GB RAM, 512GB',  30, 25000000, 'KHO01', 'KT002'),
('PN003', 'Xiaomi Vi?t Nam',  'Xiaomi 15 Ultra 512GB',          'SD8Elite, 16GB RAM, 512GB',  40, 21000000, 'KHO02', 'KT003'),
('PN004', 'OPPO Vi?t Nam',    'OPPO Reno13 Pro 256GB',          'D8350, 12GB RAM, 256GB',     60, 11000000, 'KHO03', 'KT004'),
('PN005', 'Google APAC',      'Google Pixel 9 Pro XL 256GB',    'TensorG4, 16GB RAM, 256GB',  25, 19000000, 'KHO01', 'KT005');

INSERT INTO PhieuXuatKho VALUES
('PX001', 1, 'KHO01', 'KT001'),
('PX002', 1, 'KHO01', 'KT002'),
('PX003', 2, 'KHO02', 'KT003'),
('PX004', 1, 'KHO03', 'KT004'),
('PX005', 1, 'KHO01', 'KT005');

INSERT INTO BaoHanh VALUES
('BH001', '356938035643809', '2025-04-10', '2026-04-10', 'DangBaoHanh', 'B?o hành chính hãng 12 tháng', 'NV005'),
('BH002', '490154203237518', '2025-04-11', '2026-04-11', 'DangBaoHanh', 'B?o hành Samsung Care+ 12T',   'NV005'),
('BH003', '356938035643810', '2025-04-12', '2026-04-12', 'DangBaoHanh', 'B?o hành Xiaomi 12 tháng',     'NV005'),
('BH004', '490154203237519', '2025-04-15', '2026-10-15', 'DangBaoHanh', 'B?o hành OPPO 18 tháng',       'NV005'),
('BH005', '356938035643811', '2025-04-17', '2027-04-17', 'DangBaoHanh', 'B?o hành Google 2 n?m',        'NV005');

INSERT INTO PhieuBaoHanh VALUES
('PBH001', '356938035643809', '2025-04-16', 'Màn hình b? s?c',         'L?i ph?n c?ng màn hình', 'Thay màn hình m?i',  'BH001'),
('PBH002', '490154203237518', '2025-04-16', 'Pin chai, s?c không vào', 'Pin b? ph?ng',           'Thay pin m?i',       'BH002'),
('PBH003', '356938035643810', '2025-04-17', 'Camera b? m?',            'L?p kính camera tr?y',   'Thay kính camera',   'BH003'),
('PBH004', '490154203237519', '2025-04-17', 'Nút ngu?n k?t',           'B?i vào khe nút',        'V? sinh, thay nút',  'BH004'),
('PBH005', '356938035643811', '2025-04-17', 'Loa b? rè',               'Loa b? bóng n??c vào',   'Thay loa ngoài m?i', 'BH005');

INSERT INTO BangBaoCaoDoanhThu VALUES
('BC001', 120, 185, 340, 12, 3, 'NV004'),
('BC002',  98, 150, 410,  8, 2, 'NV004'),
('BC003', 145, 220, 290, 15, 5, 'NV004'),
('BC004',  87, 130, 460,  6, 1, 'NV004'),
('BC005', 160, 240, 270, 18, 4, 'NV004');

-- ============================================================
-- KI?M TRA S? DÒNG M?I B?NG
-- ============================================================
SELECT 'KhachHang'           AS Bang, COUNT(*) AS SoDong FROM KhachHang
UNION ALL SELECT 'NhanVien',           COUNT(*) FROM NhanVien
UNION ALL SELECT 'DSSanPham',          COUNT(*) FROM DSSanPham
UNION ALL SELECT 'Kho',                COUNT(*) FROM Kho
UNION ALL SELECT 'Voucher',            COUNT(*) FROM Voucher
UNION ALL SELECT 'KhuyenMai',          COUNT(*) FROM KhuyenMai
UNION ALL SELECT 'HoaDon',             COUNT(*) FROM HoaDon
UNION ALL SELECT 'ChiTietHoaDon',      COUNT(*) FROM ChiTietHoaDon
UNION ALL SELECT 'KeToan',             COUNT(*) FROM KeToan
UNION ALL SELECT 'PhieuNhapKho',       COUNT(*) FROM PhieuNhapKho
UNION ALL SELECT 'PhieuXuatKho',       COUNT(*) FROM PhieuXuatKho
UNION ALL SELECT 'BaoHanh',            COUNT(*) FROM BaoHanh
UNION ALL SELECT 'PhieuBaoHanh',       COUNT(*) FROM PhieuBaoHanh
UNION ALL SELECT 'BangBaoCaoDoanhThu', COUNT(*) FROM BangBaoCaoDoanhThu;