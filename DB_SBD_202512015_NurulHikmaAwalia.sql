-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 22, 2026 at 01:53 PM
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
-- Database: `db_bengkel`
--

-- --------------------------------------------------------

--
-- Table structure for table `barang`
--

CREATE TABLE `barang` (
  `id_barang` int(11) NOT NULL,
  `id_kategori` int(11) NOT NULL,
  `id_satuan` int(11) NOT NULL,
  `nama_barang` varchar(100) NOT NULL,
  `harga_jual` bigint(20) UNSIGNED DEFAULT NULL,
  `isi_satuan` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `barang`
--

INSERT INTO `barang` (`id_barang`, `id_kategori`, `id_satuan`, `nama_barang`, `harga_jual`, `isi_satuan`) VALUES
(1, 1, 2, 'Blok Kit Set Impor', 650000, 1.00),
(2, 1, 1, 'Blok Supra X Fit', 270000, 1.00),
(3, 1, 1, 'Top Set', 65000, 1.00),
(4, 1, 1, 'Rantai Keteng', 55000, 1.00),
(5, 1, 1, 'Klep', 45000, 1.00),
(6, 1, 1, 'Sil Engkol', 35000, 1.00),
(7, 1, 1, 'Botol Klep Belakang', 25000, 1.00),
(8, 1, 1, 'Tindiran Camrat', 55000, 1.00),
(9, 1, 1, 'Tutup Klep', 35000, 1.00),
(10, 1, 1, 'Payung Klep Suzuki', 85000, 1.00),
(11, 2, 1, 'Busi Bosch', 20000, 1.00),
(12, 2, 1, 'Busi Denso', 20000, 1.00),
(13, 2, 1, 'Injector Beat', 490000, 1.00),
(14, 3, 4, 'Oli Mesran 0,8 Liter', 55000, 0.80),
(15, 3, 4, 'Oli Mesran 1 Liter', 65000, 1.00),
(16, 3, 4, 'Oli MPX 2', 65000, 0.80),
(17, 3, 4, 'Oli Yamalube Metic', 70000, 0.80),
(18, 3, 4, 'Oli Ultratek 0,8 Liter', 75000, 0.80),
(19, 3, 4, 'Oli Yamalube Sport', 85000, 1.00),
(20, 3, 4, 'Oli Yamalube Silver', 70000, 0.80),
(21, 3, 4, 'Oli Ekstar 0,8 Liter', 65000, 0.80),
(22, 3, 4, 'Oli Mesrania 2T', 70000, 1.00),
(23, 3, 4, 'Oli Shock', 20000, 1.00),
(24, 4, 1, 'Shockbreaker Motor Belakang', 240000, 1.00),
(25, 4, 2, 'Shock + Bottom Mio Soul', 320000, 1.00),
(26, 5, 1, 'Baut', 3000, 1.00),
(27, 1, 2, 'Sil Komplit', NULL, NULL),
(28, 1, 2, 'Gasket Kit A', NULL, NULL),
(29, 1, 2, 'Filter Set', NULL, NULL),
(30, 1, 1, 'Gear Depan', NULL, NULL),
(31, 1, 1, 'Bantalan Bola', NULL, NULL),
(32, 1, 2, 'Valve Intake Set', NULL, NULL),
(33, 1, 1, 'Filter Oil', NULL, NULL),
(34, 1, 2, 'Rantai Roda Kit', NULL, NULL),
(35, 1, 1, 'Guide Stopper', NULL, NULL),
(36, 1, 1, 'Suling Keteng', NULL, NULL),
(37, 2, 1, 'Bohlam Lampu Depan', NULL, NULL),
(38, 2, 1, 'Busi Alcon', NULL, NULL),
(39, 2, 2, 'Brush Set', NULL, NULL),
(40, 3, 4, 'Oli Repsol MXR Matic 650 mL', NULL, NULL),
(41, 3, 4, 'Oli Federal 800 mL', NULL, NULL),
(42, 3, 1, 'Hydrofil (Pelumas)', NULL, NULL),
(43, 3, 4, 'Scooter Gear Oil 120 mL', NULL, NULL),
(44, 3, 1, 'Oil Cleaner', NULL, NULL),
(45, 5, 1, 'Kampas Rem Cakram Depan', NULL, NULL),
(46, 5, 1, 'Kampas Tromol', NULL, NULL),
(47, 5, 1, 'Tire Seal String', NULL, NULL),
(48, 1, 2, 'Rantai Mesin Kit', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `detail_transaksi`
--

CREATE TABLE `detail_transaksi` (
  `id_detail` int(11) NOT NULL,
  `id_transaksi` int(11) NOT NULL,
  `id_barang` int(11) DEFAULT NULL,
  `id_jasa` int(11) DEFAULT NULL,
  `kuantitas` decimal(10,2) NOT NULL,
  `harga_satuan` bigint(20) UNSIGNED NOT NULL
) ;

--
-- Dumping data for table `detail_transaksi`
--

INSERT INTO `detail_transaksi` (`id_detail`, `id_transaksi`, `id_barang`, `id_jasa`, `kuantitas`, `harga_satuan`) VALUES
(1, 9, 1, NULL, 1.00, 730000),
(2, 9, 3, NULL, 1.00, 70000),
(3, 9, 4, NULL, 1.00, 110000),
(4, 9, 5, NULL, 1.00, 125000),
(5, 9, 6, NULL, 1.00, 25000),
(6, 9, 7, NULL, 1.00, 35000),
(7, 9, 15, NULL, 1.00, 65000),
(8, 9, 8, NULL, 1.00, 45000),
(9, 9, 9, NULL, 1.00, 25000),
(10, 10, 2, NULL, 1.00, 670000),
(11, 10, 3, NULL, 1.00, 75000),
(12, 10, 12, NULL, 1.00, 30000),
(13, 10, 14, NULL, 1.00, 65000),
(14, 10, 14, NULL, 1.00, 65000),
(15, 11, NULL, 5, 1.00, 950000),
(16, 11, NULL, 5, 1.00, 350000),
(17, 11, NULL, 5, 1.00, 350000),
(18, 12, NULL, 5, 1.00, 520000),
(19, 12, NULL, 5, 1.00, 485000),
(20, 1, 11, NULL, 20.00, 14000),
(21, 2, 12, NULL, 10.00, 12800),
(22, 3, 24, NULL, 1.00, 217740),
(23, 4, 13, NULL, 1.00, 458499),
(24, 5, 10, NULL, 2.00, 74600),
(25, 6, 25, NULL, 1.00, 290000),
(26, 6, 16, NULL, 5.00, 55000),
(27, 6, 23, NULL, 3.00, 15000),
(28, 7, 14, NULL, 10.00, 47000),
(29, 7, 16, NULL, 3.00, 55000),
(30, 7, 17, NULL, 5.00, 61000),
(31, 7, 18, NULL, 2.00, 65000),
(32, 7, 19, NULL, 3.00, 75000),
(33, 7, 20, NULL, 3.00, 61000),
(34, 7, 21, NULL, 3.00, 58000),
(35, 7, 26, NULL, 6.00, 2000),
(36, 8, 14, NULL, 5.00, 47000),
(37, 8, 15, NULL, 5.00, 55000),
(38, 8, 22, NULL, 3.00, 60000);

-- --------------------------------------------------------

--
-- Table structure for table `jasa`
--

CREATE TABLE `jasa` (
  `id_jasa` int(11) NOT NULL,
  `nama_jasa` varchar(100) NOT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jasa`
--

INSERT INTO `jasa` (`id_jasa`, `nama_jasa`, `keterangan`) VALUES
(1, 'Diagnosa Injeksi', 'Pemeriksaan dan diagnosa pada sistem injeksi kendaraan'),
(2, 'Engine Tuning', 'Penyetelan performa mesin kendaraan'),
(3, 'Cleaning Injektor', 'Pembersihan komponen injektor'),
(4, 'Setting CO', 'Penyetelan kadar CO kendaraan'),
(5, 'Perawatan', 'Pekerjaan perawatan dan perbaikan kendaraan'),
(6, 'Ganti Oli', 'Penggantian oli kendaraan'),
(7, 'Charge Aki', 'Pengisian daya aki kendaraan'),
(8, 'Spare Part Injeksi', 'Pekerjaan terkait komponen injeksi'),
(9, 'Konsultasi Injeksi', 'Konsultasi permasalahan sistem injeksi');

-- --------------------------------------------------------

--
-- Table structure for table `kategori_barang`
--

CREATE TABLE `kategori_barang` (
  `id_kategori` int(11) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kategori_barang`
--

INSERT INTO `kategori_barang` (`id_kategori`, `nama_kategori`, `keterangan`) VALUES
(1, 'Suku Cadang Mesin', 'Komponen mesin dan bagian pendukung kendaraan'),
(2, 'Sistem Kelistrikan', 'Komponen yang berhubungan dengan sistem kelistrikan motor'),
(3, 'Pelumas', 'Oli mesin dan pelumas untuk kebutuhan kendaraan'),
(4, 'Suspensi', 'Komponen peredam kejut dan suspensi kendaraan'),
(5, 'Perlengkapan dan Baut', 'Baut dan perlengkapan pendukung lainnya');

-- --------------------------------------------------------

--
-- Table structure for table `mutasi_stok`
--

CREATE TABLE `mutasi_stok` (
  `id_mutasi` int(11) NOT NULL,
  `id_barang` int(11) NOT NULL,
  `id_transaksi` int(11) DEFAULT NULL,
  `tanggal_mutasi` date NOT NULL,
  `jenis_mutasi` enum('Masuk','Keluar') NOT NULL,
  `jumlah` decimal(10,2) NOT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mutasi_stok`
--

INSERT INTO `mutasi_stok` (`id_mutasi`, `id_barang`, `id_transaksi`, `tanggal_mutasi`, `jenis_mutasi`, `jumlah`, `keterangan`) VALUES
(1, 11, 1, '2026-12-07', 'Masuk', 20.00, 'Pembelian Busi Bosch'),
(2, 12, 2, '2026-12-08', 'Masuk', 10.00, 'Pembelian Busi Denso'),
(3, 24, 3, '2026-12-08', 'Masuk', 1.00, 'Pembelian Shockbreaker Motor Belakang'),
(4, 13, 4, '2026-12-08', 'Masuk', 1.00, 'Pembelian Injector Beat'),
(5, 10, 5, '2026-12-08', 'Masuk', 2.00, 'Pembelian Payung Klep Suzuki'),
(6, 25, 6, '2026-12-05', 'Masuk', 1.00, 'Pembelian Shock + Bottom Mio Soul'),
(7, 16, 6, '2026-12-05', 'Masuk', 5.00, 'Pembelian Oli MPX 2'),
(8, 23, 6, '2026-12-05', 'Masuk', 3.00, 'Pembelian Oli Shock'),
(9, 14, 7, '2026-12-08', 'Masuk', 10.00, 'Pembelian Oli Mesran 0,8 Liter'),
(10, 16, 7, '2026-12-08', 'Masuk', 3.00, 'Pembelian Oli MPX 2'),
(11, 17, 7, '2026-12-08', 'Masuk', 5.00, 'Pembelian Oli Yamalube Metic'),
(12, 18, 7, '2026-12-08', 'Masuk', 2.00, 'Pembelian Oli Ultratek 0,8 Liter'),
(13, 19, 7, '2026-12-08', 'Masuk', 3.00, 'Pembelian Oli Yamalube Sport'),
(14, 20, 7, '2026-12-08', 'Masuk', 3.00, 'Pembelian Oli Yamalube Silver'),
(15, 21, 7, '2026-12-08', 'Masuk', 3.00, 'Pembelian Oli Ekstar 0,8 Liter'),
(16, 26, 7, '2026-12-08', 'Masuk', 6.00, 'Pembelian Baut'),
(17, 14, 8, '2026-12-12', 'Masuk', 5.00, 'Pembelian Oli Mesran 0,8 Liter'),
(18, 15, 8, '2026-12-12', 'Masuk', 5.00, 'Pembelian Oli Mesran 1 Liter'),
(19, 22, 8, '2026-12-12', 'Masuk', 3.00, 'Pembelian Oli Mesrania 2T'),
(20, 1, 9, '2026-06-14', 'Keluar', 1.00, 'Penjualan Blok Kit Set Impor'),
(21, 3, 9, '2026-06-14', 'Keluar', 1.00, 'Penjualan Top Set'),
(22, 4, 9, '2026-06-14', 'Keluar', 1.00, 'Penjualan Rantai Keteng'),
(23, 5, 9, '2026-06-14', 'Keluar', 1.00, 'Penjualan Klep'),
(24, 6, 9, '2026-06-14', 'Keluar', 1.00, 'Penjualan Sil Engkol'),
(25, 7, 9, '2026-06-14', 'Keluar', 1.00, 'Penjualan Botol Klep Belakang'),
(26, 15, 9, '2026-06-14', 'Keluar', 1.00, 'Penjualan Oli Mesran 1 Liter'),
(27, 8, 9, '2026-06-14', 'Keluar', 1.00, 'Penjualan Tindiran Camrat'),
(28, 9, 9, '2026-06-14', 'Keluar', 1.00, 'Penjualan Tutup Klep'),
(29, 2, 10, '2026-06-18', 'Keluar', 1.00, 'Penjualan Blok Supra X Fit'),
(30, 3, 10, '2026-06-18', 'Keluar', 1.00, 'Penjualan Top Set'),
(31, 12, 10, '2026-06-18', 'Keluar', 1.00, 'Penjualan Busi Denso'),
(32, 14, 10, '2026-06-18', 'Keluar', 1.00, 'Penjualan Oli Mesran 0,8 Liter'),
(33, 14, 10, '2026-06-18', 'Keluar', 1.00, 'Penjualan Oli Mesran 0,8 Liter'),
(34, 12, NULL, '2026-12-21', 'Masuk', 3.00, 'Penyesuaian stok opname 21/12/2026'),
(35, 16, NULL, '2026-12-21', 'Keluar', 4.00, 'Penyesuaian stok opname 21/12/2026'),
(36, 14, NULL, '2026-12-21', 'Keluar', 11.00, 'Penyesuaian stok opname 21/12/2026'),
(37, 21, NULL, '2026-12-21', 'Keluar', 1.00, 'Penyesuaian stok opname 21/12/2026'),
(38, 17, NULL, '2026-12-21', 'Keluar', 3.00, 'Penyesuaian stok opname 21/12/2026'),
(39, 22, NULL, '2026-12-21', 'Keluar', 1.00, 'Penyesuaian stok opname 21/12/2026'),
(40, 27, NULL, '2026-12-21', 'Masuk', 3.00, 'Penyesuaian stok opname 21/12/2026'),
(41, 28, NULL, '2026-12-21', 'Masuk', 11.00, 'Penyesuaian stok opname 21/12/2026'),
(42, 29, NULL, '2026-12-21', 'Masuk', 4.00, 'Penyesuaian stok opname 21/12/2026'),
(43, 30, NULL, '2026-12-21', 'Masuk', 8.00, 'Penyesuaian stok opname 21/12/2026'),
(44, 31, NULL, '2026-12-21', 'Masuk', 32.00, 'Penyesuaian stok opname 21/12/2026'),
(45, 32, NULL, '2026-12-21', 'Masuk', 6.00, 'Penyesuaian stok opname 21/12/2026'),
(46, 33, NULL, '2026-12-21', 'Masuk', 7.00, 'Penyesuaian stok opname 21/12/2026'),
(47, 34, NULL, '2026-12-21', 'Masuk', 2.00, 'Penyesuaian stok opname 21/12/2026'),
(48, 35, NULL, '2026-12-21', 'Masuk', 10.00, 'Penyesuaian stok opname 21/12/2026'),
(49, 36, NULL, '2026-12-21', 'Masuk', 8.00, 'Penyesuaian stok opname 21/12/2026'),
(50, 37, NULL, '2026-12-21', 'Masuk', 25.00, 'Penyesuaian stok opname 21/12/2026'),
(51, 38, NULL, '2026-12-21', 'Masuk', 20.00, 'Penyesuaian stok opname 21/12/2026'),
(52, 39, NULL, '2026-12-21', 'Masuk', 17.00, 'Penyesuaian stok opname 21/12/2026'),
(53, 40, NULL, '2026-12-21', 'Masuk', 2.00, 'Penyesuaian stok opname 21/12/2026'),
(54, 41, NULL, '2026-12-21', 'Masuk', 3.00, 'Penyesuaian stok opname 21/12/2026'),
(55, 42, NULL, '2026-12-21', 'Masuk', 3.00, 'Penyesuaian stok opname 21/12/2026'),
(56, 43, NULL, '2026-12-21', 'Masuk', 6.00, 'Penyesuaian stok opname 21/12/2026'),
(57, 44, NULL, '2026-12-21', 'Masuk', 10.00, 'Penyesuaian stok opname 21/12/2026'),
(58, 45, NULL, '2026-12-21', 'Masuk', 8.00, 'Penyesuaian stok opname 21/12/2026'),
(59, 46, NULL, '2026-12-21', 'Masuk', 4.00, 'Penyesuaian stok opname 21/12/2026'),
(60, 47, NULL, '2026-12-21', 'Masuk', 25.00, 'Penyesuaian stok opname 21/12/2026'),
(61, 48, NULL, '2026-12-21', 'Masuk', 4.00, 'Penyesuaian stok opname 21/12/2026'),
(62, 1, NULL, '2026-12-21', 'Masuk', 1.00, 'Koreksi stok opname, saldo fisik 0'),
(63, 2, NULL, '2026-12-21', 'Masuk', 1.00, 'Koreksi stok opname, saldo fisik 0'),
(64, 3, NULL, '2026-12-21', 'Masuk', 2.00, 'Koreksi stok opname, saldo fisik 0'),
(65, 4, NULL, '2026-12-21', 'Masuk', 1.00, 'Koreksi stok opname, saldo fisik 0'),
(66, 5, NULL, '2026-12-21', 'Masuk', 1.00, 'Koreksi stok opname, saldo fisik 0'),
(67, 6, NULL, '2026-12-21', 'Masuk', 1.00, 'Koreksi stok opname, saldo fisik 0'),
(68, 7, NULL, '2026-12-21', 'Masuk', 1.00, 'Koreksi stok opname, saldo fisik 0'),
(69, 8, NULL, '2026-12-21', 'Masuk', 1.00, 'Koreksi stok opname, saldo fisik 0'),
(70, 9, NULL, '2026-12-21', 'Masuk', 1.00, 'Koreksi stok opname, saldo fisik 0'),
(71, 10, NULL, '2026-12-21', 'Keluar', 2.00, 'Penyesuaian stok opname, stok fisik 0'),
(72, 11, NULL, '2026-12-21', 'Keluar', 20.00, 'Penyesuaian stok opname, stok fisik 0'),
(73, 13, NULL, '2026-12-21', 'Keluar', 1.00, 'Penyesuaian stok opname, stok fisik 0'),
(74, 15, NULL, '2026-12-21', 'Keluar', 4.00, 'Penyesuaian stok opname, stok fisik 0'),
(75, 18, NULL, '2026-12-21', 'Keluar', 2.00, 'Penyesuaian stok opname, stok fisik 0'),
(76, 19, NULL, '2026-12-21', 'Keluar', 3.00, 'Penyesuaian stok opname, stok fisik 0'),
(77, 20, NULL, '2026-12-21', 'Keluar', 3.00, 'Penyesuaian stok opname, stok fisik 0'),
(78, 23, NULL, '2026-12-21', 'Keluar', 3.00, 'Penyesuaian stok opname, stok fisik 0'),
(79, 24, NULL, '2026-12-21', 'Keluar', 1.00, 'Penyesuaian stok opname, stok fisik 0'),
(80, 25, NULL, '2026-12-21', 'Keluar', 1.00, 'Penyesuaian stok opname, stok fisik 0'),
(81, 26, NULL, '2026-12-21', 'Keluar', 6.00, 'Penyesuaian stok opname, stok fisik 0');

-- --------------------------------------------------------

--
-- Table structure for table `pembayaran`
--

CREATE TABLE `pembayaran` (
  `id_pembayaran` int(11) NOT NULL,
  `id_transaksi` int(11) NOT NULL,
  `tanggal_pembayaran` date DEFAULT NULL,
  `metode_pembayaran` enum('Tunai','Transfer') NOT NULL,
  `jumlah_bayar` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pembayaran`
--

INSERT INTO `pembayaran` (`id_pembayaran`, `id_transaksi`, `tanggal_pembayaran`, `metode_pembayaran`, `jumlah_bayar`) VALUES
(1, 1, NULL, 'Tunai', 280000),
(2, 2, NULL, 'Tunai', 128000),
(3, 3, NULL, 'Tunai', 217740),
(4, 4, NULL, 'Tunai', 458499),
(5, 5, NULL, 'Tunai', 149200),
(6, 6, NULL, 'Tunai', 610000),
(7, 7, NULL, 'Tunai', 1664000),
(8, 8, NULL, 'Tunai', 690000),
(9, 9, NULL, 'Tunai', 1200000),
(10, 10, NULL, 'Tunai', 895000),
(11, 11, NULL, 'Tunai', 1650000),
(12, 12, NULL, 'Tunai', 1005000);

-- --------------------------------------------------------

--
-- Table structure for table `pihak`
--

CREATE TABLE `pihak` (
  `id_pihak` int(11) NOT NULL,
  `nama_pihak` varchar(100) NOT NULL,
  `jenis_pihak` enum('Pelanggan','Pemasok') NOT NULL,
  `no_telepon` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pihak`
--

INSERT INTO `pihak` (`id_pihak`, `nama_pihak`, `jenis_pihak`, `no_telepon`) VALUES
(1, 'Aris', 'Pelanggan', NULL),
(2, 'Rahing', 'Pelanggan', NULL),
(3, 'Aco', 'Pelanggan', NULL),
(4, 'Sulaeman', 'Pelanggan', NULL),
(5, 'Untung Budi Diesel', 'Pemasok', NULL),
(6, 'Gudang Tama Auto Parts', 'Pemasok', NULL),
(7, 'LEVI Motoshop', 'Pemasok', NULL),
(8, 'Jakarta Motor Slawi (Asli)', 'Pemasok', NULL),
(9, 'JO3VIN PART', 'Pemasok', NULL),
(10, 'Central Motor Bontang', 'Pemasok', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `satuan`
--

CREATE TABLE `satuan` (
  `id_satuan` int(11) NOT NULL,
  `nama_satuan` varchar(50) NOT NULL,
  `singkatan` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `satuan`
--

INSERT INTO `satuan` (`id_satuan`, `nama_satuan`, `singkatan`) VALUES
(1, 'Pcs', 'pcs'),
(2, 'Set', 'set'),
(3, 'Liter', 'L'),
(4, 'Botol', 'btl');

-- --------------------------------------------------------

--
-- Table structure for table `servis`
--

CREATE TABLE `servis` (
  `id_servis` int(11) NOT NULL,
  `id_transaksi` int(11) NOT NULL,
  `tanggal_servis` date NOT NULL,
  `keluhan` text DEFAULT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `servis`
--

INSERT INTO `servis` (`id_servis`, `id_transaksi`, `tanggal_servis`, `keluhan`, `keterangan`) VALUES
(1, 11, '2026-08-04', NULL, 'Ganti isi dalam alternator, servis dinamo starter, dan servis alternator'),
(2, 12, '2026-11-04', NULL, 'Servis dinamo starter dan servis alternator');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id_transaksi` int(11) NOT NULL,
  `id_pihak` int(11) NOT NULL,
  `tanggal_transaksi` date NOT NULL,
  `jenis_transaksi` enum('Pembelian','Penjualan') NOT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`id_transaksi`, `id_pihak`, `tanggal_transaksi`, `jenis_transaksi`, `keterangan`) VALUES
(1, 5, '2026-12-07', 'Pembelian', 'PM001'),
(2, 6, '2026-12-08', 'Pembelian', 'PM002'),
(3, 7, '2026-12-08', 'Pembelian', 'PM003'),
(4, 8, '2026-12-08', 'Pembelian', 'PM004'),
(5, 9, '2026-12-08', 'Pembelian', 'PM005'),
(6, 10, '2026-12-05', 'Pembelian', 'PM006'),
(7, 10, '2026-12-08', 'Pembelian', 'PM007'),
(8, 10, '2026-12-12', 'Pembelian', 'PM008'),
(9, 1, '2026-06-14', 'Penjualan', 'TR001'),
(10, 2, '2026-06-18', 'Penjualan', 'TR002'),
(11, 4, '2026-08-04', 'Penjualan', 'TR003'),
(12, 3, '2026-11-04', 'Penjualan', 'TR004');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id_barang`),
  ADD KEY `id_kategori` (`id_kategori`),
  ADD KEY `id_satuan` (`id_satuan`);

--
-- Indexes for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `id_transaksi` (`id_transaksi`),
  ADD KEY `id_barang` (`id_barang`),
  ADD KEY `id_jasa` (`id_jasa`);

--
-- Indexes for table `jasa`
--
ALTER TABLE `jasa`
  ADD PRIMARY KEY (`id_jasa`);

--
-- Indexes for table `kategori_barang`
--
ALTER TABLE `kategori_barang`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `mutasi_stok`
--
ALTER TABLE `mutasi_stok`
  ADD PRIMARY KEY (`id_mutasi`),
  ADD KEY `id_barang` (`id_barang`),
  ADD KEY `id_transaksi` (`id_transaksi`);

--
-- Indexes for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`id_pembayaran`),
  ADD KEY `id_transaksi` (`id_transaksi`);

--
-- Indexes for table `pihak`
--
ALTER TABLE `pihak`
  ADD PRIMARY KEY (`id_pihak`);

--
-- Indexes for table `satuan`
--
ALTER TABLE `satuan`
  ADD PRIMARY KEY (`id_satuan`);

--
-- Indexes for table `servis`
--
ALTER TABLE `servis`
  ADD PRIMARY KEY (`id_servis`),
  ADD UNIQUE KEY `id_transaksi` (`id_transaksi`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD KEY `id_pihak` (`id_pihak`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `barang`
--
ALTER TABLE `barang`
  MODIFY `id_barang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  MODIFY `id_detail` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jasa`
--
ALTER TABLE `jasa`
  MODIFY `id_jasa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `kategori_barang`
--
ALTER TABLE `kategori_barang`
  MODIFY `id_kategori` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `mutasi_stok`
--
ALTER TABLE `mutasi_stok`
  MODIFY `id_mutasi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=82;

--
-- AUTO_INCREMENT for table `pembayaran`
--
ALTER TABLE `pembayaran`
  MODIFY `id_pembayaran` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `pihak`
--
ALTER TABLE `pihak`
  MODIFY `id_pihak` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `satuan`
--
ALTER TABLE `satuan`
  MODIFY `id_satuan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `servis`
--
ALTER TABLE `servis`
  MODIFY `id_servis` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id_transaksi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `barang`
--
ALTER TABLE `barang`
  ADD CONSTRAINT `barang_ibfk_1` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_barang` (`id_kategori`),
  ADD CONSTRAINT `barang_ibfk_2` FOREIGN KEY (`id_satuan`) REFERENCES `satuan` (`id_satuan`);

--
-- Constraints for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  ADD CONSTRAINT `detail_transaksi_ibfk_1` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id_transaksi`),
  ADD CONSTRAINT `detail_transaksi_ibfk_2` FOREIGN KEY (`id_barang`) REFERENCES `barang` (`id_barang`),
  ADD CONSTRAINT `detail_transaksi_ibfk_3` FOREIGN KEY (`id_jasa`) REFERENCES `jasa` (`id_jasa`);

--
-- Constraints for table `mutasi_stok`
--
ALTER TABLE `mutasi_stok`
  ADD CONSTRAINT `mutasi_stok_ibfk_1` FOREIGN KEY (`id_barang`) REFERENCES `barang` (`id_barang`),
  ADD CONSTRAINT `mutasi_stok_ibfk_2` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id_transaksi`);

--
-- Constraints for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `pembayaran_ibfk_1` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id_transaksi`);

--
-- Constraints for table `servis`
--
ALTER TABLE `servis`
  ADD CONSTRAINT `servis_ibfk_1` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id_transaksi`);

--
-- Constraints for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`id_pihak`) REFERENCES `pihak` (`id_pihak`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
