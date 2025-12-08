-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 08, 2025 at 04:28 PM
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

-- --------------------------------------------------------

--
-- Table structure for table `tbl10besarrajalheader`
--

CREATE TABLE `tbl10besarrajalheader` (
  `id` int(11) NOT NULL,
  `bulan` varchar(2) NOT NULL,
  `tahun` int(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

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

-- --------------------------------------------------------

--
-- Table structure for table `tbl10besarranapheader`
--

CREATE TABLE `tbl10besarranapheader` (
  `id` int(11) NOT NULL,
  `bulan` varchar(2) NOT NULL,
  `tahun` varchar(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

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

-- --------------------------------------------------------

--
-- Table structure for table `tblkecelakaanheader`
--

CREATE TABLE `tblkecelakaanheader` (
  `id` bigint(20) NOT NULL,
  `bulan` varchar(2) NOT NULL,
  `tahun` varchar(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `xrsid` varchar(10) DEFAULT NULL,
  `secretkey` varchar(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl10besarranapheader`
--
ALTER TABLE `tbl10besarranapheader`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tblkecelakaanheader`
--
ALTER TABLE `tblkecelakaanheader`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
