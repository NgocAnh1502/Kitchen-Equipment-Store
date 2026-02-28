-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 13, 2025 at 03:30 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ban`
--

-- --------------------------------------------------------

--
-- Table structure for table `chitietdonhang`
--

CREATE TABLE `chitietdonhang` (
  `OrderItemID` int(11) NOT NULL,
  `OrderID` int(11) NOT NULL,
  `DetailID` int(11) NOT NULL,
  `SoLuong` int(11) NOT NULL,
  `GiaLucMua` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chitietdonhang`
--

INSERT INTO `chitietdonhang` (`OrderItemID`, `OrderID`, `DetailID`, `SoLuong`, `GiaLucMua`) VALUES
(3, 3, 1, 2, 220000.00),
(4, 4, 19, 1, 190000.00),
(5, 5, 3, 1, 450000.00),
(6, 6, 14, 3, 120000.00),
(7, 7, 18, 5, 160000.00),
(8, 7, 1, 4, 220000.00),
(9, 8, 1, 1, 220000.00),
(10, 9, 11, 5, 110000.00),
(11, 10, 1, 2, 220000.00),
(12, 11, 2, 2, 310000.00),
(13, 11, 5, 2, 280000.00),
(14, 12, 5, 1, 280000.00),
(15, 12, 7, 1, 420000.00);

-- --------------------------------------------------------

--
-- Table structure for table `chitietsanpham`
--

