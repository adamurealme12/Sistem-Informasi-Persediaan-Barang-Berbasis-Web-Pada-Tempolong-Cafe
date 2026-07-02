-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 02, 2026 at 05:46 PM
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
-- Database: `cafestokdb2`
--

-- --------------------------------------------------------

--
-- Table structure for table `aturan_stok`
--

CREATE TABLE `aturan_stok` (
  `id_aturan` int(11) NOT NULL,
  `id_barang` int(11) DEFAULT NULL,
  `id_lokasi` int(11) DEFAULT NULL,
  `stok_minimum` int(11) DEFAULT NULL,
  `stok_alert` int(11) DEFAULT NULL,
  `stok_maksimum` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `aturan_stok`
--

INSERT INTO `aturan_stok` (`id_aturan`, `id_barang`, `id_lokasi`, `stok_minimum`, `stok_alert`, `stok_maksimum`) VALUES
(1, 2, 1, 20, 40, 100),
(2, 2, 2, 5, 10, 20),
(3, 1, 1, 20, 40, 90),
(4, 1, 2, 5, 10, 20),
(5, 3, 1, 10, 30, 100),
(6, 3, 2, 5, 8, 20),
(7, 4, 1, 20, 35, 100),
(8, 4, 2, 5, 10, 20),
(9, 5, 1, 20, 50, 100),
(11, 6, 1, 10, 30, 90),
(12, 6, 2, 5, 7, 20),
(13, 7, 1, 10, 30, 50),
(14, 7, 2, 3, 7, 15),
(15, 8, 1, 10, 50, 90),
(17, 9, 1, 10, 20, 50),
(19, 10, 1, 10, 25, 50),
(20, 10, 2, 2, 5, 10),
(21, 11, 1, 10, 25, 50),
(22, 11, 2, 2, 5, 10),
(25, 8, 2, 1, 2, 3),
(26, 9, 2, 2, 3, 5),
(27, 5, 2, 2, 4, 5),
(30, 14, 1, 5, 15, 30),
(31, 14, 2, 1, 2, 3);

-- --------------------------------------------------------

--
-- Table structure for table `barang`
--

CREATE TABLE `barang` (
  `id_barang` int(11) NOT NULL,
  `nama_barang` varchar(100) NOT NULL,
  `satuan` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `barang`
--

INSERT INTO `barang` (`id_barang`, `nama_barang`, `satuan`) VALUES
(1, 'kopi', 'pcs'),
(2, 'susu', 'pcs'),
(3, 'sumpit', 'pcs'),
(4, 'kopi A', 'pcs'),
(5, 'susu a', 'pcs'),
(6, 'aqua', 'botol'),
(7, 'sumpit b', 'pcs'),
(8, 'tisue', 'pcs'),
(9, 'tes', 'kg'),
(10, 'kertash', 'pcs'),
(11, 'barang1', 'kg'),
(14, 'tepung', 'kg'),
(15, 'susu z', 'bks');

-- --------------------------------------------------------

--
-- Table structure for table `barang_keluar`
--

CREATE TABLE `barang_keluar` (
  `id_keluar` int(11) NOT NULL,
  `tanggal` date DEFAULT NULL,
  `id_request` int(11) DEFAULT NULL,
  `id_user` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `barang_keluar`
--

INSERT INTO `barang_keluar` (`id_keluar`, `tanggal`, `id_request`, `id_user`) VALUES
(1, '2026-04-03', 1, 2),
(2, '2026-04-03', 2, 2),
(3, '2026-04-04', 3, 2),
(4, '2026-04-04', 4, 2),
(5, '2026-04-04', 5, 2),
(6, '2026-04-04', 6, 2),
(7, '2026-04-04', 7, 2),
(8, '2026-04-04', 8, 2),
(9, '2026-04-04', 9, 2),
(10, '2026-04-04', 10, 2),
(11, '2026-04-04', 11, 2),
(12, '2026-04-04', 12, 2),
(13, '2026-04-04', 13, 2),
(14, '2026-04-06', 14, 2),
(15, '2026-04-06', 15, 2),
(16, '2026-04-06', 16, 2),
(17, '2026-04-06', 18, 2),
(18, '2026-04-07', 19, 2),
(19, '2026-04-08', 20, 2),
(20, '2026-04-08', 21, 2),
(21, '2026-04-08', 22, 2),
(22, '2026-04-08', 23, 2),
(23, '2026-04-08', 24, 2),
(24, '2026-04-08', 25, 2),
(25, '2026-04-08', 26, 2),
(26, '2026-04-08', 28, 2),
(27, '2026-04-08', 27, 2),
(28, '2026-04-09', 29, 2),
(29, '2026-04-09', 30, 2),
(30, '2026-04-09', 31, 2),
(31, '2026-04-09', 32, 2);

-- --------------------------------------------------------

--
-- Table structure for table `barang_masuk`
--

CREATE TABLE `barang_masuk` (
  `id_masuk` int(11) NOT NULL,
  `tanggal` date DEFAULT NULL,
  `id_pemasok` int(11) DEFAULT NULL,
  `id_user` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `barang_masuk`
--

INSERT INTO `barang_masuk` (`id_masuk`, `tanggal`, `id_pemasok`, `id_user`) VALUES
(1, '2026-04-03', 1, 2),
(2, '2026-04-03', 1, 2),
(3, '2026-04-03', 1, 2),
(4, '2026-04-04', 1, 2),
(5, '2026-04-04', 1, 2),
(6, '2026-04-04', 1, 2),
(7, '2026-04-04', 1, 2),
(8, '2026-04-04', 1, 2),
(9, '2026-04-04', 1, 2),
(10, '2026-04-05', 1, 2),
(11, '2026-04-06', 1, 2),
(12, '2026-04-06', 1, 2),
(13, '2026-04-06', 1, 2),
(14, '2026-04-06', 1, 2),
(15, '2026-04-06', 1, 2),
(16, '2026-04-07', 1, 2),
(17, '2026-04-07', 1, 2),
(18, '2026-04-08', 1, 2),
(19, '2026-04-08', 1, 2),
(20, '2026-04-09', 2, 2),
(21, '2026-04-09', 1, 2),
(22, '2026-04-09', 1, 2),
(23, '2026-04-09', 2, 2);

-- --------------------------------------------------------

--
-- Table structure for table `detail_barang_keluar`
--

CREATE TABLE `detail_barang_keluar` (
  `id_detail_keluar` int(11) NOT NULL,
  `id_keluar` int(11) DEFAULT NULL,
  `id_barang` int(11) NOT NULL,
  `id_lokasi_asal` int(11) NOT NULL,
  `id_lokasi_tujuan` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detail_barang_keluar`
--

INSERT INTO `detail_barang_keluar` (`id_detail_keluar`, `id_keluar`, `id_barang`, `id_lokasi_asal`, `id_lokasi_tujuan`, `jumlah`) VALUES
(1, 1, 2, 0, 0, 15),
(2, 2, 2, 0, 0, 5),
(3, 3, 2, 0, 0, 10),
(4, 4, 2, 0, 0, 15),
(5, 5, 1, 0, 0, 20),
(6, 6, 1, 0, 0, 10),
(7, 7, 3, 0, 0, 20),
(8, 8, 3, 0, 0, 10),
(9, 9, 4, 0, 0, 10),
(10, 10, 4, 0, 0, 10),
(11, 11, 5, 0, 0, 20),
(12, 12, 6, 0, 0, 10),
(13, 13, 6, 0, 0, 10),
(16, 16, 1, 1, 2, 5),
(17, 17, 10, 1, 2, 10),
(18, 18, 11, 1, 2, 10),
(20, 19, 2, 1, 2, 40),
(21, 19, 1, 1, 2, 90),
(22, 20, 6, 1, 2, 70),
(23, 21, 9, 1, 2, 100),
(24, 22, 7, 1, 2, 100),
(25, 23, 8, 1, 2, 50),
(26, 24, 3, 1, 2, 70),
(27, 25, 1, 1, 2, 90),
(28, 26, 2, 1, 2, 10),
(29, 27, 4, 1, 2, 50),
(30, 27, 5, 1, 2, 20),
(31, 28, 9, 1, 2, 10),
(32, 29, 11, 1, 2, 15),
(34, 31, 14, 1, 2, 3);

-- --------------------------------------------------------

--
-- Table structure for table `detail_barang_masuk`
--

CREATE TABLE `detail_barang_masuk` (
  `id_detail_masuk` int(11) NOT NULL,
  `id_masuk` int(11) DEFAULT NULL,
  `id_barang` int(11) NOT NULL,
  `id_lokasi` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detail_barang_masuk`
--

INSERT INTO `detail_barang_masuk` (`id_detail_masuk`, `id_masuk`, `id_barang`, `id_lokasi`, `jumlah`) VALUES
(1, 1, 1, 0, 10),
(2, 2, 2, 0, 10),
(3, 3, 2, 0, 40),
(4, 4, 2, 0, 75),
(5, 5, 1, 0, 100),
(6, 6, 3, 0, 100),
(7, 7, 4, 0, 100),
(8, 8, 5, 0, 100),
(9, 9, 6, 0, 80),
(10, 10, 7, 0, 100),
(12, 12, 8, 1, 100),
(13, 13, 9, 1, 100),
(14, 14, 1, 1, 30),
(15, 15, 10, 1, 100),
(16, 16, 11, 1, 100),
(18, 18, 1, 1, 100),
(19, 18, 2, 1, 60),
(20, 19, 3, 1, 100),
(21, 19, 6, 1, 100),
(22, 19, 7, 1, 100),
(23, 19, 9, 1, 100),
(24, 19, 8, 1, 100),
(25, 20, 1, 1, 10),
(26, 20, 2, 1, 10),
(27, 20, 4, 1, 10),
(28, 20, 10, 1, 10),
(29, 20, 7, 1, 10),
(30, 21, 9, 1, 10),
(31, 22, 10, 1, 10),
(32, 23, 14, 1, 50);

-- --------------------------------------------------------

--
-- Table structure for table `detail_request`
--

CREATE TABLE `detail_request` (
  `id_detail_request` int(11) NOT NULL,
  `id_request` int(11) DEFAULT NULL,
  `id_barang` int(11) DEFAULT NULL,
  `jumlah` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detail_request`
--

INSERT INTO `detail_request` (`id_detail_request`, `id_request`, `id_barang`, `jumlah`) VALUES
(1, 1, 2, 15),
(2, 2, 2, 5),
(3, 3, 2, 10),
(4, 4, 2, 15),
(5, 5, 1, 20),
(6, 6, 1, 10),
(7, 7, 3, 20),
(8, 8, 3, 10),
(9, 9, 4, 10),
(10, 10, 4, 10),
(11, 11, 5, 20),
(12, 12, 6, 10),
(13, 13, 6, 10),
(14, 14, 9, 10),
(15, 15, 9, 20),
(16, 16, 1, 5),
(17, 17, 1, 5),
(18, 18, 10, 10),
(19, 19, 11, 10),
(21, 20, 2, 40),
(22, 20, 1, 90),
(23, 21, 6, 70),
(24, 22, 9, 100),
(25, 23, 7, 100),
(26, 24, 8, 50),
(27, 25, 3, 70),
(28, 26, 1, 90),
(29, 27, 4, 50),
(30, 27, 5, 20),
(31, 28, 2, 10),
(32, 29, 9, 10),
(33, 30, 11, 15),
(35, 32, 14, 3),
(36, 33, 1, 10);

-- --------------------------------------------------------

--
-- Table structure for table `lokasi`
--

CREATE TABLE `lokasi` (
  `id_lokasi` int(11) NOT NULL,
  `nama_lokasi` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lokasi`
--

INSERT INTO `lokasi` (`id_lokasi`, `nama_lokasi`) VALUES
(1, 'gudang'),
(2, 'meja');

-- --------------------------------------------------------

--
-- Table structure for table `pemakaian_barang`
--

CREATE TABLE `pemakaian_barang` (
  `id_pemakaian` int(11) NOT NULL,
  `tanggal` date DEFAULT NULL,
  `id_user` int(11) DEFAULT NULL,
  `id_barang` int(11) DEFAULT NULL,
  `id_lokasi` int(11) DEFAULT NULL,
  `stok_awal` int(11) NOT NULL DEFAULT 0,
  `penambahan` int(11) NOT NULL DEFAULT 0,
  `stok_akhir` int(11) NOT NULL DEFAULT 0,
  `jumlah` int(11) NOT NULL DEFAULT 0,
  `status` enum('awal','selesai') DEFAULT 'awal',
  `selisih_awal` int(11) DEFAULT NULL,
  `keterangan_awal` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pemakaian_barang`
--

INSERT INTO `pemakaian_barang` (`id_pemakaian`, `tanggal`, `id_user`, `id_barang`, `id_lokasi`, `stok_awal`, `penambahan`, `stok_akhir`, `jumlah`, `status`, `selisih_awal`, `keterangan_awal`) VALUES
(1, '2026-04-03', 2, 2, 2, 20, 0, 10, 10, 'awal', NULL, NULL),
(2, '2026-04-04', 2, 2, 2, 10, 0, 5, 5, 'selesai', NULL, NULL),
(3, '2026-04-04', 2, 2, 2, 15, 0, 5, 10, 'selesai', NULL, NULL),
(4, '2026-04-04', 2, 2, 2, 20, 0, 10, 10, 'selesai', 0, 'Sesuai'),
(5, '2026-04-04', 2, 1, 2, 20, 10, 15, 15, 'selesai', 0, 'Sesuai'),
(6, '2026-04-04', 2, 3, 2, 20, 0, 0, 0, 'awal', 0, 'Sesuai'),
(7, '2026-04-04', 2, 3, 2, 30, 0, 10, 20, 'selesai', 0, 'Sesuai'),
(8, '2026-04-04', 2, 4, 2, 10, 20, 2, 28, 'selesai', 0, 'Sesuai'),
(9, '2026-04-04', 2, 5, 2, 0, 20, 5, 15, 'selesai', -20, 'Tidak wajar'),
(10, '2026-04-04', 2, 6, 2, 0, 20, 2, 18, 'selesai', 0, 'Sesuai'),
(11, '2026-04-06', 2, 10, 2, 0, 10, 10, 0, 'selesai', 0, 'Sesuai'),
(12, '2026-04-07', 2, 11, 2, 0, 10, 5, 5, 'selesai', 0, 'Sesuai'),
(14, '2026-04-07', 2, 2, 2, 10, 0, 0, 10, 'selesai', 0, 'Sesuai'),
(16, '2026-04-09', 2, 14, 2, 1, 3, 1, 3, 'selesai', 1, 'Selisih kecil'),
(17, '2026-04-09', 2, 5, 2, 25, 0, 10, 15, 'selesai', 0, 'Sesuai');

-- --------------------------------------------------------

--
-- Table structure for table `pemasok`
--

CREATE TABLE `pemasok` (
  `id_pemasok` int(11) NOT NULL,
  `nama_pemasok` varchar(100) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pemasok`
--

INSERT INTO `pemasok` (`id_pemasok`, `nama_pemasok`, `alamat`, `no_hp`) VALUES
(1, 'adam', 'serang', '0899778899'),
(2, 'lindaa', 'serang', '00986678998');

-- --------------------------------------------------------

--
-- Table structure for table `request_barang`
--

CREATE TABLE `request_barang` (
  `id_request` int(11) NOT NULL,
  `tanggal` date DEFAULT NULL,
  `id_user` int(11) NOT NULL,
  `id_manager` int(11) DEFAULT NULL,
  `id_lokasi_tujuan` int(11) NOT NULL,
  `status` enum('pending','disetujui','ditolak') NOT NULL DEFAULT 'pending',
  `tanggal_acc` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `request_barang`
--

INSERT INTO `request_barang` (`id_request`, `tanggal`, `id_user`, `id_manager`, `id_lokasi_tujuan`, `status`, `tanggal_acc`) VALUES
(1, '2026-04-03', 2, 1, 0, 'disetujui', '2026-04-03'),
(2, '2026-04-03', 2, 1, 0, 'disetujui', '2026-04-03'),
(3, '2026-04-04', 2, 1, 0, 'disetujui', '2026-04-04'),
(4, '2026-04-04', 2, 1, 0, 'disetujui', '2026-04-04'),
(5, '2026-04-04', 2, 1, 0, 'disetujui', '2026-04-04'),
(6, '2026-04-04', 2, 1, 0, 'disetujui', '2026-04-04'),
(7, '2026-04-04', 2, 1, 0, 'disetujui', '2026-04-04'),
(8, '2026-04-04', 2, 1, 0, 'disetujui', '2026-04-04'),
(9, '2026-04-04', 2, 1, 2, 'disetujui', '2026-04-04'),
(10, '2026-04-04', 2, 1, 2, 'disetujui', '2026-04-04'),
(11, '2026-04-04', 2, 1, 2, 'disetujui', '2026-04-04'),
(12, '2026-04-04', 2, 1, 2, 'disetujui', '2026-04-04'),
(13, '2026-04-04', 2, 1, 2, 'disetujui', '2026-04-04'),
(14, '2026-04-06', 2, 1, 2, 'disetujui', '2026-04-06'),
(15, '2026-04-06', 2, 1, 2, 'disetujui', '2026-04-06'),
(16, '2026-04-06', 2, 1, 2, 'disetujui', '2026-04-06'),
(17, '2026-04-06', 2, 1, 2, 'ditolak', '2026-04-06'),
(18, '2026-04-06', 2, 1, 2, 'disetujui', '2026-04-06'),
(19, '2026-04-07', 2, 1, 2, 'disetujui', '2026-04-07'),
(20, '2026-04-08', 2, 1, 2, 'disetujui', '2026-04-08'),
(21, '2026-04-08', 2, 1, 2, 'disetujui', '2026-04-08'),
(22, '2026-04-08', 2, 1, 2, 'disetujui', '2026-04-08'),
(23, '2026-04-08', 2, 1, 2, 'disetujui', '2026-04-08'),
(24, '2026-04-08', 2, 1, 2, 'disetujui', '2026-04-08'),
(25, '2026-04-08', 2, 1, 2, 'disetujui', '2026-04-08'),
(26, '2026-04-08', 2, 1, 2, 'disetujui', '2026-04-08'),
(27, '2026-04-08', 2, 1, 2, 'disetujui', '2026-04-08'),
(28, '2026-04-08', 2, 1, 2, 'disetujui', '2026-04-08'),
(29, '2026-04-08', 2, 1, 2, 'disetujui', '2026-04-09'),
(30, '2026-04-09', 2, 1, 2, 'disetujui', '2026-04-09'),
(31, '2026-04-09', 2, 1, 2, 'disetujui', '2026-04-09'),
(32, '2026-04-09', 2, 1, 2, 'disetujui', '2026-04-09'),
(33, '2026-04-11', 2, NULL, 2, 'pending', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `stok`
--

CREATE TABLE `stok` (
  `id_stok` int(11) NOT NULL,
  `id_barang` int(11) DEFAULT NULL,
  `id_lokasi` int(11) DEFAULT NULL,
  `jumlah` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stok`
--

INSERT INTO `stok` (`id_stok`, `id_barang`, `id_lokasi`, `jumlah`) VALUES
(1, 2, 1, 100),
(2, 2, 2, 50),
(6, 1, 1, 25),
(7, 1, 2, 200),
(9, 3, 1, 100),
(10, 3, 2, 80),
(12, 4, 1, 40),
(13, 4, 2, 52),
(15, 5, 1, 60),
(16, 5, 2, 10),
(17, 6, 2, 72),
(18, 6, 1, 100),
(20, 7, 1, 110),
(21, 8, 1, 150),
(22, 7, 2, 100),
(23, 8, 2, 50),
(32, 9, 1, 100),
(33, 9, 2, 110),
(36, 10, 1, 110),
(37, 10, 2, 10),
(40, 11, 1, 75),
(42, 11, 2, 20),
(62, 14, 1, 47),
(63, 14, 2, 1);

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id_user` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  `role` enum('pegawai','manajer') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id_user`, `nama`, `username`, `password`, `role`) VALUES
(1, 'Manajer', 'manajer', '123', 'manajer'),
(2, 'Pegawai', 'pegawai', '123', 'pegawai');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `aturan_stok`
--
ALTER TABLE `aturan_stok`
  ADD PRIMARY KEY (`id_aturan`),
  ADD UNIQUE KEY `id_barang` (`id_barang`,`id_lokasi`),
  ADD KEY `id_lokasi` (`id_lokasi`);

--
-- Indexes for table `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id_barang`);

--
-- Indexes for table `barang_keluar`
--
ALTER TABLE `barang_keluar`
  ADD PRIMARY KEY (`id_keluar`),
  ADD KEY `id_request` (`id_request`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `barang_masuk`
--
ALTER TABLE `barang_masuk`
  ADD PRIMARY KEY (`id_masuk`),
  ADD KEY `id_pemasok` (`id_pemasok`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `detail_barang_keluar`
--
ALTER TABLE `detail_barang_keluar`
  ADD PRIMARY KEY (`id_detail_keluar`),
  ADD KEY `id_keluar` (`id_keluar`),
  ADD KEY `id_barang` (`id_barang`),
  ADD KEY `id_lokasi_asal` (`id_lokasi_asal`),
  ADD KEY `id_lokasi_tujuan` (`id_lokasi_tujuan`);

--
-- Indexes for table `detail_barang_masuk`
--
ALTER TABLE `detail_barang_masuk`
  ADD PRIMARY KEY (`id_detail_masuk`),
  ADD KEY `id_masuk` (`id_masuk`),
  ADD KEY `id_barang` (`id_barang`),
  ADD KEY `id_lokasi` (`id_lokasi`);

--
-- Indexes for table `detail_request`
--
ALTER TABLE `detail_request`
  ADD PRIMARY KEY (`id_detail_request`),
  ADD KEY `id_request` (`id_request`),
  ADD KEY `id_barang` (`id_barang`);

--
-- Indexes for table `lokasi`
--
ALTER TABLE `lokasi`
  ADD PRIMARY KEY (`id_lokasi`);

--
-- Indexes for table `pemakaian_barang`
--
ALTER TABLE `pemakaian_barang`
  ADD PRIMARY KEY (`id_pemakaian`),
  ADD KEY `id_user` (`id_user`),
  ADD KEY `id_barang` (`id_barang`),
  ADD KEY `id_lokasi` (`id_lokasi`);

--
-- Indexes for table `pemasok`
--
ALTER TABLE `pemasok`
  ADD PRIMARY KEY (`id_pemasok`);

--
-- Indexes for table `request_barang`
--
ALTER TABLE `request_barang`
  ADD PRIMARY KEY (`id_request`),
  ADD KEY `id_user` (`id_user`),
  ADD KEY `id_manager` (`id_manager`),
  ADD KEY `id_lokasi_tujuan` (`id_lokasi_tujuan`);

--
-- Indexes for table `stok`
--
ALTER TABLE `stok`
  ADD PRIMARY KEY (`id_stok`),
  ADD UNIQUE KEY `id_barang` (`id_barang`,`id_lokasi`),
  ADD UNIQUE KEY `id_barang_2` (`id_barang`,`id_lokasi`),
  ADD KEY `id_lokasi` (`id_lokasi`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `aturan_stok`
--
ALTER TABLE `aturan_stok`
  MODIFY `id_aturan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `barang`
--
ALTER TABLE `barang`
  MODIFY `id_barang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `barang_keluar`
--
ALTER TABLE `barang_keluar`
  MODIFY `id_keluar` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `barang_masuk`
--
ALTER TABLE `barang_masuk`
  MODIFY `id_masuk` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `detail_barang_keluar`
--
ALTER TABLE `detail_barang_keluar`
  MODIFY `id_detail_keluar` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `detail_barang_masuk`
--
ALTER TABLE `detail_barang_masuk`
  MODIFY `id_detail_masuk` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `detail_request`
--
ALTER TABLE `detail_request`
  MODIFY `id_detail_request` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `lokasi`
--
ALTER TABLE `lokasi`
  MODIFY `id_lokasi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pemakaian_barang`
--
ALTER TABLE `pemakaian_barang`
  MODIFY `id_pemakaian` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `pemasok`
--
ALTER TABLE `pemasok`
  MODIFY `id_pemasok` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `request_barang`
--
ALTER TABLE `request_barang`
  MODIFY `id_request` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `stok`
--
ALTER TABLE `stok`
  MODIFY `id_stok` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `aturan_stok`
--
ALTER TABLE `aturan_stok`
  ADD CONSTRAINT `aturan_stok_ibfk_1` FOREIGN KEY (`id_barang`) REFERENCES `barang` (`id_barang`) ON DELETE CASCADE,
  ADD CONSTRAINT `aturan_stok_ibfk_2` FOREIGN KEY (`id_lokasi`) REFERENCES `lokasi` (`id_lokasi`) ON DELETE CASCADE;

--
-- Constraints for table `barang_keluar`
--
ALTER TABLE `barang_keluar`
  ADD CONSTRAINT `barang_keluar_ibfk_1` FOREIGN KEY (`id_request`) REFERENCES `request_barang` (`id_request`) ON DELETE SET NULL,
  ADD CONSTRAINT `barang_keluar_ibfk_2` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`) ON DELETE SET NULL;

--
-- Constraints for table `barang_masuk`
--
ALTER TABLE `barang_masuk`
  ADD CONSTRAINT `barang_masuk_ibfk_1` FOREIGN KEY (`id_pemasok`) REFERENCES `pemasok` (`id_pemasok`) ON DELETE SET NULL,
  ADD CONSTRAINT `barang_masuk_ibfk_2` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`) ON DELETE SET NULL;

--
-- Constraints for table `detail_barang_keluar`
--
ALTER TABLE `detail_barang_keluar`
  ADD CONSTRAINT `detail_barang_keluar_ibfk_1` FOREIGN KEY (`id_keluar`) REFERENCES `barang_keluar` (`id_keluar`) ON DELETE CASCADE,
  ADD CONSTRAINT `detail_barang_keluar_ibfk_2` FOREIGN KEY (`id_barang`) REFERENCES `barang` (`id_barang`) ON DELETE CASCADE,
  ADD CONSTRAINT `detail_barang_keluar_ibfk_3` FOREIGN KEY (`id_lokasi_asal`) REFERENCES `lokasi` (`id_lokasi`) ON DELETE CASCADE,
  ADD CONSTRAINT `detail_barang_keluar_ibfk_4` FOREIGN KEY (`id_lokasi_tujuan`) REFERENCES `lokasi` (`id_lokasi`) ON DELETE CASCADE;

--
-- Constraints for table `detail_barang_masuk`
--
ALTER TABLE `detail_barang_masuk`
  ADD CONSTRAINT `detail_barang_masuk_ibfk_1` FOREIGN KEY (`id_masuk`) REFERENCES `barang_masuk` (`id_masuk`) ON DELETE CASCADE,
  ADD CONSTRAINT `detail_barang_masuk_ibfk_2` FOREIGN KEY (`id_barang`) REFERENCES `barang` (`id_barang`) ON DELETE CASCADE,
  ADD CONSTRAINT `detail_barang_masuk_ibfk_3` FOREIGN KEY (`id_lokasi`) REFERENCES `lokasi` (`id_lokasi`) ON DELETE CASCADE;

--
-- Constraints for table `detail_request`
--
ALTER TABLE `detail_request`
  ADD CONSTRAINT `detail_request_ibfk_1` FOREIGN KEY (`id_request`) REFERENCES `request_barang` (`id_request`) ON DELETE CASCADE,
  ADD CONSTRAINT `detail_request_ibfk_2` FOREIGN KEY (`id_barang`) REFERENCES `barang` (`id_barang`) ON DELETE CASCADE;

--
-- Constraints for table `pemakaian_barang`
--
ALTER TABLE `pemakaian_barang`
  ADD CONSTRAINT `pemakaian_barang_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`) ON DELETE CASCADE,
  ADD CONSTRAINT `pemakaian_barang_ibfk_2` FOREIGN KEY (`id_barang`) REFERENCES `barang` (`id_barang`) ON DELETE CASCADE,
  ADD CONSTRAINT `pemakaian_barang_ibfk_3` FOREIGN KEY (`id_lokasi`) REFERENCES `lokasi` (`id_lokasi`) ON DELETE CASCADE;

--
-- Constraints for table `request_barang`
--
ALTER TABLE `request_barang`
  ADD CONSTRAINT `request_barang_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`) ON DELETE CASCADE,
  ADD CONSTRAINT `request_barang_ibfk_2` FOREIGN KEY (`id_manager`) REFERENCES `user` (`id_user`) ON DELETE SET NULL,
  ADD CONSTRAINT `request_barang_ibfk_3` FOREIGN KEY (`id_lokasi_tujuan`) REFERENCES `lokasi` (`id_lokasi`) ON DELETE CASCADE;

--
-- Constraints for table `stok`
--
ALTER TABLE `stok`
  ADD CONSTRAINT `stok_ibfk_1` FOREIGN KEY (`id_barang`) REFERENCES `barang` (`id_barang`) ON DELETE CASCADE,
  ADD CONSTRAINT `stok_ibfk_2` FOREIGN KEY (`id_lokasi`) REFERENCES `lokasi` (`id_lokasi`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
