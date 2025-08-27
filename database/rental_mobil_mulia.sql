-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 19, 2025 at 06:07 AM
-- Server version: 10.4.22-MariaDB
-- PHP Version: 7.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `rental_mobil_mulia`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `UserName` varchar(100) NOT NULL,
  `Password` varchar(100) NOT NULL,
  `updationDate` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `UserName`, `Password`, `updationDate`) VALUES
(1, 'admin', '21232f297a57a5a743894a0e4a801fc3', '2018-03-28 23:34:07');

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `kode_booking` varchar(8) NOT NULL,
  `id_mobil` int(11) NOT NULL,
  `id_sopir` int(100) NOT NULL,
  `tgl_mulai` date NOT NULL,
  `tgl_selesai` date NOT NULL,
  `durasi` int(11) NOT NULL,
  `driver` int(11) NOT NULL,
  `nama_sopir` varchar(200) NOT NULL,
  `status` varchar(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `pickup` varchar(30) NOT NULL,
  `tgl_booking` date NOT NULL,
  `bukti_bayar` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `booking`
--

INSERT INTO `booking` (`kode_booking`, `id_mobil`, `id_sopir`, `tgl_mulai`, `tgl_selesai`, `durasi`, `driver`, `nama_sopir`, `status`, `email`, `pickup`, `tgl_booking`, `bukti_bayar`) VALUES
('CRX02763', 15, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX02956', 11, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Sudah Dibayar', 'faisnur2644@gmail.com', 'Ambil Sendiri', '2025-04-15', '15042025114538bukti tf.jpg'),
('CRX02963', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX03737', 24, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX05020', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX06266', 12, 0, '2025-01-08', '2025-01-17', 10, 4500000, '', 'Menunggu Pembayaran', 'faisnur2644@gmail.com', 'Ambil Sendiri', '2025-01-06', ''),
('CRX10320', 17, 0, '2024-11-01', '2024-11-02', 2, 900000, '', 'Sudah Dibayar', 'faisnur2644@gmail.com', 'Ambil Sendiri', '2024-10-29', '03112024135442tf2.jpg'),
('CRX12253', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX14906', 17, 0, '2025-01-20', '2025-01-21', 2, 900000, '', 'Menunggu Pembayaran', 'faisnur2644@gmail.com', 'Ambil Sendiri', '2025-01-06', ''),
('CRX15225', 12, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'faisnur2644@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX16001', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX18340', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX22517', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX22689', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX23709', 17, 0, '2025-01-20', '2025-01-21', 2, 900000, '', 'Menunggu Pembayaran', 'faisnur2644@gmail.com', 'Ambil Sendiri', '2025-01-06', ''),
('CRX26578', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX26908', 11, 0, '2025-01-08', '2025-01-16', 9, 4050000, '', 'Sudah Dibayar', 'faisnur2644@gmail.com', 'Ambil Sendiri', '2025-01-06', '06012025142824banner 2.jpg'),
('CRX28742', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX32678', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX34631', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX37611', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX54227', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX56358', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX60726', 16, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'faisnur2644@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX62979', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX66104', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Cancel', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX67086', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Cancel', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX68355', 11, 0, '2025-04-18', '2025-04-20', 3, 0, '', 'Menunggu Pembayaran', 'faisnur2644@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX69778', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Cancel', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX70195', 17, 0, '2025-01-20', '2025-01-21', 2, 900000, 'Wildan', 'Menunggu Pembayaran', 'faisnur2644@gmail.com', 'Ambil Sendiri', '2025-01-06', ''),
('CRX73380', 11, 0, '2025-03-01', '2025-03-06', 6, 2700000, 'ojan', 'Menunggu Konfirmasi', 'faisnur2644@gmail.com', 'Ambil Sendiri', '2025-01-06', '16042025144903bukti tf.jpg'),
('CRX84315', 10, 0, '2024-11-05', '2024-11-07', 3, 1350000, '', 'Cancel', 'faisnur2644@gmail.com', 'Ambil Sendiri', '2024-10-29', ''),
('CRX87639', 17, 0, '2025-01-11', '2025-01-12', 2, 900000, '', 'Menunggu Pembayaran', 'user@gmail.com', 'Ambil Sendiri', '2025-01-07', ''),
('CRX88331', 24, 0, '2025-01-10', '2025-01-10', 1, 450000, '', 'Menunggu Pembayaran', 'user@gmail.com', 'Ambil Sendiri', '2025-01-07', ''),
('CRX88645', 10, 0, '2024-11-11', '2024-11-12', 2, 900000, '', 'Menunggu Konfirmasi', 'faisnur2644@gmail.com', 'Ambil Sendiri', '2024-10-29', '03112024135242tf.png'),
('CRX89284', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX96938', 24, 0, '2025-04-19', '2025-04-20', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX97661', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', ''),
('CRX98204', 25, 0, '2025-04-16', '2025-04-17', 2, 0, '', 'Menunggu Pembayaran', 'paisnur03@gmail.com', 'Ambil Sendiri', '2025-04-15', '');

-- --------------------------------------------------------

--
-- Table structure for table `cek_booking`
--

CREATE TABLE `cek_booking` (
  `kode_booking` varchar(8) CHARACTER SET latin1 NOT NULL,
  `id_mobil` int(11) NOT NULL,
  `tgl_booking` varchar(10) CHARACTER SET latin1 NOT NULL,
  `status` varchar(20) CHARACTER SET latin1 NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `cek_booking`
--

INSERT INTO `cek_booking` (`kode_booking`, `id_mobil`, `tgl_booking`, `status`) VALUES
('CRX00000', 10, '2024-12-01', 'Menunggu Pembayaran'),
('CRX00000', 10, '2024-12-02', 'Menunggu Pembayaran'),
('CRX00000', 10, '2024-12-03', 'Menunggu Pembayaran'),
('CRX00000', 10, '2024-12-04', 'Menunggu Pembayaran'),
('CRX00000', 10, '2024-12-05', 'Menunggu Pembayaran'),
('CRX29408', 17, '2024-10-30', 'Menunggu Pembayaran'),
('CRX29408', 17, '2024-10-31', 'Menunggu Pembayaran'),
('CRX19532', 10, '2024-10-30', 'Menunggu Pembayaran'),
('CRX19532', 10, '2024-10-31', 'Menunggu Pembayaran'),
('CRX04327', 10, '2024-11-01', 'Menunggu Pembayaran'),
('CRX04327', 10, '2024-11-02', 'Menunggu Pembayaran'),
('CRX91452', 10, '2024-11-01', 'Menunggu Pembayaran'),
('CRX91452', 10, '2024-11-02', 'Menunggu Pembayaran'),
('CRX84315', 10, '2024-11-05', 'Cancel'),
('CRX84315', 10, '2024-11-06', 'Cancel'),
('CRX84315', 10, '2024-11-07', 'Cancel'),
('CRX10320', 17, '2024-11-01', 'Sudah Dibayar'),
('CRX10320', 17, '2024-11-02', 'Sudah Dibayar'),
('CRX88645', 10, '2024-11-11', 'Menunggu Konfirmasi'),
('CRX88645', 10, '2024-11-12', 'Menunggu Konfirmasi'),
('CRX31743', 10, '2024-11-29', 'Menunggu Pembayaran'),
('CRX31743', 10, '2024-11-30', 'Menunggu Pembayaran'),
('CRX31599', 16, '2024-11-03', 'Cancel'),
('CRX31599', 16, '2024-11-04', 'Cancel'),
('CRX43323', 10, '2025-01-08', 'Menunggu Pembayaran'),
('CRX43323', 10, '2025-01-09', 'Menunggu Pembayaran'),
('CRX43323', 10, '2025-01-10', 'Menunggu Pembayaran'),
('CRX43323', 10, '2025-01-11', 'Menunggu Pembayaran'),
('CRX26908', 11, '2025-01-08', 'Sudah Dibayar'),
('CRX26908', 11, '2025-01-09', 'Sudah Dibayar'),
('CRX26908', 11, '2025-01-10', 'Sudah Dibayar'),
('CRX26908', 11, '2025-01-11', 'Sudah Dibayar'),
('CRX26908', 11, '2025-01-12', 'Sudah Dibayar'),
('CRX26908', 11, '2025-01-13', 'Sudah Dibayar'),
('CRX26908', 11, '2025-01-14', 'Sudah Dibayar'),
('CRX26908', 11, '2025-01-15', 'Sudah Dibayar'),
('CRX26908', 11, '2025-01-16', 'Sudah Dibayar'),
('CRX89001', 10, '2025-01-16', 'Menunggu Pembayaran'),
('CRX89001', 10, '2025-01-17', 'Menunggu Pembayaran'),
('CRX89001', 10, '2025-01-18', 'Menunggu Pembayaran'),
('CRX89001', 10, '2025-01-19', 'Menunggu Pembayaran'),
('CRX89001', 10, '2025-01-20', 'Menunggu Pembayaran'),
('CRX89001', 10, '2025-01-21', 'Menunggu Pembayaran'),
('CRX89001', 10, '2025-01-22', 'Menunggu Pembayaran'),
('CRX06266', 12, '2025-01-08', 'Menunggu Pembayaran'),
('CRX06266', 12, '2025-01-09', 'Menunggu Pembayaran'),
('CRX06266', 12, '2025-01-10', 'Menunggu Pembayaran'),
('CRX06266', 12, '2025-01-11', 'Menunggu Pembayaran'),
('CRX06266', 12, '2025-01-12', 'Menunggu Pembayaran'),
('CRX06266', 12, '2025-01-13', 'Menunggu Pembayaran'),
('CRX06266', 12, '2025-01-14', 'Menunggu Pembayaran'),
('CRX06266', 12, '2025-01-15', 'Menunggu Pembayaran'),
('CRX06266', 12, '2025-01-16', 'Menunggu Pembayaran'),
('CRX06266', 12, '2025-01-17', 'Menunggu Pembayaran'),
('CRX32353', 17, '2025-01-20', 'Menunggu Pembayaran'),
('CRX32353', 17, '2025-01-21', 'Menunggu Pembayaran'),
('CRX14906', 17, '2025-01-20', 'Menunggu Pembayaran'),
('CRX14906', 17, '2025-01-21', 'Menunggu Pembayaran'),
('CRX23709', 17, '2025-01-20', 'Menunggu Pembayaran'),
('CRX23709', 17, '2025-01-21', 'Menunggu Pembayaran'),
('CRX70195', 17, '2025-01-20', 'Menunggu Pembayaran'),
('CRX70195', 17, '2025-01-21', 'Menunggu Pembayaran'),
('CRX73380', 11, '2025-03-01', 'Menunggu Pembayaran'),
('CRX73380', 11, '2025-03-02', 'Menunggu Pembayaran'),
('CRX73380', 11, '2025-03-03', 'Menunggu Pembayaran'),
('CRX73380', 11, '2025-03-04', 'Menunggu Pembayaran'),
('CRX73380', 11, '2025-03-05', 'Menunggu Pembayaran'),
('CRX73380', 11, '2025-03-06', 'Menunggu Pembayaran'),
('CRX51398', 18, '2025-01-08', 'Menunggu Pembayaran'),
('CRX51398', 18, '2025-01-09', 'Menunggu Pembayaran'),
('CRX87639', 17, '2025-01-11', 'Menunggu Pembayaran'),
('CRX87639', 17, '2025-01-12', 'Menunggu Pembayaran'),
('CRX88331', 24, '2025-01-10', 'Menunggu Pembayaran'),
('CRX02956', 11, '2025-04-16', 'Sudah Dibayar'),
('CRX02956', 11, '2025-04-17', 'Sudah Dibayar'),
('CRX68355', 11, '2025-04-18', 'Menunggu Pembayaran'),
('CRX68355', 11, '2025-04-19', 'Menunggu Pembayaran'),
('CRX68355', 11, '2025-04-20', 'Menunggu Pembayaran'),
('CRX15225', 12, '2025-04-16', 'Menunggu Pembayaran'),
('CRX15225', 12, '2025-04-17', 'Menunggu Pembayaran'),
('CRX03737', 24, '2025-04-16', 'Menunggu Pembayaran'),
('CRX03737', 24, '2025-04-17', 'Menunggu Pembayaran'),
('CRX96938', 24, '2025-04-19', 'Menunggu Pembayaran'),
('CRX96938', 24, '2025-04-20', 'Menunggu Pembayaran'),
('CRX22689', 25, '2025-04-16', 'Menunggu Pembayaran'),
('CRX22689', 25, '2025-04-17', 'Menunggu Pembayaran'),
('CRX05020', 25, '2025-04-16', 'Menunggu Pembayaran'),
('CRX05020', 25, '2025-04-17', 'Menunggu Pembayaran'),
('CRX34631', 25, '2025-04-16', 'Menunggu Pembayaran'),
('CRX34631', 25, '2025-04-17', 'Menunggu Pembayaran'),
('CRX26578', 25, '2025-04-16', 'Menunggu Pembayaran'),
('CRX26578', 25, '2025-04-17', 'Menunggu Pembayaran'),
('CRX18340', 25, '2025-04-16', 'Menunggu Pembayaran'),
('CRX18340', 25, '2025-04-17', 'Menunggu Pembayaran'),
('CRX97661', 25, '2025-04-16', 'Menunggu Pembayaran'),
('CRX97661', 25, '2025-04-17', 'Menunggu Pembayaran'),
('CRX69778', 25, '2025-04-16', 'Cancel'),
('CRX69778', 25, '2025-04-17', 'Cancel'),
('CRX66104', 25, '2025-04-16', 'Cancel'),
('CRX66104', 25, '2025-04-17', 'Cancel'),
('CRX56358', 25, '2025-04-16', 'Menunggu Pembayaran'),
('CRX56358', 25, '2025-04-17', 'Menunggu Pembayaran'),
('CRX54227', 25, '2025-04-16', 'Menunggu Pembayaran'),
('CRX54227', 25, '2025-04-17', 'Menunggu Pembayaran'),
('CRX16001', 25, '2025-04-16', 'Menunggu Pembayaran'),
('CRX16001', 25, '2025-04-17', 'Menunggu Pembayaran'),
('CRX62979', 25, '2025-04-16', 'Menunggu Pembayaran'),
('CRX62979', 25, '2025-04-17', 'Menunggu Pembayaran'),
('CRX28742', 25, '2025-04-16', 'Menunggu Pembayaran'),
('CRX28742', 25, '2025-04-17', 'Menunggu Pembayaran'),
('CRX02963', 25, '2025-04-16', 'Menunggu Pembayaran'),
('CRX02963', 25, '2025-04-17', 'Menunggu Pembayaran'),
('CRX67086', 25, '2025-04-16', 'Cancel'),
('CRX67086', 25, '2025-04-17', 'Cancel'),
('CRX12253', 25, '2025-04-16', 'Menunggu Pembayaran'),
('CRX12253', 25, '2025-04-17', 'Menunggu Pembayaran'),
('CRX22517', 25, '2025-04-16', 'Menunggu Pembayaran'),
('CRX22517', 25, '2025-04-17', 'Menunggu Pembayaran'),
('CRX32678', 25, '2025-04-16', 'Menunggu Pembayaran'),
('CRX32678', 25, '2025-04-17', 'Menunggu Pembayaran'),
('CRX89284', 25, '2025-04-16', 'Menunggu Pembayaran'),
('CRX89284', 25, '2025-04-17', 'Menunggu Pembayaran'),
('CRX98204', 25, '2025-04-16', 'Menunggu Pembayaran'),
('CRX98204', 25, '2025-04-17', 'Menunggu Pembayaran'),
('CRX37611', 25, '2025-04-16', 'Menunggu Pembayaran'),
('CRX37611', 25, '2025-04-17', 'Menunggu Pembayaran'),
('CRX02763', 15, '2025-04-16', 'Menunggu Pembayaran'),
('CRX02763', 15, '2025-04-17', 'Menunggu Pembayaran'),
('CRX60726', 16, '2025-04-16', 'Menunggu Pembayaran'),
('CRX60726', 16, '2025-04-17', 'Menunggu Pembayaran');

-- --------------------------------------------------------

--
-- Table structure for table `contactus`
--

CREATE TABLE `contactus` (
  `id_cu` int(11) NOT NULL,
  `nama_visit` varchar(100) DEFAULT NULL,
  `email_visit` varchar(120) DEFAULT NULL,
  `telp_visit` char(16) DEFAULT NULL,
  `pesan` longtext DEFAULT NULL,
  `tgl_posting` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `contactus`
--

INSERT INTO `contactus` (`id_cu`, `nama_visit`, `email_visit`, `telp_visit`, `pesan`, `tgl_posting`, `status`) VALUES
(3, 'ican ', 'muhammadihsan@gmail.com', '+62 857-8655-784', 'apakah mobil toyota hiace boleh tanpa sopir??', '2024-11-04 10:34:42', 1),
(4, 'nur pais', 'faisnur2644@gmail.com', '+62 896-8623-986', 'min untuk sewa lebih dari 1 mobil bisakah?', '2024-11-04 10:39:12', 1),
(5, 'nur pais', 'uzumakigibran@gmail.com', '+62 857-8655-784', 'pppp', '2025-01-06 14:47:36', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `contactusinfo`
--

CREATE TABLE `contactusinfo` (
  `id_info` int(11) NOT NULL,
  `alamat_kami` tinytext DEFAULT NULL,
  `email_kami` varchar(255) DEFAULT NULL,
  `telp_kami` char(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `contactusinfo`
--

INSERT INTO `contactusinfo` (`id_info`, `alamat_kami`, `email_kami`, `telp_kami`) VALUES
(1, 'Jln. Dr. Cipto Mangunkusumo 2,Gg. Jalak No. 2 Rt.06/02 Kaligangsa, Margadana, KotaTegal, Tegal, Central Java, 52147', 'muliarentcar@gmail.com', '08783938305');

-- --------------------------------------------------------

--
-- Table structure for table `merek`
--

CREATE TABLE `merek` (
  `id_merek` int(11) NOT NULL,
  `nama_merek` varchar(120) NOT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `merek`
--

INSERT INTO `merek` (`id_merek`, `nama_merek`, `CreationDate`, `UpdationDate`) VALUES
(15, 'Toyota', '2019-06-07 18:29:46', '2024-10-27 05:56:13'),
(16, 'Hyundai', '2024-10-27 06:00:06', NULL),
(37, 'Honda', '2025-01-07 02:18:22', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `mobil`
--

CREATE TABLE `mobil` (
  `id_mobil` int(11) NOT NULL,
  `nama_mobil` varchar(150) DEFAULT NULL,
  `id_merek` int(11) DEFAULT NULL,
  `nopol` varchar(20) NOT NULL,
  `deskripsi` longtext DEFAULT NULL,
  `harga` int(11) DEFAULT NULL,
  `bb` varchar(100) DEFAULT NULL,
  `tahun` int(6) DEFAULT NULL,
  `seating` int(11) DEFAULT NULL,
  `image1` varchar(120) DEFAULT NULL,
  `image2` varchar(120) DEFAULT NULL,
  `image3` varchar(120) DEFAULT NULL,
  `image4` varchar(120) DEFAULT NULL,
  `image5` varchar(120) DEFAULT NULL,
  `AirConditioner` int(11) DEFAULT NULL,
  `PowerDoorLocks` int(11) DEFAULT NULL,
  `AntiLockBrakingSystem` int(11) DEFAULT NULL,
  `BrakeAssist` int(11) DEFAULT NULL,
  `PowerSteering` int(11) DEFAULT NULL,
  `DriverAirbag` int(11) DEFAULT NULL,
  `PassengerAirbag` int(11) DEFAULT NULL,
  `PowerWindows` int(11) DEFAULT NULL,
  `CDPlayer` int(11) DEFAULT NULL,
  `CentralLocking` int(11) DEFAULT NULL,
  `CrashSensor` int(11) DEFAULT NULL,
  `LeatherSeats` int(11) DEFAULT NULL,
  `RegDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  `nomesin` varchar(100) NOT NULL,
  `norangka` varchar(100) NOT NULL,
  `warna` char(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `mobil`
--

INSERT INTO `mobil` (`id_mobil`, `nama_mobil`, `id_merek`, `nopol`, `deskripsi`, `harga`, `bb`, `tahun`, `seating`, `image1`, `image2`, `image3`, `image4`, `image5`, `AirConditioner`, `PowerDoorLocks`, `AntiLockBrakingSystem`, `BrakeAssist`, `PowerSteering`, `DriverAirbag`, `PassengerAirbag`, `PowerWindows`, `CDPlayer`, `CentralLocking`, `CrashSensor`, `LeatherSeats`, `RegDate`, `UpdationDate`, `nomesin`, `norangka`, `warna`) VALUES
(11, 'AvanzaVeloz', 15, 'G 1256 RX', 'Toyota Avanza Veloz 2021 adalah pilihan sempurna untuk perjalanan nyaman dan stylish. Dilengkapi dengan desain modern, kabin luas yang mampu menampung hingga 7 penumpang, serta fitur keamanan dan hiburan terkini, mobil ini ideal untuk perjalanan keluarga, bisnis, atau wisata. Mesin bertenaga namun tetap irit bahan bakar memastikan pengalaman berkendara yang menyenangkan di berbagai medan.\r\n\r\nSewa sekarang untuk perjalanan tanpa kompromi! ??', 400000, 'Bensin', 2021, 7, 'avanza veloz.png', '8.jpg', '9.jpg', '10.jpg', '11.png', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, '2019-06-07 18:27:37', '2025-01-07 15:33:45', 'BTA98ZL432K7', 'PLX876543BTA9', 'Hitam'),
(12, 'Calya', 15, 'G 7830 FX', 'Toyota Calya Manual 1.197 cc adalah mobil MPV yang menawarkan kenyamanan, efisiensi, dan kapasitas ruang yang luas. Dengan mesin 1.2L yang tangguh dan hemat bahan bakar, mobil ini cocok untuk perjalanan sehari-hari maupun liburan keluarga. Dilengkapi dengan fitur keselamatan standar dan kabin yang mampu menampung hingga 7 penumpang, Calya memberikan pengalaman berkendara yang praktis dan ekonomis.\r\n\r\nSewa Toyota Calya sekarang untuk perjalanan nyaman dan hemat biaya! ??', 350000, 'Bensin', 2012, 7, 'toyota calya.png', '12.jpg', '13.jpg', '14.jpg', '15.png', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, '2019-06-07 18:32:21', '2025-01-07 15:33:15', 'TRF30MU541N1', 'MNT6543211QRM', 'Hitam'),
(13, 'KijangInnovaZenix', 15, 'H 1158 GA', 'Toyota Kijang Innova Zenix 1.987 cc menggabungkan performa bertenaga, kenyamanan premium, dan teknologi modern. Dengan mesin 2.0L yang responsif, mobil ini menawarkan akselerasi halus dan efisiensi bahan bakar yang optimal. Kabin luas dengan kapasitas hingga 7 penumpang, dilengkapi dengan fitur canggih seperti sistem hiburan modern dan keamanan lengkap, menjadikan Kijang Innova Zenix pilihan ideal untuk perjalanan keluarga, bisnis, atau wisata.\r\n\r\nSewa sekarang untuk pengalaman berkendara terbaik dengan Toyota Kijang Innova Zenix! ??', 400000, 'Bensin', 2022, 7, 'toyota kijang zenix.png', '16.jpg', '17.jpg', '18.jpg', '19.png', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, '2024-10-27 08:31:35', '2025-01-07 15:28:45', 'ZXQ87PA301M5', 'RKA1287966NPL', 'Hitam'),
(15, 'KijangInnovaReborn', 15, 'G 7510 FX', 'Toyota Kijang Innova Reborn ini ditenagai dua pilihan mesin yaitu Bensin berkapasitas 1998 cc, serta Diesel 2393 cc. Kijang Innova tersedia dengan transmisi Manual. Toyota Kijang Innova Reborn adalah mobil MPV legendaris yang menawarkan kenyamanan, performa tangguh, dan desain elegan. Dengan kabin luas yang mampu menampung hingga 7 penumpang, mobil ini cocok untuk perjalanan keluarga maupun bisnis. Ditenagai mesin bertenaga dengan efisiensi bahan bakar yang optimal, serta dilengkapi fitur modern seperti sistem hiburan canggih dan keamanan lengkap, Innova Reborn memastikan pengalaman berkendara yang mewah dan menyenangkan.\r\n\r\nSewa Toyota Kijang Innova Reborn sekarang untuk perjalanan nyaman dan penuh gaya! ??', 400000, 'Bensin', 2015, 7, 'inova reborn.png', '20.jpg', '21.jpg', '21.jpg', '22.png', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, '2024-10-27 10:04:22', '2025-01-07 15:28:03', 'LKP56YW820R9', 'YWN3459084ZLK', 'Hitam'),
(16, 'Stargazer', 16, 'G 7830 FX', 'Hyundai Stargazer Automatic 1.497 cc adalah MPV modern dengan desain futuristik dan performa tangguh. Ditenagai mesin bensin 1.5L yang responsif dan efisien, Stargazer memberikan pengalaman berkendara yang nyaman dan hemat bahan bakar. Kabin luas dengan kapasitas hingga 7 penumpang, dilengkapi fitur canggih seperti layar infotainment modern, AC digital, dan sistem keselamatan mutakhir, menjadikannya pilihan ideal untuk perjalanan keluarga atau bisnis.\r\n\r\nSewa Hyundai Stargazer sekarang untuk kenyamanan maksimal dan teknologi terkini! ??\r\n\r\nSewa Hyundai Stargazer sekarang untuk kenyamanan maksimal dan teknologi terkini! ??', 600000, 'Bensin', 2022, 7, 'hyundai-removebg-preview.png', '20.jpg', '23.jpg', '23.jpg', '24.png', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, '2024-10-27 10:08:25', '2025-01-07 15:14:38', 'CVM41TD760B2', 'TDM9837462KRV', 'Hitam'),
(17, 'Hiace', 15, 'G 7149 ZP', 'Toyota Hiace Diesel adalah van andalan untuk kebutuhan perjalanan grup atau operasional bisnis. Tersedia dengan dua pilihan mesin diesel yang tangguh dan efisien, Hiace menawarkan performa bertenaga sekaligus hemat bahan bakar. Dengan kapasitas penumpang hingga 16 orang dan ruang kabin yang luas, mobil ini dirancang untuk kenyamanan maksimal. Fitur keselamatan lengkap dan suspensi yang stabil membuatnya ideal untuk perjalanan jarak dekat maupun jauh.\r\n\r\nSewa Toyota Hiace sekarang untuk pengalaman perjalanan grup yang nyaman dan praktis! ??', 750000, 'Diesel', 2020, 16, 'hiace premio.png', '25.jpg', '26.jpg', '27.jpg', '28.png', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, '2024-10-27 10:16:41', '2025-01-07 15:03:21', 'QR32XS951F4', 'SXP6754329QRT', 'Putih'),
(24, 'BrioLime', 37, 'G 1059 RE', 'Honda Brio tersedia dalam pilihan mesin Bensin. ditenagai mesin Bensin berkapasitas 1199 cc. Brio tersedia dengan transmisi Automatic. Honda Brio adalah city car stylish dengan performa handal dan efisiensi bahan bakar tinggi. Ditenagai mesin bensin responsif, mobil ini menawarkan pengalaman berkendara yang lincah dan nyaman, ideal untuk perjalanan di dalam kota maupun luar kota. Desain modern, kabin ergonomis dengan kapasitas hingga 5 penumpang, serta fitur hiburan dan keselamatan terkini menjadikan Honda Brio pilihan favorit untuk mobilitas sehari-hari.\r\nSewa Honda Brio sekarang untuk perjalanan praktis dan penuh gaya! ??', 400000, 'Bensin', 2022, 5, 'brio lime.png', '5.jpg', '3.jpg', '2.jpg', '4.png', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, '2025-01-07 02:21:44', '2025-01-07 15:07:36', 'MSJ20XY981A3', 'JKM2319087PLX', 'Kuning'),
(25, 'Brio', 37, 'G 1334 PE', 'Honda Brio tersedia dalam pilihan mesin Bensin. ditenagai mesin Bensin berkapasitas 1199 cc. Brio tersedia dengan transmisi Automatic. Honda Brio adalah city car stylish dengan performa handal dan efisiensi bahan bakar tinggi. Ditenagai mesin bensin responsif, mobil ini menawarkan pengalaman berkendara yang lincah dan nyaman, ideal untuk perjalanan di dalam kota maupun luar kota. Desain modern, kabin ergonomis dengan kapasitas hingga 5 penumpang, serta fitur hiburan dan keselamatan terkini menjadikan Honda Brio pilihan favorit untuk mobilitas sehari-hari.', 400000, 'Bensin', 2022, 5, 'honda brio.png', '5.jpg', '9.jpg', '2.jpg', '7.png', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, '2025-01-07 02:27:57', '2025-01-07 15:05:13', 'BTA98ZL432K7', 'PLX876543BTA9', 'Putih');

-- --------------------------------------------------------

--
-- Table structure for table `sopir`
--

CREATE TABLE `sopir` (
  `id_sopir` int(11) NOT NULL,
  `nama_sopir` varchar(100) NOT NULL,
  `alamat` text NOT NULL,
  `no_telepon` varchar(15) NOT NULL,
  `sim` varchar(20) NOT NULL,
  `masa_berlaku_sim` date NOT NULL,
  `status_sopir` enum('Tersedia','Sedang Bertugas','Tidak Aktif') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `sopir`
--

INSERT INTO `sopir` (`id_sopir`, `nama_sopir`, `alamat`, `no_telepon`, `sim`, `masa_berlaku_sim`, `status_sopir`) VALUES
(1, 'Wildan', 'Jl. Merdeka No. 123', '08123456789', 'A', '2028-12-01', 'Sedang Bertugas'),
(2, 'fais', 'Jl. Kebangsaan No. 45', '08198765432', 'A', '2026-01-12', 'Sedang Bertugas'),
(9, 'ojan', 'Jl Moh Toha', '082328834550', 'A', '2027-01-01', 'Tidak Aktif');

-- --------------------------------------------------------

--
-- Table structure for table `tblpages`
--

CREATE TABLE `tblpages` (
  `id` int(11) NOT NULL,
  `PageName` varchar(255) DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT '',
  `detail` longtext NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblpages`
--

INSERT INTO `tblpages` (`id`, `PageName`, `type`, `detail`) VALUES
(1, 'Terms and Conditions', 'terms', '																						<h2><font size=\"3\"><span class=\"purple\">Syarat</span> Ketentuan Penyewaan Mobil</font></h2><div><h4>\r\n	<span data-scayt_word=\"Persyaratan\" data-scaytid=\"1\">Persyaratan</span> Rental Mobil <span data-scayt_word=\"untuk\" data-scaytid=\"2\">untuk</span> <span data-scayt_word=\"Perusahaan\" data-scaytid=\"3\">Perusahaan</span></h4>\r\n<ul><li>\r\n		<span data-scayt_word=\"Fotokopi\" data-scaytid=\"4\">Fotokopi</span> <span data-scayt_word=\"SIUP\" data-scaytid=\"7\">SIUP</span> <span data-scayt_word=\"dan\" data-scaytid=\"8\">dan</span> <span data-scayt_word=\"NPWP\" data-scaytid=\"9\">NPWP</span>.</li><li>\r\n		<span data-scayt_word=\"Fotokopi\" data-scaytid=\"5\">Fotokopi</span> <span data-scayt_word=\"akte\" data-scaytid=\"10\">akte</span> <span data-scayt_word=\"pendirian\" data-scaytid=\"11\">pendirian</span> <span data-scayt_word=\"perusahaan\" data-scaytid=\"12\">perusahaan</span>.</li><li>\r\n		<span data-scayt_word=\"Fotokopi\" data-scaytid=\"6\">Fotokopi</span> <span data-scayt_word=\"Tanda\" data-scaytid=\"14\">Tanda</span> <span data-scayt_word=\"Daftar\" data-scaytid=\"15\">Daftar</span> <span data-scayt_word=\"perusahaan\" data-scaytid=\"13\">perusahaan</span>.</li><li>\r\n		<span data-scayt_word=\"Surat\" data-scaytid=\"20\">Surat</span> <span data-scayt_word=\"keterangan\" data-scaytid=\"22\">keterangan</span> <span data-scayt_word=\"domisili\" data-scaytid=\"23\">domisili</span> <span data-scayt_word=\"perusahaan\" data-scaytid=\"16\">perusahaan</span>.</li><li>\r\n		<span data-scayt_word=\"Surat\" data-scaytid=\"21\">Surat</span> <span data-scayt_word=\"pengesahan\" data-scaytid=\"25\">pengesahan</span> <span data-scayt_word=\"keputusan\" data-scaytid=\"26\">keputusan</span> <span data-scayt_word=\"menteri\" data-scaytid=\"27\">menteri</span> <span data-scayt_word=\"Hukum\" data-scaytid=\"28\">Hukum</span> <span data-scayt_word=\"dan\" data-scaytid=\"17\">dan</span> Ham</li><li>\r\n		<span data-scayt_word=\"Fotokopi\" data-scaytid=\"19\">Fotokopi</span> <span data-scayt_word=\"KTP\" data-scaytid=\"32\">KTP</span> <span data-scayt_word=\"direksi\" data-scaytid=\"33\">direksi</span>, <span data-scayt_word=\"dan\" data-scaytid=\"18\">dan</span> <span data-scayt_word=\"pejabat\" data-scaytid=\"34\">pejabat</span> yang <span data-scayt_word=\"bertanggung\" data-scaytid=\"35\">bertanggung</span> <span data-scayt_word=\"jawab\" data-scaytid=\"36\">jawab</span> <span data-scayt_word=\"terhadap\" data-scaytid=\"37\">terhadap</span> unit <span data-scayt_word=\"kendaraan\" data-scaytid=\"38\">kendaraan</span>.</li><li>\r\n		<span data-scayt_word=\"Surat\" data-scaytid=\"39\">Surat</span> <span data-scayt_word=\"kuasa\" data-scaytid=\"58\">kuasa</span> <span data-scayt_word=\"bila\" data-scaytid=\"59\">bila</span> <span data-scayt_word=\"bukan\" data-scaytid=\"60\">bukan</span> <span data-scayt_word=\"direktur\" data-scaytid=\"61\">direktur</span> <span data-scayt_word=\"perusahaan\" data-scaytid=\"40\">perusahaan</span> yang <span data-scayt_word=\"bertanggung\" data-scaytid=\"42\">bertanggung</span> <span data-scayt_word=\"jawab\" data-scaytid=\"43\">jawab</span>.</li><li>\r\n		<span data-scayt_word=\"Fotokopi\" data-scaytid=\"44\">Fotokopi</span> <span data-scayt_word=\"SIM\" data-scaytid=\"67\">SIM</span> <span data-scayt_word=\"pengemudi\" data-scaytid=\"68\">pengemudi</span>.</li><li>\r\n		Survey <span data-scayt_word=\"lokasi\" data-scaytid=\"69\">lokasi</span> <span data-scayt_word=\"domisili\" data-scaytid=\"45\">domisili</span> <span data-scayt_word=\"perusahaan\" data-scaytid=\"41\">perusahaan</span>.</li></ul>\r\n<h4>\r\n	<span data-scayt_word=\"Persyaratan\" data-scaytid=\"53\">Persyaratan</span> Rental Mobil <span data-scayt_word=\"untuk\" data-scaytid=\"54\">untuk</span> <span data-scayt_word=\"Perorangan\" data-scaytid=\"85\">Perorangan</span></h4>\r\n<ul><li>\r\n		<span data-scayt_word=\"Fotokopi\" data-scaytid=\"55\">Fotokopi</span> <span data-scayt_word=\"bukti\" data-scaytid=\"88\">bukti</span> <span data-scayt_word=\"kepemilikan\" data-scaytid=\"89\">kepemilikan</span> <span data-scayt_word=\"rumah\" data-scaytid=\"90\">rumah</span> <span data-scayt_word=\"atau\" data-scaytid=\"91\">atau</span> <span data-scayt_word=\"tempat\" data-scaytid=\"92\">tempat</span> <span data-scayt_word=\"tinggal\" data-scaytid=\"93\">tinggal</span>.</li><li>\r\n		<span data-scayt_word=\"Fotokopi\" data-scaytid=\"56\">Fotokopi</span> <span data-scayt_word=\"PBB\" data-scaytid=\"94\">PBB</span>.</li><li>\r\n		<span data-scayt_word=\"Fotokopi\" data-scaytid=\"75\">Fotokopi</span> <span data-scayt_word=\"NPWP\" data-scaytid=\"79\">NPWP</span>.</li><li>\r\n		<span data-scayt_word=\"Fotokopi\" data-scaytid=\"76\">Fotokopi</span> <span data-scayt_word=\"KTP\" data-scaytid=\"80\">KTP</span> <span data-scayt_word=\"atau\" data-scaytid=\"101\">atau</span> <span data-scayt_word=\"KITAS\" data-scaytid=\"126\">KITAS</span> (<span data-scayt_word=\"pemohon\" data-scaytid=\"127\">pemohon</span> <span data-scayt_word=\"dan\" data-scaytid=\"81\">dan</span> <span data-scayt_word=\"penjamin\" data-scaytid=\"129\">penjamin</span>).</li><li>\r\n		<span data-scayt_word=\"Fotokopi\" data-scaytid=\"77\"><span data-scayt_word=\"Foto\" data-scaytid=\"436\">Foto</span>kopi</span> <span data-scayt_word=\"KK\" data-scaytid=\"130\">KK</span> (<span data-scayt_word=\"Kartu\" data-scaytid=\"131\">Kartu</span> <span data-scayt_word=\"Keluarga\" data-scaytid=\"132\">Keluarga</span>).</li><li>\r\n		<span data-scayt_word=\"Fotokopi\" data-scaytid=\"78\">Fotokopi</span> <span data-scayt_word=\"Pasport\" data-scaytid=\"133\">Pasport</span>.</li><li>\r\n		<span data-scayt_word=\"Foto\" data-scaytid=\"134\">Foto</span> <span data-scayt_word=\"kopi\" data-scaytid=\"135\">kopi</span> <span data-scayt_word=\"SIM\" data-scaytid=\"82\">SIM</span>.</li><li>\r\n		<span data-scayt_word=\"Foto\" data-scaytid=\"137\">Foto</span> <span data-scayt_word=\"kopi\" data-scaytid=\"138\">kopi</span> ID Card <span data-scayt_word=\"tempat\" data-scaytid=\"113\">tempat</span> <span data-scayt_word=\"bekerja\" data-scaytid=\"164\">bekerja</span>.</li><li>\r\n		<span data-scayt_word=\"Kartu\" data-scaytid=\"141\">Kartu</span> <span data-scayt_word=\"nama\" data-scaytid=\"166\">nama</span>.</li><li>\r\n		Tim surveyor <span data-scayt_word=\"kami\" data-scaytid=\"167\">kami</span> survey <span data-scayt_word=\"lokasi\" data-scaytid=\"115\">lokasi</span> <span data-scayt_word=\"alamat\" data-scaytid=\"169\">alamat</span> <span data-scayt_word=\"dan\" data-scaytid=\"116\">dan</span> <span data-scayt_word=\"tempat\" data-scaytid=\"114\">tempat</span> <span data-scayt_word=\"tinggal\" data-scaytid=\"117\">tinggal</span> <span data-scayt_word=\"penyewa\" data-scaytid=\"172\">penyewa</span>.</li><li>\r\n		<span data-scayt_word=\"Memiliki\" data-scaytid=\"173\">Memiliki</span> <span data-scayt_word=\"penjamin\" data-scaytid=\"145\">penjamin</span> (<span data-scayt_word=\"bila\" data-scaytid=\"118\">bila</span> <span data-scayt_word=\"diperlukan\" data-scaytid=\"176\">diperlukan</span>).</li><li>\r\n		<span data-scayt_word=\"ketersediaan\" data-scaytid=\"188\">ketersediaan</span> <span data-scayt_word=\"lahan\" data-scaytid=\"189\">lahan</span> <span data-scayt_word=\"parkir\" data-scaytid=\"190\">parkir</span> yang <span data-scayt_word=\"layak\" data-scaytid=\"191\">layak</span> <span data-scayt_word=\"dan\" data-scaytid=\"157\">dan</span> <span data-scayt_word=\"aman\" data-scaytid=\"193\">aman</span>.</li></ul>\r\n<div style=\"padding:15px; background:#efefef\">\r\n	<h4>\r\n		Note</h4>\r\n	<ul><li>\r\n			<span data-scayt_word=\"Prosedur\" data-scaytid=\"194\">Prosedur</span> survey <span data-scayt_word=\"kami\" data-scaytid=\"178\">kami</span> <span data-scayt_word=\"harus\" data-scaytid=\"196\">harus</span> <span data-scayt_word=\"dilakukan\" data-scaytid=\"197\">dilakukan</span> minimal 1 <span data-scayt_word=\"hari\" data-scaytid=\"198\">hari</span> <span data-scayt_word=\"sebelum\" data-scaytid=\"200\">sebelum</span> <span data-scayt_word=\"hari\" data-scaytid=\"199\">hari</span> H. (<span data-scayt_word=\"Perusahaan\" data-scaytid=\"158\">Perusahaan</span> <span data-scayt_word=\"memerlukan\" data-scaytid=\"202\">memerlukan</span> <span data-scayt_word=\"waktu\" data-scaytid=\"203\">waktu</span> <span data-scayt_word=\"untuk\" data-scaytid=\"159\">untuk</span> <span data-scayt_word=\"pengecekan\" data-scaytid=\"205\">pengecekan</span> <span data-scayt_word=\"legalitas\" data-scaytid=\"206\">legalitas</span>/<span data-scayt_word=\"keaslian\" data-scaytid=\"207\">keaslian</span> data customer).</li><li>\r\n			Customer <span data-scayt_word=\"wajib\" data-scaytid=\"208\">wajib</span> <span data-scayt_word=\"Membayar\" data-scaytid=\"209\">Membayar</span> <span data-scayt_word=\"uang\" data-scaytid=\"210\">uang</span> deposit <span data-scayt_word=\"sebagai\" data-scaytid=\"211\">sebagai</span> <span data-scayt_word=\"jaminan\" data-scaytid=\"212\">jaminan</span> <span data-scayt_word=\"asuransi\" data-scaytid=\"213\">asuransi</span> (<span data-scayt_word=\"dikembalikan\" data-scaytid=\"214\">dikembalikan</span> <span data-scayt_word=\"di\" data-scaytid=\"215\">di</span> <span data-scayt_word=\"masa\" data-scaytid=\"216\">masa</span> <span data-scayt_word=\"akhir\" data-scaytid=\"217\">akhir</span> <span data-scayt_word=\"sewa\" data-scaytid=\"218\">sewa</span>).</li><li>\r\n			<span data-scayt_word=\"Kendaraan\" data-scaytid=\"289\">Kendaraan</span> <span data-scayt_word=\"hanya\" data-scaytid=\"290\">hanya</span> <span data-scayt_word=\"dapat\" data-scaytid=\"291\">dapat</span> <span data-scayt_word=\"dikemudikan\" data-scaytid=\"292\">dikemudikan</span> <span data-scayt_word=\"oleh\" data-scaytid=\"293\">oleh</span> <span data-scayt_word=\"orang\" data-scaytid=\"294\">orang</span> yang <span data-scayt_word=\"memiliki\" data-scaytid=\"295\">memiliki</span> <span data-scayt_word=\"SIM\" data-scaytid=\"185\">SIM</span> <span data-scayt_word=\"nasional\" data-scaytid=\"298\">nasional</span> <span data-scayt_word=\"indonesia\" data-scaytid=\"299\">indonesia</span> <span data-scayt_word=\"atau\" data-scaytid=\"187\">atau</span> <span data-scayt_word=\"SIM\" data-scaytid=\"186\">SIM</span> <span data-scayt_word=\"internasional\" data-scaytid=\"301\">internasional</span>.</li><li>\r\n			<span data-scayt_word=\"Semua\" data-scaytid=\"302\">Semua</span> data yang <span data-scayt_word=\"di\" data-scaytid=\"253\">di</span> <span data-scayt_word=\"sertakan\" data-scaytid=\"305\">sertakan</span> <span data-scayt_word=\"berupa\" data-scaytid=\"306\">berupa</span> <span data-scayt_word=\"foto\" data-scaytid=\"307\">foto</span> <span data-scayt_word=\"kopi\" data-scaytid=\"255\">kopi</span>. <span data-scayt_word=\"Penyewa\" data-scaytid=\"309\">Penyewa</span> <span data-scayt_word=\"wajib\" data-scaytid=\"256\">wajib</span> <span data-scayt_word=\"menunjukan\" data-scaytid=\"311\">menunjukan</span> <span data-scayt_word=\"dokumen\" data-scaytid=\"312\">dokumen</span> <span data-scayt_word=\"asli\" data-scaytid=\"314\">asli</span> <span data-scayt_word=\"kepada\" data-scaytid=\"315\">kepada</span> surveyor <span data-scayt_word=\"ketika\" data-scaytid=\"316\">ketika</span> <span data-scayt_word=\"di\" data-scaytid=\"254\">di</span> survey. <span data-scayt_word=\"Guna\" data-scaytid=\"317\">Guna</span> <span data-scayt_word=\"mencocokan\" data-scaytid=\"318\">mencocokan</span> <span data-scayt_word=\"keaslian\" data-scaytid=\"257\">keaslian</span> <span data-scayt_word=\"dokumen\" data-scaytid=\"313\">dokumen</span> <span data-scayt_word=\"dengan\" data-scaytid=\"320\">dengan</span> <span data-scayt_word=\"fotokopi\" data-scaytid=\"321\">fotokopi</span> yang <span data-scayt_word=\"diberikan\" data-scaytid=\"322\">diberikan</span>.</li><li>\r\n			<span data-scayt_word=\"Dilarang\" data-scaytid=\"920\">Dilarang</span> <span data-scayt_word=\"meninggalkan\" data-scaytid=\"921\">meninggalkan</span> <span data-scayt_word=\"STNK\" data-scaytid=\"922\">STNK</span>, <span data-scayt_word=\"kunci\" data-scaytid=\"923\">kunci</span> <span data-scayt_word=\"kontak\" data-scaytid=\"924\">kontak</span> <span data-scayt_word=\"dan\" data-scaytid=\"512\">dan</span> <span data-scayt_word=\"karcis\" data-scaytid=\"926\">karcis</span> <span data-scayt_word=\"parkir\" data-scaytid=\"513\">parkir</span> <span data-scayt_word=\"di\" data-scaytid=\"503\">di</span> <span data-scayt_word=\"dalam\" data-scaytid=\"929\">dalam</span> <span data-scayt_word=\"kendaraan\" data-scaytid=\"515\">kendaraan</span> yang <span data-scayt_word=\"sedang\" data-scaytid=\"932\">sedang</span> <span data-scayt_word=\"di\" data-scaytid=\"504\">di</span> <span data-scayt_word=\"parkir\" data-scaytid=\"514\">parkir</span>.</li><li>\r\n			<span data-scayt_word=\"Penggantian\" data-scaytid=\"933\">Penggantian</span> <span data-scayt_word=\"kendaraan\" data-scaytid=\"516\">kendaraan</span> <span data-scayt_word=\"tidak\" data-scaytid=\"934\">tidak</span> <span data-scayt_word=\"berlaku\" data-scaytid=\"935\">berlaku</span> <span data-scayt_word=\"jika\" data-scaytid=\"936\">jika</span> <span data-scayt_word=\"kerusakan\" data-scaytid=\"937\">kerusakan</span>/<span data-scayt_word=\"kecelakaan\" data-scaytid=\"938\">kecelakaan</span> <span data-scayt_word=\"diakibatkan\" data-scaytid=\"939\">diakibatkan</span> <span data-scayt_word=\"kelalaian\" data-scaytid=\"940\">kelalaian</span> <span data-scayt_word=\"penyewa\" data-scaytid=\"517\">penyewa</span>.</li><li>\r\n			<span id=\"result_box\" lang=\"id\"><span class=\"hps\"><span data-scayt_word=\"Penyewa\" data-scaytid=\"518\">Penyewa</span></span> <span class=\"hps\"><span data-scayt_word=\"dan\" data-scaytid=\"537\">dan</span></span> <span class=\"hps\">driver <span data-scayt_word=\"tambahan\" data-scaytid=\"609\">tambahan</span></span> <span class=\"hps\"><span data-scayt_word=\"harus\" data-scaytid=\"538\">harus</span> <span data-scayt_word=\"memiliki\" data-scaytid=\"539\">memiliki</span> <span data-scayt_word=\"usia\" data-scaytid=\"612\">usia</span> <span data-scayt_word=\"antara\" data-scaytid=\"613\">antara</span></span> <span class=\"hps\">21</span> <span data-scayt_word=\"hingga\" data-scaytid=\"614\">hingga</span> <span class=\"hps\">65 <span data-scayt_word=\"tahun\" data-scaytid=\"615\">tahun</span></span> <span class=\"hps\"><span data-scayt_word=\"untuk\" data-scaytid=\"540\">untuk</span> normal</span> <span class=\"hps\"><span data-scayt_word=\"kendaraan\" data-scaytid=\"541\">kendaraan</span></span> <span class=\"hps\"><span data-scayt_word=\"kategori\" data-scaytid=\"618\">kategori</span></span> <span class=\"hps\"><span data-scayt_word=\"mobil\" data-scaytid=\"619\">mobil</span> <span data-scayt_word=\"standar\" data-scaytid=\"620\">standar</span></span> <span class=\"hps\"><span data-scayt_word=\"dan\" data-scaytid=\"565\">dan</span></span> <span class=\"hps\">berusia</span> <span class=\"hps\">25</span> <span data-scayt_word=\"hingga\" data-scaytid=\"622\">hingga</span><span class=\"hps\"> 65</span> <span class=\"hps\"><span data-scayt_word=\"tahun\" data-scaytid=\"623\">tahun</span></span> <span class=\"hps\"><span data-scayt_word=\"untuk\" data-scaytid=\"566\">untuk</span></span> <span class=\"hps\"><span data-scayt_word=\"kategori\" data-scaytid=\"626\">kategori</span></span> <span class=\"hps\"><span data-scayt_word=\"mobil\" data-scaytid=\"627\">mobil</span> mewah.</span> </span></li><li>\r\n			<span data-scayt_word=\"Penyewaan\" data-scaytid=\"568\">Penyewaan</span> <span data-scayt_word=\"tanpa\" data-scaytid=\"569\">tanpa</span> <span data-scayt_word=\"supir\" data-scaytid=\"570\">supir</span> <span data-scayt_word=\"diwajibkan\" data-scaytid=\"571\">diwajibkan</span> <span data-scayt_word=\"untuk\" data-scaytid=\"323\">untuk</span> <span data-scayt_word=\"memonitor\" data-scaytid=\"572\">memonitor</span> <span data-scayt_word=\"perawatan\" data-scaytid=\"573\">perawatan</span> <span data-scayt_word=\"kendaraan\" data-scaytid=\"324\">kendaraan</span>.</li><li>\r\n			<span data-scayt_word=\"Hasil\" data-scaytid=\"797\">Hasil</span> survey <span data-scayt_word=\"adalah\" data-scaytid=\"798\">adalah</span> <span data-scayt_word=\"murni\" data-scaytid=\"799\">murni</span> data <span data-scayt_word=\"independen\" data-scaytid=\"800\">independen</span> <span data-scayt_word=\"dari\" data-scaytid=\"801\">dari</span> <span data-scayt_word=\"perusahaan\" data-scaytid=\"779\">perusahaan</span> <span data-scayt_word=\"kami\" data-scaytid=\"781\">kami</span>, <span data-scayt_word=\"jika\" data-scaytid=\"782\">jika</span> <span data-scayt_word=\"terjadi\" data-scaytid=\"806\">terjadi</span> <span data-scayt_word=\"penolakan\" data-scaytid=\"807\">penolakan</span> <span data-scayt_word=\"hasil\" data-scaytid=\"808\">hasil</span> survey, <span data-scayt_word=\"maka\" data-scaytid=\"810\">maka</span> <span data-scayt_word=\"perusahaan\" data-scaytid=\"780\">perusahaan</span> <span data-scayt_word=\"tidak\" data-scaytid=\"783\">tidak</span> <span data-scayt_word=\"akan\" data-scaytid=\"812\">akan</span> <span data-scayt_word=\"memberikan\" data-scaytid=\"813\">memberikan</span> <span data-scayt_word=\"informasi\" data-scaytid=\"814\">informasi</span> <span data-scayt_word=\"apapun\" data-scaytid=\"815\">apapun</span> <span data-scayt_word=\"kepada\" data-scaytid=\"784\">kepada</span> customer <span data-scayt_word=\"mengenai\" data-scaytid=\"817\">mengenai</span> <span data-scayt_word=\"hasil\" data-scaytid=\"809\">hasil</span> <span data-scayt_word=\"analisa\" data-scaytid=\"818\">analisa</span> survey</li></ul>\r\n</div>\r\n<p>&nbsp;\r\n	<br></p></div><p align=\"justify\"><br></p>																						'),
(5, 'Rekening', 'rekening', '																																	123456789 Bank BRI a/n Wildan\r\n'),
(0, 'Driver', 'driver', '450000'),
(2, 'Privacy Policy', 'privacy', '<span style=\"color: rgb(0, 0, 0); font-family: &quot;Open Sans&quot;, Arial, sans-serif; font-size: 14px; text-align: justify;\">At vero eos et accusamus et iusto odio dignissimos ducimus qui blanditiis praesentium voluptatum deleniti atque corrupti quos dolores et quas molestias excepturi sint occaecati cupiditate non provident, similique sunt in culpa qui officia deserunt mollitia animi, id est laborum et dolorum fuga. Et harum quidem rerum facilis est et expedita distinctio. Nam libero tempore, cum soluta nobis est eligendi optio cumque nihil impedit quo minus id quod maxime placeat facere possimus, omnis voluptas assumenda est, omnis dolor repellendus. Temporibus autem quibusdam et aut officiis debitis aut rerum necessitatibus saepe eveniet ut et voluptates repudiandae sint et molestiae non recusandae. Itaque earum rerum hic tenetur a sapiente delectus, ut aut reiciendis voluptatibus maiores alias consequatur aut perferendis doloribus asperiores repellat</span>'),
(3, 'Tentang Kami', 'aboutus', '											<p>&nbsp; &nbsp;Mulia RentCar adalah perusahaan penyewaan mobil terpercaya yang melayani kebutuhan transportasi Anda dengan profesionalisme dan kenyamanan. Kami menyediakan berbagai pilihan kendaraan berkualitas, mulai dari mobil keluarga hingga kendaraan mewah, yang siap menemani perjalanan Anda, baik untuk keperluan pribadi, bisnis, maupun wisata.</p><p>&nbsp; &nbsp;Dengan pengalaman dan dedikasi tinggi, kami berkomitmen untuk memberikan layanan terbaik kepada setiap pelanggan. Mulia RentCar selalu memastikan setiap kendaraan dalam kondisi prima melalui perawatan rutin, sehingga Anda dapat menikmati perjalanan dengan aman dan nyaman.</p>											'),
(11, 'FAQs', 'faqs', '																																	<div style=\"text-align: justify;\"><p><strong>Q: Bagaimana cara menyewa mobil di Mulia RentCar?</strong><br><strong>A:</strong> Pertama, Anda perlu mendaftar sebagai pengguna melalui menu registrasi yang telah kami sediakan di website atau aplikasi Mulia RentCar. Setelah mendaftar, Anda dapat memilih kendaraan yang diinginkan, mengisi data penyewaan, dan melakukan konfirmasi pemesanan.</p><p><strong>Q: Apa saja syarat untuk menyewa mobil di Mulia RentCar?</strong><br><strong>A:</strong> Beberapa syarat yang diperlukan untuk menyewa mobil adalah:</p><ol><li>Memiliki identitas resmi seperti KTP/SIM.</li><li>Menyediakan fotokopi SIM yang masih berlaku.</li><li>Menyetujui dan menandatangani perjanjian sewa.</li></ol><p><strong>Q: Apakah bisa menyewa mobil dengan supir?</strong><br><strong>A:</strong> Tentu saja! Kami menyediakan layanan sewa mobil dengan supir profesional yang siap membantu Anda selama perjalanan.</p><p><strong>Q: Apakah ada batasan durasi penyewaan?</strong><br><strong>A:</strong> Mulia RentCar menyediakan berbagai opsi penyewaan, mulai dari harian, mingguan, hingga bulanan, yang dapat disesuaikan dengan kebutuhan Anda.</p><p><strong>Q: Bagaimana proses pengambilan dan pengembalian mobil?</strong><br><strong>A:</strong> Mobil dapat diambil langsung di lokasi kami atau dikirim ke alamat Anda sesuai kesepakatan. Pengembalian mobil juga dilakukan sesuai dengan waktu dan tempat yang telah disepakati.</p><p><strong>Q: Apa yang harus dilakukan jika terjadi kerusakan atau kecelakaan selama penyewaan?</strong><br><strong>A:</strong> Jika terjadi kerusakan atau kecelakaan, segera hubungi tim kami melalui nomor layanan pelanggan yang tersedia. Kami akan memberikan panduan dan bantuan yang diperlukan.</p><p><strong>Q: Apakah ada jaminan keamanan untuk kendaraan yang disewa?</strong><br><strong>A:</strong> Semua kendaraan kami diasuransikan, sehingga Anda dapat merasa lebih tenang selama perjalanan.</p><p>Jika Anda memiliki pertanyaan lain, jangan ragu untuk menghubungi layanan pelanggan kami. <strong>Mulia RentCar</strong> siap melayani Anda!</p></div>																																	');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `nama_user` varchar(120) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `telp` char(11) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `ktp` varchar(120) NOT NULL,
  `kk` varchar(120) NOT NULL,
  `RegDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `nama_user`, `email`, `password`, `telp`, `alamat`, `ktp`, `kk`, `RegDate`, `UpdationDate`) VALUES
(10, 'fais nur', 'faisnur2644@gmail.com', '202cb962ac59075b964b07152d234b70', '08968623986', 'Jl.Moh Toha GG MANYAR', '24102024102527fotoktp.jpeg', '24102024102527fotokk.jpg', '2024-10-24 08:25:27', '2024-11-10 05:54:25'),
(12, 'Muhammad Ihsan', 'fais123@gmail.com', 'ea1e2b66eb6f4d6a8c6d8555e1b46cea', '08521505572', 'Jl.Moh Toha GG MANYAR', '29102024103647fotoktp.jpeg', '29102024103647fotokk.jpg', '2024-10-29 09:36:47', NULL),
(13, 'user', 'user@gmail.com', '202cb962ac59075b964b07152d234b70', '012345678', 'Semarang', '07012025025617banner 2.jpg', '07012025025617banner 2.jpg', '2025-01-07 01:56:17', NULL),
(14, 'pais', 'paisnur03@gmail.com', '910429d3b25673b6d2c0dab3ab3f60c9', '08521505572', 'Jl.Moh Toha GG MANYAR', '15042025072401fotoktp.jpeg', '15042025072401fotokk.jpg', '2025-04-15 05:24:01', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`kode_booking`),
  ADD KEY `id_sopir` (`id_sopir`);

--
-- Indexes for table `contactus`
--
ALTER TABLE `contactus`
  ADD PRIMARY KEY (`id_cu`);

--
-- Indexes for table `contactusinfo`
--
ALTER TABLE `contactusinfo`
  ADD PRIMARY KEY (`id_info`);

--
-- Indexes for table `merek`
--
ALTER TABLE `merek`
  ADD PRIMARY KEY (`id_merek`);

--
-- Indexes for table `mobil`
--
ALTER TABLE `mobil`
  ADD PRIMARY KEY (`id_mobil`);

--
-- Indexes for table `sopir`
--
ALTER TABLE `sopir`
  ADD PRIMARY KEY (`id_sopir`),
  ADD KEY `id_sopir` (`id_sopir`);

--
-- Indexes for table `tblpages`
--
ALTER TABLE `tblpages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `contactus`
--
ALTER TABLE `contactus`
  MODIFY `id_cu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `contactusinfo`
--
ALTER TABLE `contactusinfo`
  MODIFY `id_info` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `merek`
--
ALTER TABLE `merek`
  MODIFY `id_merek` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `mobil`
--
ALTER TABLE `mobil`
  MODIFY `id_mobil` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `sopir`
--
ALTER TABLE `sopir`
  MODIFY `id_sopir` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `tblpages`
--
ALTER TABLE `tblpages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