CREATE TABLE `chitietsanpham` (
  `DetailID` int(11) NOT NULL,
  `ProductID` int(11) NOT NULL,
  `TenChiTiet` varchar(100) DEFAULT NULL,
  `Gia` decimal(10,2) NOT NULL,
  `GiaKhuyenMai` decimal(10,2) DEFAULT NULL,
  `SoLuongTonKho` int(11) NOT NULL DEFAULT 0,
  `SKU` varchar(50) DEFAULT NULL,
  `HinhAnh` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chitietsanpham`
--

INSERT INTO `chitietsanpham` (`DetailID`, `ProductID`, `TenChiTiet`, `Gia`, `GiaKhuyenMai`, `SoLuongTonKho`, `SKU`, `HinhAnh`) VALUES
(1, 1, 'Size 16cm', 220000.00, NULL, 50, 'NOI-SH-16', 'images/noi-sh-16.jpg'),
(2, 1, 'Size 20cm', 310000.00, NULL, 40, 'NOI-SH-20', 'images/noi-sh-20.jpg'),
(3, 1, 'Size 24cm', 440000.00, 0.00, 30, 'NOI-SH-24', 'images/noi-sh-24.jpg'),
(4, 2, 'Dung tích 1.5L', 180000.00, NULL, 25, 'NOI-DAT-1L5', 'images/noi-dat-1l5.jpg'),
(5, 3, 'Size 24cm', 280000.00, NULL, 60, 'CHAO-LL-24', 'images/chao-ll-24.jpg'),
(6, 3, 'Size 28cm', 350000.00, NULL, 45, 'CHAO-LL-28', 'images/chao-ll-28.jpg'),
(7, 4, 'Size 30cm (Có nắp kính)', 420000.00, NULL, 33, 'CHAO-WOK-30', 'images/chao-wok-30.jpg'),
(8, 5, 'Bộ 6 Bát', 300000.00, NULL, 100, 'BAT-ML-6', 'images/bat-ml-6.jpg'),
(9, 6, 'Size 18cm (Tô canh)', 90000.00, NULL, 70, 'BAT-THUYTINH-18', 'images/bat-thuytinh-18.jpg'),
(10, 7, '10 Đôi', 80000.00, NULL, 150, 'DUA-GO-10', 'images/dua-go-10.jpg'),
(11, 8, '5 Đôi', 110000.00, NULL, 80, 'DUA-INOX-5', 'images/dua-inox-5.jpg'),
(12, 9, 'Lưỡi 20cm', 350000.00, NULL, 55, 'DAO-CHEF-20', 'images/dao-chef-20.jpg'),
(13, 10, 'Lưỡi 10cm', 45000.00, NULL, 200, 'DAO-GOT-10', 'images/dao-got-10.jpg'),
(14, 11, 'Kéo (Vàng đồng)', 120000.00, NULL, 90, 'KEO-DANANG-1', 'images/keo-danang-1.jpg'),
(15, 12, 'Size 25x35cm', 290000.00, NULL, 40, 'THOT-TEAK-2535', 'images/thot-teak-2535.jpg'),
(16, 13, 'Size L (Trắng)', 150000.00, NULL, 65, 'THOT-NHUA-L', 'images/thot-nhua-l.jpg'),
(17, 14, 'Size 20cm (Đĩa ăn cơm)', 110000.00, NULL, 80, 'DIA-SU-20', 'images/dia-su-20.jpg'),
(18, 14, 'Size 25cm (Đĩa Lớn)', 160000.00, NULL, 60, 'DIA-SU-25', 'images/dia-su-25.jpg'),
(19, 15, 'Size 20x30cm', 190000.00, NULL, 45, 'DIA-THUYTINH-2030', 'images/dia-thuytinh-2030.jpg'),
(20, 16, 'Bộ 6 Thìa', 210000.00, NULL, 70, 'THIA-INOX-6', 'images/thia-inox-6.jpg'),
(21, 17, 'Bộ 10 Thìa Cafe', 95000.00, NULL, 120, 'THIA-CAFE-10', 'images/thia-cafe-10.jpg'),
(22, 18, 'Dung tích 350ml', 180000.00, NULL, 100, 'COC-TT-350', 'images/coc-thuytinh-350.jpg'),
(23, 19, 'Ly Sứ (Trắng 300ml)', 75000.00, NULL, 150, 'LY-SU-TRANG', 'images/ly-su-trang.jpg'),
(24, 20, 'Bộ 5 hộp (nhiều size)', 199000.00, NULL, 70, 'HOP-NHUA-5', 'images/hop-nhua-5.jpg'),
(25, 21, 'Size 600ml (Chữ nhật)', 135000.00, NULL, 80, 'HOP-TT-600', 'images/hop-thuytinh-600.jpg'),
(26, 21, 'Size 1000ml (Vuông)', 175000.00, NULL, 60, 'HOP-TT-1000', 'images/hop-thuytinh-1000.jpg'),
(27, 22, 'Bộ 6 món (Đen)', 750000.00, NULL, 30, 'BODAO-6-DEN', 'images/bodao-6-den.jpg'),
(28, 23, 'Đường kính 22cm', 140000.00, NULL, 90, 'TO-CANH-22', 'images/to-canh-22.jpg'),
(29, 24, 'Vá canh (Cỡ lớn)', 65000.00, NULL, 110, 'VA-CANH-INOX', 'images/va-canh-inox.jpg'),
(30, 25, 'Bộ 3 màu', 100000.00, 0.00, 130, 'THOT-DEO-3', 'images/thot-deo-3.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `danhmuc`
--

CREATE TABLE `danhmuc` (
  `CategoryID` int(11) NOT NULL,
  `TenDanhMuc` varchar(100) NOT NULL,
  `ParentCategoryID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `danhmuc`
--

INSERT INTO `danhmuc` (`CategoryID`, `TenDanhMuc`, `ParentCategoryID`) VALUES
(1, 'Dụng cụ nấu ăn', NULL),
(2, 'Đồ dùng phòng ăn', NULL),
(3, 'Nồi', 1),
(4, 'Chảo', 1),
(5, 'Dao, Kéo', 1),
(6, 'Thớt', 1),
(7, 'Bát, Đĩa', 2),
(8, 'Đũa, Muỗng', 2),
(9, 'Ly, Cốc', 2),
(10, 'Đồ đựng & Bảo quản', 1);

-- --------------------------------------------------------

--
-- Table structure for table `donhang`
--

CREATE TABLE `donhang` (
  `OrderID` int(11) NOT NULL,
  `UserID` int(11) NOT NULL,
  `NgayDatHang` timestamp NOT NULL DEFAULT current_timestamp(),
  `TongTien` decimal(10,2) NOT NULL,
  `TrangThai` varchar(50) DEFAULT 'Đang xử lý',
  `TenNguoiNhan` varchar(100) NOT NULL,
  `DiaChiGiaoHang` varchar(255) NOT NULL,
  `SoDienThoai` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `donhang`
--

INSERT INTO `donhang` (`OrderID`, `UserID`, `NgayDatHang`, `TongTien`, `TrangThai`, `TenNguoiNhan`, `DiaChiGiaoHang`, `SoDienThoai`) VALUES
(3, 2, '2025-10-29 21:50:01', 440000.00, 'Đang xử lý', 'hoàng', 'Hà Nội', '0358951332'),
(4, 2, '2025-10-29 21:56:31', 190000.00, 'Đang xử lý', 'hoàng', 'Hà Nội', '0358951332'),
(5, 2, '2025-10-29 21:58:54', 450000.00, 'Đang xử lý', 'hoàng', 'Hà Nội', '0358951332'),
(6, 3, '2025-10-29 22:36:16', 360000.00, 'Đang xử lý', 'nho', 'Nam Định', '0315641598'),
(7, 4, '2025-10-29 22:37:52', 1680000.00, 'Đang xử lý', 'thu', 'Cao Bằng', '03156498754'),
(8, 2, '2025-10-30 01:31:55', 220000.00, 'Đang xử lý', 'hoàng', 'Hà Nội', '0358951332'),
(9, 2, '2025-10-30 01:32:16', 550000.00, 'Đang xử lý', 'hoàng', 'Hà Nội', '0358951332'),
(10, 3, '2025-11-13 01:10:07', 440000.00, 'Đang xử lý', 'nho', 'Nam Định', '0315641598'),
(11, 3, '2025-11-13 02:21:31', 1180000.00, 'Đang xử lý', 'nho', 'Nam Định', '0315641598'),
(12, 3, '2025-11-13 02:24:41', 700000.00, 'Đang xử lý', 'nho', 'Nam Định', '0315641598');

-- --------------------------------------------------------

--
-- Table structure for table `giohang`
--

CREATE TABLE `giohang` (
  `CartID` int(11) NOT NULL,
  `UserID` int(11) NOT NULL,
  `DetailID` int(11) NOT NULL,
  `SoLuong` int(11) NOT NULL,
  `NgayThem` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lichsunhapkho`
--

CREATE TABLE `lichsunhapkho` (
  `id` int(11) NOT NULL,
  `id_sanpham` int(11) NOT NULL,
  `ten_sanpham` varchar(255) DEFAULT NULL,
  `soluong_nhap` int(11) NOT NULL,
  `don_gia_nhap` double NOT NULL DEFAULT 0,
  `id_nguoidung` int(11) DEFAULT NULL,
  `ten_nguoidung` varchar(100) DEFAULT NULL,
  `ghi_chu` text DEFAULT NULL,
  `ngay_nhap` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lichsunhapkho`
--

INSERT INTO `lichsunhapkho` (`id`, `id_sanpham`, `ten_sanpham`, `soluong_nhap`, `don_gia_nhap`, `id_nguoidung`, `ten_nguoidung`, `ghi_chu`, `ngay_nhap`) VALUES
(1, 5, 'Bộ 6 Bát Cơm Sứ Minh Long', 20, 100, 1, 'Như Đạt', 'Nhập kho', '2025-11-04 13:54:05'),
(2, 25, 'Bộ 3 Thớt Nhựa Dẻo', 32, 1000, 1, 'Như Đạt', 'NHập kho', '2025-11-04 14:12:46'),
(3, 8, 'Bộ 5 Đôi Đũa Inox 304', 21, 1000, 1, 'Như Đạt', 'nhập', '2025-11-04 14:18:48');

-- --------------------------------------------------------

--
-- Table structure for table `lichsuthanhtoan`
--

CREATE TABLE `lichsuthanhtoan` (
  `id` int(11) NOT NULL,
  `madonhang` varchar(50) DEFAULT NULL,
  `tenkhachhang` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `tenanpham` varchar(100) NOT NULL,
  `soluong` int(11) NOT NULL,
  `dongia` double NOT NULL,
  `tongtien` double NOT NULL,
  `ngaythanhtoan` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lichsuthanhtoan`
--

INSERT INTO `lichsuthanhtoan` (`id`, `madonhang`, `tenkhachhang`, `email`, `tenanpham`, `soluong`, `dongia`, `tongtien`, `ngaythanhtoan`) VALUES
(1, 'DH-1763000235786', 'hoàng', 'hoang@gmail.com', 'Nồi Inox 3 Đáy Sunhouse (Size 24cm)', 1, 450000, 450000, '2025-10-29 04:58:54'),
(2, 'DH-1763000797664', 'nho', 'nho@gmail.com', 'Kéo Nhà Bếp Đa Năng (Kéo (Vàng đồng))', 3, 120000, 360000, '2025-10-30 05:36:16'),
(3, 'DH-1763000998374', 'thu', 'thu@gmail.com', 'Bộ Đĩa Sứ Tròn Viền Vàng (Size 25cm (Đĩa Lớn))', 5, 160000, 800000, '2025-08-30 05:37:52'),
(4, 'DH-1763000115267', 'thu', 'thu@gmail.com', 'Nồi Inox 3 Đáy Sunhouse (Size 16cm)', 4, 220000, 880000, '2025-10-30 05:37:52'),
(5, 'DH-1763000392388', 'hoàng', 'hoang@gmail.com', 'Nồi Inox 3 Đáy Sunhouse (Size 16cm)', 1, 220000, 220000, '2025-10-30 08:31:55'),
(6, 'DH-1763000558690', 'hoàng', 'hoang@gmail.com', 'Bộ 5 Đôi Đũa Inox 304 (5 Đôi)', 5, 110000, 550000, '2025-11-04 08:32:16'),
(7, 'DH-1763000126464', 'nho', 'nho@gmail.com', 'Nồi Inox 3 Đáy Sunhouse (Size 16cm)', 2, 220000, 440000, '2025-11-13 08:10:07'),
(8, 'DH-1763000491264', 'nho', 'nho@gmail.com', 'Nồi Inox 3 Đáy Sunhouse (Size 20cm)', 2, 310000, 620000, '2025-11-13 09:21:31'),
(9, 'DH-1763000491264', 'nho', 'nho@gmail.com', 'Chảo Chống Dính Lock&Lock (Size 24cm)', 2, 280000, 560000, '2025-11-13 09:21:31'),
(10, 'DH-1763000681942', 'nho', 'nho@gmail.com', 'Chảo Chống Dính Lock&Lock (Size 24cm)', 1, 280000, 280000, '2025-11-13 09:24:41'),
(11, 'DH-1763000681942', 'nho', 'nho@gmail.com', 'Chảo Sâu Lòng (Chảo Wok) (Size 30cm (Có nắp kính))', 1, 420000, 420000, '2025-11-13 09:24:41');

-- --------------------------------------------------------

--
-- Table structure for table `lienhe`
--

CREATE TABLE `lienhe` (
  `ContactID` int(11) NOT NULL,
  `HoTen` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `TieuDe` varchar(255) DEFAULT NULL,
  `NoiDung` text NOT NULL,
  `NgayGui` timestamp NOT NULL DEFAULT current_timestamp(),
  `IsRead` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lienhe`
--

INSERT INTO `lienhe` (`ContactID`, `HoTen`, `Email`, `TieuDe`, `NoiDung`, `NgayGui`, `IsRead`) VALUES
(1, 'hoàng', 'hoang@gmail.com', 'vui', 'vui vui vui', '2025-10-30 03:22:23', 0);

-- --------------------------------------------------------

--
-- Table structure for table `menu`
--

CREATE TABLE `menu` (
  `ProductID` int(11) NOT NULL DEFAULT 0,
  `TenSanPham` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `MoTa` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CategoryID` int(11) DEFAULT NULL,
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp(),
  `DetailID` int(11) DEFAULT 0,
  `TenChiTiet` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Gia` decimal(10,2) DEFAULT NULL,
  `GiaKhuyenMai` decimal(10,2) DEFAULT NULL,
  `SoLuongTonKho` int(11) DEFAULT 0,
  `SKU` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `HinhAnh` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu`
--

INSERT INTO `menu` (`ProductID`, `TenSanPham`, `MoTa`, `CategoryID`, `NgayTao`, `DetailID`, `TenChiTiet`, `Gia`, `GiaKhuyenMai`, `SoLuongTonKho`, `SKU`, `HinhAnh`) VALUES
(1, 'Nồi Inox 3 Đáy Sunhouse', 'Nồi inox cao cấp, dùng được cho bếp từ, tỏa nhiệt đều.', 3, '2025-10-28 14:35:39', 1, 'Size 16cm', 220000.00, NULL, 50, 'NOI-SH-16', 'images/noi-sh-16.jpg'),
(1, 'Nồi Inox 3 Đáy Sunhouse', 'Nồi inox cao cấp, dùng được cho bếp từ, tỏa nhiệt đều.', 3, '2025-10-28 14:35:39', 2, 'Size 20cm', 310000.00, NULL, 40, 'NOI-SH-20', 'images/noi-sh-20.jpg'),
(1, 'Nồi Inox 3 Đáy Sunhouse', 'Nồi inox cao cấp, dùng được cho bếp từ, tỏa nhiệt đều.', 3, '2025-10-28 14:35:39', 3, 'Size 24cm', 440000.00, 0.00, 30, 'NOI-SH-24', 'images/noi-sh-24.jpg'),
(2, 'Nồi Đất Nấu Chậm', 'Nồi đất dùng kho cá, nấu cháo, giữ nhiệt tốt.', 3, '2025-10-28 14:35:39', 4, 'Dung tích 1.5L', 180000.00, NULL, 25, 'NOI-DAT-1L5', 'images/noi-dat-1l5.jpg'),
(3, 'Chảo Chống Dính Lock&Lock', 'Chảo nhôm phủ chống dính teflon an toàn.', 4, '2025-10-28 14:35:39', 5, 'Size 24cm', 280000.00, NULL, 60, 'CHAO-LL-24', 'images/chao-ll-24.jpg'),
(3, 'Chảo Chống Dính Lock&Lock', 'Chảo nhôm phủ chống dính teflon an toàn.', 4, '2025-10-28 14:35:39', 6, 'Size 28cm', 350000.00, NULL, 45, 'CHAO-LL-28', 'images/chao-ll-28.jpg'),
(4, 'Chảo Sâu Lòng (Chảo Wok)', 'Chảo sâu lòng thích hợp cho các món xào, chiên ngập dầu.', 4, '2025-10-28 14:35:39', 7, 'Size 30cm (Có nắp kính)', 420000.00, NULL, 33, 'CHAO-WOK-30', 'images/chao-wok-30.jpg'),
(5, 'Bộ 6 Bát Cơm Sứ Minh Long', 'Bộ bát sứ cao cấp Minh Long, hoa văn hoa sen cổ điển.', 7, '2025-10-28 14:35:39', 8, 'Bộ 6 Bát', 300000.00, NULL, 0, 'BAT-ML-6', 'images/bat-ml-6.jpg'),
(6, 'Bát Thủy Tinh Chịu Nhiệt', 'Bát (Tô) thủy tinh trong suốt, dùng được trong lò vi sóng.', 7, '2025-10-28 14:35:39', 9, 'Size 18cm (Tô canh)', 90000.00, NULL, 20, 'BAT-THUYTINH-18', 'images/bat-thuytinh-18.jpg'),
(7, 'Bộ 10 Đôi Đũa Gỗ Dừa', 'Đũa gỗ dừa tự nhiên, không sơn phủ, an toàn cho sức khỏe.', 8, '2025-10-28 14:35:39', 10, '10 Đôi', 80000.00, NULL, 1, 'DUA-GO-10', 'images/dua-go-10.jpg'),
(8, 'Bộ 5 Đôi Đũa Inox 304', 'Đũa inox đặc ruột, chống trơn trượt, kiểu dáng Hàn Quốc.', 8, '2025-10-28 14:35:39', 11, '5 Đôi', 110000.00, NULL, 9, 'DUA-INOX-5', 'images/dua-inox-5.jpg'),
(9, 'Dao Bếp Trưởng (Chef\'s Knife)', 'Dao thép không gỉ, đa năng dùng thái, băm, cắt.', 5, '2025-10-28 14:35:39', 12, 'Lưỡi 20cm', 350000.00, NULL, 55, 'DAO-CHEF-20', 'images/dao-chef-20.jpg'),
(10, 'Dao Gọt Hoa Quả', 'Dao nhỏ chuyên gọt vỏ, tỉa hoa quả.', 5, '2025-10-28 14:35:39', 13, 'Lưỡi 10cm', 45000.00, NULL, 200, 'DAO-GOT-10', 'images/dao-got-10.jpg'),
(11, 'Kéo Nhà Bếp Đa Năng', 'Kéo cắt gà, cắt vây cá, kẹp càng cua, mở bia.', 5, '2025-10-28 14:35:39', 14, 'Kéo (Vàng đồng)', 120000.00, NULL, 90, 'KEO-DANANG-1', 'images/keo-danang-1.jpg'),
(12, 'Thớt Gỗ Teak Chữ Nhật', 'Thớt gỗ Teak (Giả tỵ), chống mối mọt, an toàn.', 6, '2025-10-28 14:35:39', 15, 'Size 25x35cm', 290000.00, NULL, 40, 'THOT-TEAK-2535', 'images/thot-teak-2535.jpg'),
(13, 'Thớt Nhựa Kháng Khuẩn', 'Thớt nhựa PP cao cấp, không mùn, dễ vệ sinh.', 6, '2025-10-28 14:35:39', 16, 'Size L (Trắng)', 150000.00, NULL, 65, 'THOT-NHUA-L', 'images/thot-nhua-l.jpg'),
(14, 'Bộ Đĩa Sứ Tròn Viền Vàng', 'Đĩa sứ cao cấp, dùng cho bữa ăn gia đình hoặc nhà hàng.', 7, '2025-10-28 14:37:54', 17, 'Size 20cm (Đĩa ăn cơm)', 110000.00, NULL, 80, 'DIA-SU-20', 'images/dia-su-20.jpg'),
(14, 'Bộ Đĩa Sứ Tròn Viền Vàng', 'Đĩa sứ cao cấp, dùng cho bữa ăn gia đình hoặc nhà hàng.', 7, '2025-10-28 14:37:54', 18, 'Size 25cm (Đĩa Lớn)', 160000.00, NULL, 60, 'DIA-SU-25', 'images/dia-su-25.jpg'),
(15, 'Đĩa Thủy Tinh Chữ Nhật', 'Đĩa thủy tinh chịu nhiệt cao cấp, dùng nướng bánh, đựng hoa quả.', 7, '2025-10-28 14:37:54', 19, 'Size 20x30cm', 190000.00, NULL, 45, 'DIA-THUYTINH-2030', 'images/dia-thuytinh-2030.jpg'),
(16, 'Bộ 6 Thìa Inox 304 Mạ Vàng', 'Bộ thìa (muỗng) ăn cơm, thiết kế sang trọng, cầm nặng tay.', 8, '2025-10-28 14:37:54', 20, 'Bộ 6 Thìa', 210000.00, NULL, 70, 'THIA-INOX-6', 'images/thia-inox-6.jpg'),
(17, 'Thìa Cà Phê Cán Ngắn', 'Thìa nhỏ (muỗng cafe) bằng inox, dùng pha chế, ăn sữa chua.', 8, '2025-10-28 14:37:54', 21, 'Bộ 10 Thìa Cafe', 95000.00, NULL, 120, 'THIA-CAFE-10', 'images/thia-cafe-10.jpg'),
(18, 'Bộ 6 Cốc Thủy Tinh Cao Cấp', 'Cốc thủy tinh cao cấp, dùng uống nước, sinh tố, chịu lực tốt.', 9, '2025-10-28 14:44:56', 22, 'Dung tích 350ml', 180000.00, NULL, 100, 'COC-TT-350', 'images/coc-thuytinh-350.jpg'),
(19, 'Ly Sứ Uống Cà Phê Có Quai', 'Ly sứ Bát Tràng, giữ nhiệt tốt, men trắng tinh khôi.', 9, '2025-10-28 14:44:56', 23, 'Ly Sứ (Trắng 300ml)', 75000.00, NULL, 150, 'LY-SU-TRANG', 'images/ly-su-trang.jpg'),
(20, 'Bộ 5 Hộp Nhựa Lock&Lock', 'Hộp nhựa PP an toàn, dùng được cho lò vi sóng, nắp khóa 4 cạnh.', 10, '2025-10-28 14:44:56', 24, 'Bộ 5 hộp (nhiều size)', 199000.00, NULL, 70, 'HOP-NHUA-5', 'images/hop-nhua-5.jpg'),
(21, 'Hộp Thủy Tinh Chịu Nhiệt Có Nắp', 'Hộp thủy tinh bảo quản thực phẩm, dùng nướng bánh, có nắp đậy.', 10, '2025-10-28 14:44:56', 25, 'Size 600ml (Chữ nhật)', 135000.00, NULL, 80, 'HOP-TT-600', 'images/hop-thuytinh-600.jpg'),
(21, 'Hộp Thủy Tinh Chịu Nhiệt Có Nắp', 'Hộp thủy tinh bảo quản thực phẩm, dùng nướng bánh, có nắp đậy.', 10, '2025-10-28 14:44:56', 26, 'Size 1000ml (Vuông)', 175000.00, NULL, 60, 'HOP-TT-1000', 'images/hop-thuytinh-1000.jpg'),
(22, 'Bộ Dao Kéo 6 Món (Có Đế)', 'Bộ dao kéo 6 món, có đế cắm bằng gỗ sồi, thép không gỉ.', 5, '2025-10-28 14:44:56', 27, 'Bộ 6 món (Đen)', 750000.00, NULL, 30, 'BODAO-6-DEN', 'images/bodao-6-den.jpg'),
(23, 'Tô Canh Sứ Họa Tiết Hoa Sen', 'Tô canh (bát to) bằng sứ cao cấp, hoa văn trang nhã.', 7, '2025-10-28 14:44:57', 28, 'Đường kính 22cm', 140000.00, NULL, 90, 'TO-CANH-22', 'images/to-canh-22.jpg'),
(24, 'Muỗng Canh (Vá Canh) Inox 304', 'Muỗng múc canh bằng inox 304, sáng bóng, không gỉ sét.', 8, '2025-10-28 14:44:57', 29, 'Vá canh (Cỡ lớn)', 65000.00, NULL, 110, 'VA-CANH-INOX', 'images/va-canh-inox.jpg'),
(25, 'Bộ 3 Thớt Nhựa Dẻo', 'Thớt nhựa dẻo, mỏng, nhiều màu dùng phân loại thực phẩm (thịt, cá, rau).', 6, '2025-10-28 14:44:57', 30, 'Bộ 3 màu', 100000.00, 0.00, 4, 'THOT-DEO-3', 'images/thot-deo-3.jpg'),
(0, 'hhhh', 'dhdh', 7, '2025-11-04 03:54:14', 0, 'hdhdfh', 1000000.00, NULL, 8, 'hihihih', '1.jsp'),
(0, 'hhhhllll', 'fgh', 2, '2025-11-04 04:07:50', 0, 'fghfhf', 1200000.00, NULL, 8, 'hihihih', '1.jsp');

-- --------------------------------------------------------

--
-- Table structure for table `nguoidung`
--

CREATE TABLE `nguoidung` (
  `UserID` int(11) NOT NULL,
  `HoTen` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `SoDienThoai` varchar(15) DEFAULT NULL,
  `DiaChiChinh` varchar(255) DEFAULT NULL,
  `PasswordHash` varchar(255) NOT NULL,
  `Role` tinyint(1) DEFAULT 0,
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `nguoidung`
--

INSERT INTO `nguoidung` (`UserID`, `HoTen`, `Email`, `SoDienThoai`, `DiaChiChinh`, `PasswordHash`, `Role`, `NgayTao`) VALUES
(1, 'Như Đạt', 'admin@example.com', '0123456789', '123 Admin Street', '123456', 1, '2025-10-28 14:11:27'),
(2, 'hoàng', 'hoang@gmail.com', '0358951332', 'Hà Nội', '123456', 0, '2025-10-29 19:50:38'),
(3, 'nho', 'nho@gmail.com', '0315641598', 'Nam Định', '123456', 0, '2025-10-29 22:35:59'),
(4, 'thu', 'thu@gmail.com', '03156498754', 'Cao Bằng', '123456', 0, '2025-10-29 22:36:59');

-- --------------------------------------------------------

--
-- Table structure for table `sanpham`
--

CREATE TABLE `sanpham` (
  `ProductID` int(11) NOT NULL,
  `TenSanPham` varchar(255) NOT NULL,
  `MoTa` text DEFAULT NULL,
  `CategoryID` int(11) DEFAULT NULL,
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sanpham`
--

INSERT INTO `sanpham` (`ProductID`, `TenSanPham`, `MoTa`, `CategoryID`, `NgayTao`) VALUES
(1, 'Nồi Inox 3 Đáy Sunhouse', 'Nồi inox cao cấp, dùng được cho bếp từ, tỏa nhiệt đều.', 3, '2025-10-28 14:35:39'),
(2, 'Nồi Đất Nấu Chậm', 'Nồi đất dùng kho cá, nấu cháo, giữ nhiệt tốt.', 3, '2025-10-28 14:35:39'),
(3, 'Chảo Chống Dính Lock&Lock', 'Chảo nhôm phủ chống dính teflon an toàn.', 4, '2025-10-28 14:35:39'),
(4, 'Chảo Sâu Lòng (Chảo Wok)', 'Chảo sâu lòng thích hợp cho các món xào, chiên ngập dầu.', 4, '2025-10-28 14:35:39'),
(5, 'Bộ 6 Bát Cơm Sứ Minh Long', 'Bộ bát sứ cao cấp Minh Long, hoa văn hoa sen cổ điển.', 7, '2025-10-28 14:35:39'),
(6, 'Bát Thủy Tinh Chịu Nhiệt', 'Bát (Tô) thủy tinh trong suốt, dùng được trong lò vi sóng.', 7, '2025-10-28 14:35:39'),
(7, 'Bộ 10 Đôi Đũa Gỗ Dừa', 'Đũa gỗ dừa tự nhiên, không sơn phủ, an toàn cho sức khỏe.', 8, '2025-10-28 14:35:39'),
(8, 'Bộ 5 Đôi Đũa Inox 304', 'Đũa inox đặc ruột, chống trơn trượt, kiểu dáng Hàn Quốc.', 8, '2025-10-28 14:35:39'),
(9, 'Dao Bếp Trưởng (Chef\'s Knife)', 'Dao thép không gỉ, đa năng dùng thái, băm, cắt.', 5, '2025-10-28 14:35:39'),
(10, 'Dao Gọt Hoa Quả', 'Dao nhỏ chuyên gọt vỏ, tỉa hoa quả.', 5, '2025-10-28 14:35:39'),
(11, 'Kéo Nhà Bếp Đa Năng', 'Kéo cắt gà, cắt vây cá, kẹp càng cua, mở bia.', 5, '2025-10-28 14:35:39'),
(12, 'Thớt Gỗ Teak Chữ Nhật', 'Thớt gỗ Teak (Giả tỵ), chống mối mọt, an toàn.', 6, '2025-10-28 14:35:39'),
(13, 'Thớt Nhựa Kháng Khuẩn', 'Thớt nhựa PP cao cấp, không mùn, dễ vệ sinh.', 6, '2025-10-28 14:35:39'),
(14, 'Bộ Đĩa Sứ Tròn Viền Vàng', 'Đĩa sứ cao cấp, dùng cho bữa ăn gia đình hoặc nhà hàng.', 7, '2025-10-28 14:37:54'),
(15, 'Đĩa Thủy Tinh Chữ Nhật', 'Đĩa thủy tinh chịu nhiệt cao cấp, dùng nướng bánh, đựng hoa quả.', 7, '2025-10-28 14:37:54'),
(16, 'Bộ 6 Thìa Inox 304 Mạ Vàng', 'Bộ thìa (muỗng) ăn cơm, thiết kế sang trọng, cầm nặng tay.', 8, '2025-10-28 14:37:54'),
(17, 'Thìa Cà Phê Cán Ngắn', 'Thìa nhỏ (muỗng cafe) bằng inox, dùng pha chế, ăn sữa chua.', 8, '2025-10-28 14:37:54'),
(18, 'Bộ 6 Cốc Thủy Tinh Cao Cấp', 'Cốc thủy tinh cao cấp, dùng uống nước, sinh tố, chịu lực tốt.', 9, '2025-10-28 14:44:56'),
(19, 'Ly Sứ Uống Cà Phê Có Quai', 'Ly sứ Bát Tràng, giữ nhiệt tốt, men trắng tinh khôi.', 9, '2025-10-28 14:44:56'),
(20, 'Bộ 5 Hộp Nhựa Lock&Lock', 'Hộp nhựa PP an toàn, dùng được cho lò vi sóng, nắp khóa 4 cạnh.', 10, '2025-10-28 14:44:56'),
(21, 'Hộp Thủy Tinh Chịu Nhiệt Có Nắp', 'Hộp thủy tinh bảo quản thực phẩm, dùng nướng bánh, có nắp đậy.', 10, '2025-10-28 14:44:56'),
(22, 'Bộ Dao Kéo 6 Món (Có Đế)', 'Bộ dao kéo 6 món, có đế cắm bằng gỗ sồi, thép không gỉ.', 5, '2025-10-28 14:44:56'),
(23, 'Tô Canh Sứ Họa Tiết Hoa Sen', 'Tô canh (bát to) bằng sứ cao cấp, hoa văn trang nhã.', 7, '2025-10-28 14:44:57'),
(24, 'Muỗng Canh (Vá Canh) Inox 304', 'Muỗng múc canh bằng inox 304, sáng bóng, không gỉ sét.', 8, '2025-10-28 14:44:57'),
(25, 'Bộ 3 Thớt Nhựa Dẻo', 'Thớt nhựa dẻo, mỏng, nhiều màu dùng phân loại thực phẩm (thịt, cá, rau).', 6, '2025-10-28 14:44:57');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `chitietdonhang`
--
ALTER TABLE `chitietdonhang`
  ADD PRIMARY KEY (`OrderItemID`),
  ADD KEY `OrderID` (`OrderID`),
  ADD KEY `DetailID` (`DetailID`);

--
-- Indexes for table `chitietsanpham`
--
ALTER TABLE `chitietsanpham`
  ADD PRIMARY KEY (`DetailID`),
  ADD UNIQUE KEY `SKU` (`SKU`),
  ADD KEY `ProductID` (`ProductID`);

--
-- Indexes for table `danhmuc`
--
ALTER TABLE `danhmuc`
  ADD PRIMARY KEY (`CategoryID`),
  ADD KEY `ParentCategoryID` (`ParentCategoryID`);

--
-- Indexes for table `donhang`
--
ALTER TABLE `donhang`
  ADD PRIMARY KEY (`OrderID`),
  ADD KEY `UserID` (`UserID`);

--
-- Indexes for table `giohang`
--
ALTER TABLE `giohang`
  ADD PRIMARY KEY (`CartID`),
  ADD KEY `UserID` (`UserID`),
  ADD KEY `DetailID` (`DetailID`);

--
-- Indexes for table `lichsuthanhtoan`
--
ALTER TABLE `lichsuthanhtoan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lienhe`
--
ALTER TABLE `lienhe`
  ADD PRIMARY KEY (`ContactID`);

--
-- Indexes for table `nguoidung`
--
ALTER TABLE `nguoidung`
  ADD PRIMARY KEY (`UserID`),
  ADD UNIQUE KEY `Email` (`Email`),
  ADD UNIQUE KEY `SoDienThoai` (`SoDienThoai`);

--
-- Indexes for table `sanpham`
--
ALTER TABLE `sanpham`
  ADD PRIMARY KEY (`ProductID`),
  ADD KEY `CategoryID` (`CategoryID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `chitietdonhang`
--
ALTER TABLE `chitietdonhang`
  MODIFY `OrderItemID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `chitietsanpham`
--
ALTER TABLE `chitietsanpham`
  MODIFY `DetailID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `danhmuc`
--
ALTER TABLE `danhmuc`
  MODIFY `CategoryID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `donhang`
--
ALTER TABLE `donhang`
  MODIFY `OrderID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `giohang`
--
ALTER TABLE `giohang`
  MODIFY `CartID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lichsuthanhtoan`
--
ALTER TABLE `lichsuthanhtoan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `lienhe`
--
ALTER TABLE `lienhe`
  MODIFY `ContactID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `nguoidung`
--
ALTER TABLE `nguoidung`
  MODIFY `UserID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `sanpham`
--
ALTER TABLE `sanpham`
  MODIFY `ProductID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `chitietdonhang`
--
ALTER TABLE `chitietdonhang`
  ADD CONSTRAINT `chitietdonhang_ibfk_1` FOREIGN KEY (`OrderID`) REFERENCES `donhang` (`OrderID`) ON DELETE CASCADE,
  ADD CONSTRAINT `chitietdonhang_ibfk_2` FOREIGN KEY (`DetailID`) REFERENCES `chitietsanpham` (`DetailID`);

--
-- Constraints for table `chitietsanpham`
--
ALTER TABLE `chitietsanpham`
  ADD CONSTRAINT `chitietsanpham_ibfk_1` FOREIGN KEY (`ProductID`) REFERENCES `sanpham` (`ProductID`) ON DELETE CASCADE;

--
-- Constraints for table `danhmuc`
--
ALTER TABLE `danhmuc`
  ADD CONSTRAINT `danhmuc_ibfk_1` FOREIGN KEY (`ParentCategoryID`) REFERENCES `danhmuc` (`CategoryID`) ON DELETE SET NULL;

--
-- Constraints for table `donhang`
--
ALTER TABLE `donhang`
  ADD CONSTRAINT `donhang_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `nguoidung` (`UserID`);

--
-- Constraints for table `giohang`
--
ALTER TABLE `giohang`
  ADD CONSTRAINT `giohang_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `nguoidung` (`UserID`) ON DELETE CASCADE,
  ADD CONSTRAINT `giohang_ibfk_2` FOREIGN KEY (`DetailID`) REFERENCES `chitietsanpham` (`DetailID`) ON DELETE CASCADE;

--
-- Constraints for table `sanpham`
--
ALTER TABLE `sanpham`
  ADD CONSTRAINT `sanpham_ibfk_1` FOREIGN KEY (`CategoryID`) REFERENCES `danhmuc` (`CategoryID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
