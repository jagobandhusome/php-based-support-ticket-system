-- phpMyAdmin SQL Dump
-- version 4.3.8
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Jan 27, 2016 at 04:39 AM
-- Server version: 5.5.42-37.1
-- PHP Version: 5.4.23

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `mistbd_support`
--

-- --------------------------------------------------------

--
-- Table structure for table `administrator`
--

CREATE TABLE IF NOT EXISTS `administrator` (
  `id` int(11) NOT NULL,
  `name` varchar(20) NOT NULL,
  `office-id` varchar(6) NOT NULL,
  `email` varchar(30) NOT NULL,
  `designation` varchar(15) NOT NULL,
  `mobile` int(15) NOT NULL,
  `password` varchar(200) NOT NULL,
  `active` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `information`
--

CREATE TABLE IF NOT EXISTS `information` (
  `id` int(5) NOT NULL,
  `username` varchar(20) NOT NULL,
  `problem` varchar(100) NOT NULL,
  `location` varchar(15) NOT NULL,
  `datetime-local` datetime NOT NULL,
  `mnumber` int(15) NOT NULL,
  `intercom` int(5) NOT NULL,
  `datetime-local-solve` datetime NOT NULL,
  `problem-status` varchar(30) NOT NULL,
  `reported` varchar(30) NOT NULL,
  `disposal` varchar(200) NOT NULL,
  `email` varchar(30) NOT NULL,
  `by` int(2) NOT NULL,
  `entrytime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `information`
--

INSERT INTO `information` (`id`, `username`, `problem`, `location`, `datetime-local`, `mnumber`, `intercom`, `datetime-local-solve`, `problem-status`, `reported`, `disposal`, `email`, `by`, `entrytime`) VALUES
(24, 'Mej Robiul Islam', 'IP Problem', 'Admin Name Dept', '0016-01-26 11:21:00', 1769024092, 4092, '2016-01-26 11:23:00', 'Solved', 'Rashed', 'no', 'mrabi77@yahoo.com', 0, '0000-00-00 00:00:00'),
(25, 'Lec Afrin', 'Cable 10 M, New Conection', 'NSE Dept', '2016-01-26 10:10:00', 1675612885, 1, '2016-01-26 10:05:00', 'Solved', 'Rashed', 'no', 'r2@gmail.com', 0, '0000-00-00 00:00:00'),
(26, 'Cornel Salauddin Sir', 'Laptop Wifi Device hang', 'Tower-2/7 (offi', '2016-01-26 02:30:00', 1769024188, 1, '2016-01-26 03:26:00', 'Solved', 'Rashed', 'no', 'r@gmail.com', 0, '0000-00-00 00:00:00'),
(27, 'Lef Cor Hasnain', 'Faceplate problem', 'Polash- E-10/2', '2016-01-27 16:28:00', 1535793093, 0, '2016-01-27 16:20:00', 'Solved', 'Rashed', '', 'shudha86@gmail.com', 0, '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `status`
--

CREATE TABLE IF NOT EXISTS `status` (
  `id` int(5) NOT NULL,
  `problem-status` varchar(30) NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `status`
--

INSERT INTO `status` (`id`, `problem-status`) VALUES
(1, 'Solved'),
(2, 'Work in progress'),
(3, 'Hardware replacement req'),
(4, 'Decission sought'),
(5, 'User unavailable');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE IF NOT EXISTS `users` (
  `id` int(11) NOT NULL,
  `username` varchar(30) NOT NULL,
  `password` varchar(200) NOT NULL,
  `active` tinyint(4) NOT NULL,
  `email` varchar(50) NOT NULL,
  `mobile-no` int(15) NOT NULL,
  `designation` varchar(30) NOT NULL,
  `category` int(11) NOT NULL,
  `full-name` varchar(30) NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `active`, `email`, `mobile-no`, `designation`, `category`, `full-name`) VALUES
(1, 'shome', 'c7ad44cbad762a5da0a452f9e854fdc1e0e7a52a38015f23f3eab1d80b931dd472634dfac71cd34ebc35d16ab7fb8a90c81f975113d6c7538dc69dd8de9077ec', 1, 'jagobandhusome@gmail.com', 1712984961, 'Sub Assistant Engineer', 1, 'Jagobandhu Some'),
(2, 'salahuddin', 'acbcdf5ad68e453224fccf3fc084656cebab8d611cfaaefaebaf6e3b4345c28290af876a0ceae871b6ecaac4bc6c98f2bb790bdcb2bf6ee87a1733425dcfba3b', 1, 'opu_bka@yahoo.com', 1769024188, 'Director, ICT', 1, 'Abu Zafor Mohammad Salahuddin'),
(3, 'r2rashidul', '916e7c5dc81fa2c2dff04e114824c4f662cc5a61df7fe6fb65113393e6db26849d93cd52c0ebef71025ed586991fdcea0a5d7a216851923313b7130ff8eaef1a', 1, 'r2rashidul@gmail.com', 1721018585, 'Technical Executive', 1, 'Rashidul Hossain'),
(4, 'azmal', '09ae794eca713625f79af15b5b884c010905538fc60dbc2c8e2a64c7a9db9f89500e1308ba92fee07b8926d036edb01c7a3ef9811909b03296ed1f6c7f49a9d4', 1, 'azmal1002@yahoo.com', 1769023938, 'Mant. Engineer', 1, 'Azmal Hossain'),
(5, 'jewel', '2738e37692222dc34f1c113f26feaaca6c3e10e279e54e72f224b25ff0db38e2f05059b25e55a4436425a44ea39a5a9e7ee78b5f704ffb3ea9d56202c056dea9', 1, 'jewel.rana56@yahoo.com', 1737362427, 'Techintian', 1, 'Jewel Rana');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `administrator`
--
ALTER TABLE `administrator`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `information`
--
ALTER TABLE `information`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `status`
--
ALTER TABLE `status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `administrator`
--
ALTER TABLE `administrator`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT for table `information`
--
ALTER TABLE `information`
  MODIFY `id` int(5) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=28;
--
-- AUTO_INCREMENT for table `status`
--
ALTER TABLE `status`
  MODIFY `id` int(5) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=6;
--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=6;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
