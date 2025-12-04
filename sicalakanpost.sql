-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 04, 2025 at 04:29 PM
-- Server version: 10.1.38-MariaDB
-- PHP Version: 5.6.40

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sicalakanpost`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl10besarrajaldetail`
--

CREATE TABLE `tbl10besarrajaldetail` (
  `tbl10besarrajalheaderid` int(11) NOT NULL,
  `diagnosa` varchar(10) NOT NULL,
  `kasusbarulk` int(11) NOT NULL,
  `kasusbarupr` int(11) NOT NULL,
  `totalkunjungan` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl10besarrajaldetail`
--

INSERT INTO `tbl10besarrajaldetail` (`tbl10besarrajalheaderid`, `diagnosa`, `kasusbarulk`, `kasusbarupr`, `totalkunjungan`) VALUES
(1, 'A00.0', 50, 40, 200),
(1, 'A00.1', 49, 39, 190),
(1, 'A00.9', 48, 38, 185),
(1, 'A01.0', 47, 37, 180),
(1, 'A01.1', 46, 36, 175),
(1, 'A01.2', 45, 35, 170),
(1, 'A01.3', 40, 30, 160),
(1, 'A01.4', 35, 30, 155),
(1, 'A02.0', 34, 29, 150),
(1, 'A02.1', 30, 25, 145);

-- --------------------------------------------------------

--
-- Table structure for table `tbl10besarrajalheader`
--

CREATE TABLE `tbl10besarrajalheader` (
  `id` int(11) NOT NULL,
  `bulan` varchar(2) NOT NULL,
  `tahun` int(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl10besarrajalheader`
--

INSERT INTO `tbl10besarrajalheader` (`id`, `bulan`, `tahun`) VALUES
(1, '1', 2025);

-- --------------------------------------------------------

--
-- Table structure for table `tbl10besarranapdetail`
--

CREATE TABLE `tbl10besarranapdetail` (
  `tbl10besarranapheaderid` int(11) NOT NULL,
  `diagnosa` varchar(10) NOT NULL,
  `hiduplk` int(11) NOT NULL,
  `hiduppr` int(11) NOT NULL,
  `matilk` int(11) NOT NULL,
  `matipr` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl10besarranapdetail`
--

INSERT INTO `tbl10besarranapdetail` (`tbl10besarranapheaderid`, `diagnosa`, `hiduplk`, `hiduppr`, `matilk`, `matipr`) VALUES
(1, 'A00.0', 30, 25, 20, 15),
(1, 'A00.1', 29, 24, 19, 14),
(1, 'A00.9', 28, 23, 18, 13),
(1, 'A01.0', 27, 22, 17, 12),
(1, 'A01.1', 26, 21, 16, 15),
(1, 'A01.2', 25, 20, 15, 14),
(1, 'A01.3', 24, 19, 14, 13),
(1, 'A01.4', 23, 18, 13, 12),
(1, 'A02.0', 22, 17, 12, 11),
(1, 'A02.1', 21, 16, 11, 10);

-- --------------------------------------------------------

--
-- Table structure for table `tbl10besarranapheader`
--

CREATE TABLE `tbl10besarranapheader` (
  `id` int(11) NOT NULL,
  `bulan` varchar(2) NOT NULL,
  `tahun` varchar(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl10besarranapheader`
--

INSERT INTO `tbl10besarranapheader` (`id`, `bulan`, `tahun`) VALUES
(1, '1', '2025');

-- --------------------------------------------------------

--
-- Table structure for table `tblkecelakaandetail`
--

CREATE TABLE `tblkecelakaandetail` (
  `tblkecelakaanheaderid` int(11) NOT NULL,
  `statuspasien` int(11) NOT NULL,
  `mr` varchar(255) NOT NULL,
  `nik` varchar(16) DEFAULT NULL,
  `nama` varchar(255) NOT NULL,
  `umur` int(11) DEFAULT NULL,
  `jk` varchar(11) NOT NULL,
  `alamat` varchar(500) NOT NULL,
  `tglmsk` date NOT NULL,
  `tglklr` date NOT NULL,
  `los` int(11) NOT NULL,
  `disposisi` int(11) NOT NULL,
  `lokasikecelakaan` int(11) NOT NULL,
  `lokasikecelakaandetail` varchar(500) DEFAULT NULL,
  `diagutama` varchar(11) DEFAULT NULL,
  `diagskndr1` varchar(11) DEFAULT NULL,
  `diagskndr2` varchar(11) DEFAULT NULL,
  `diagskndr3` varchar(11) DEFAULT NULL,
  `sbbluar` varchar(10) NOT NULL,
  `statusrawat` tinyint(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblkecelakaandetail`
--

INSERT INTO `tblkecelakaandetail` (`tblkecelakaanheaderid`, `statuspasien`, `mr`, `nik`, `nama`, `umur`, `jk`, `alamat`, `tglmsk`, `tglklr`, `los`, `disposisi`, `lokasikecelakaan`, `lokasikecelakaandetail`, `diagutama`, `diagskndr1`, `diagskndr2`, `diagskndr3`, `sbbluar`, `statusrawat`) VALUES
(21, 1, '12345', '', 'Charles', 0, 'M', 'Cimahi', '0000-00-00', '0000-00-00', 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 'V28.4', 0),
(21, 1, '12345', '', 'Charlesa', 0, 'M', 'Cimahi', '0000-00-00', '0000-00-00', 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 'V28.5', 0),
(21, 1, '12345', '', 'Charles', 0, 'M', 'Cimahi', '0000-00-00', '0000-00-00', 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 'V28.4', 0),
(21, 1, '12345', '', 'Charlesa', 0, 'M', 'Cimahi', '0000-00-00', '0000-00-00', 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 'V28.5', 0),
(20, 1, '12345', '', 'Charles', 0, 'M', 'Cimahi', '0000-00-00', '0000-00-00', 0, 1, 1, NULL, 'S60.9', NULL, NULL, NULL, 'V28.4', 0),
(20, 1, '12345', '', 'Charlesa', 0, 'M', 'Cimahi', '0000-00-00', '0000-00-00', 0, 1, 1, NULL, 'S60.9', 'S60.9', NULL, NULL, 'V28.5', 0),
(20, 1, '12345', '', 'Charles', 0, 'M', 'Cimahi', '0000-00-00', '0000-00-00', 0, 1, 1, NULL, 'S60.9', NULL, NULL, NULL, 'V28.4', 0),
(20, 1, '12345', '', 'Charlesa', 0, 'M', 'Cimahi', '0000-00-00', '0000-00-00', 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 'V28.5', 0),
(22, 1, '12345', '', 'Charles', 0, 'M', 'Cimahi', '0000-00-00', '0000-00-00', 0, 1, 1, NULL, 'S60.9', NULL, NULL, NULL, 'V28.4', 0),
(22, 1, '12345', '', 'Charlesa', 0, 'M', 'Cimahi', '0000-00-00', '0000-00-00', 0, 1, 1, NULL, 'S60.9', 'S60.9', NULL, NULL, 'V28.5', 0),
(22, 1, '12345', '', 'Charles', 0, 'M', 'Cimahi', '0000-00-00', '0000-00-00', 0, 1, 1, NULL, 'S60.9', NULL, NULL, NULL, 'V28.4', 0),
(22, 1, '12345', '', 'Charlesa', 0, 'M', 'Cimahi', '0000-00-00', '0000-00-00', 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 'V28.5', 0),
(23, 1, '12345', '', 'Charles', 0, 'M', 'Cimahi', '0000-00-00', '0000-00-00', 0, 1, 1, 'lapangan gasibu', 'S60.9', NULL, NULL, NULL, 'V28.4', 0),
(23, 1, '12345', '', 'Charlesa', 0, 'M', 'Cimahi', '0000-00-00', '0000-00-00', 0, 1, 1, 'lapangan gasibu', 'S60.9', 'S60.9', NULL, NULL, 'V28.5', 0),
(23, 1, '12345', '', 'Charles', 0, 'M', 'Cimahi', '0000-00-00', '0000-00-00', 0, 1, 1, 'lapangan gasibu', 'S60.9', NULL, NULL, NULL, 'V28.4', 0),
(23, 1, '12345', '', 'Charlesa', 0, 'M', 'Cimahi', '0000-00-00', '0000-00-00', 0, 1, 1, 'lapangan gasibu', NULL, NULL, NULL, NULL, 'V28.5', 0);

-- --------------------------------------------------------

--
-- Table structure for table `tblkecelakaanheader`
--

CREATE TABLE `tblkecelakaanheader` (
  `id` bigint(20) NOT NULL,
  `bulan` varchar(2) NOT NULL,
  `tahun` varchar(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblkecelakaanheader`
--

INSERT INTO `tblkecelakaanheader` (`id`, `bulan`, `tahun`) VALUES
(20, '1', '2019'),
(21, '2', '2018'),
(22, '3', '2018'),
(23, '12', '2025');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl10besarrajalheader`
--
ALTER TABLE `tbl10besarrajalheader`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl10besarranapheader`
--
ALTER TABLE `tbl10besarranapheader`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblkecelakaanheader`
--
ALTER TABLE `tblkecelakaanheader`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl10besarrajalheader`
--
ALTER TABLE `tbl10besarrajalheader`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl10besarranapheader`
--
ALTER TABLE `tbl10besarranapheader`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblkecelakaanheader`
--
ALTER TABLE `tblkecelakaanheader`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
