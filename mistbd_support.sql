-- phpMyAdmin SQL Dump
-- version 4.3.8
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Jan 30, 2016 at 02:31 AM
-- Server version: 5.5.42-37.1
-- PHP Version: 5.4.31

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
  `entry-by` varchar(40) NOT NULL,
  `entrytime` time NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `information`
--

INSERT INTO `information` (`id`, `username`, `problem`, `location`, `datetime-local`, `mnumber`, `intercom`, `datetime-local-solve`, `problem-status`, `reported`, `disposal`, `email`, `entry-by`, `entrytime`) VALUES
(1, 'Mej Robiul Islam', 'IP Problem', 'Admin Bldg NAME', '0016-01-26 11:21:00', 1769024092, 4092, '2016-01-26 11:23:00', 'Solved', 'Rashed', 'Solved', 'mrabi77@yahoo.com', 'Rashed', '12:14:04'),
(2, 'Lec Afrin', 'Cable 10 M, New Conection', 'NSE Dept', '2016-01-26 10:10:00', 1675612885, 0, '2016-01-26 10:05:00', 'Solved', 'Mannan Khan', 'Solved', 'r2@gmail.com', 'Rashed', '12:14:27'),
(3, 'Col Salauddin Sir', 'Laptop Wifi Device hang', 'Tower-2/7', '2016-01-26 02:30:00', 1769024188, 500, '2016-01-26 03:26:00', 'Solved', 'Shome', 'Solved', 'r@gmail.com', 'Rashed', '12:15:01'),
(4, 'Lt Col Hasnain', 'Faceplate problem', 'Polash- E-10/2', '2016-01-27 16:28:00', 1535793093, 0, '2016-01-27 16:20:00', 'Solved', 'Mannan Khan', 'Solved', 'shudha86@gmail.com', 'Rashed', '12:13:49'),
(5, 'Sadiya Foreigner', 'New Connection with router', 'Osmani Female R', '2016-01-27 15:20:00', 1733347749, 0, '2016-01-27 15:40:00', 'Solved', 'Shome', 'Solved', 'r2@gmail.com', 'Rashed', '12:14:10'),
(6, 'Col Mahmud', 'Desktop New Connection', 'Tagor 1st Floor', '2016-01-27 16:10:00', 1713255399, 0, '2016-01-27 16:40:00', 'Solved', 'Shome', 'Solved', 'r2@gmail.com', 'Rashed', '12:14:15'),
(7, 'Capt Elahi', 'Conference Room Laptop Internet set', 'Admin Bldg', '2016-01-28 20:20:00', 1790198805, 0, '2016-01-28 20:40:00', 'Solved', 'Shome', '', 'r@gmail.com', 'Rashed', '10:15:10'),
(8, 'Commandant', 'internet check', 'Office', '2016-01-28 08:00:00', 1700000000, 0, '2016-01-28 08:00:00', 'Solved', '', '', 'jewel.rana56@yahoo.com', 'Jewel', '10:10:12'),
(9, 'Maj Shaharin jerin', 'User & password', 'Polash E4/1', '2016-01-28 23:30:00', 1730027421, 0, '2016-01-28 12:00:00', 'Solved', 'Mannan Khan', 'Solved', 'jewel.rana56@yahoo.com', 'Jewel', '12:15:10'),
(10, 'Maj Riasat', 'Desktop Computer Restart Automatically', 'Admin Bldg 2nd ', '2016-01-28 14:30:00', 1713371804, 0, '2016-01-28 14:45:00', 'User unavailable', 'Azmol Sir', 'Room Was locked and called user but he told me for  Next Sunday', '', 'Jagobandhu Some', '06:03:51'),
(21, 'Shibli Sir', 'Cable Tape Connect', 'T-2/9 Floor', '2016-01-28 10:30:00', 1717112517, 0, '2016-01-28 10:40:00', 'Solved', 'Mannan', 'Solved', 'r2@gmail.com', 'Rashidul Hossain', '07:05:10'),
(22, 'Tower-2', 'Faceplate Problem', '9 Floor/ 10 Flo', '2016-01-28 10:40:00', 1623149414, 0, '2016-01-28 14:40:00', 'Solved', 'Mannan', 'Nazrul sir Room Cable Problem,\r\nin Wall..', 'r2@gmail.com', 'Rashidul Hossain', '07:10:37'),
(23, 'Jagobandhu Some', 'Laptop IP problem', 'Server Room', '2016-01-29 23:02:00', 1712984961, 337, '2016-01-29 23:02:00', 'Solved', 'Mannan Khan', 'MAC Changed', 'jagobandhusome@gmail.com', 'Jagobandhu Some', '12:13:00'),
(24, 'Brig Gen Kamal', 'Office Software Problem', 'Bokul 2nd Floor', '2016-01-29 10:00:00', 1, 0, '2016-01-29 10:30:00', 'Work in progress', 'Mannan Khan', 'N/A', '', 'Rashidul Hossain', '10:56:34'),
(25, 'Mej Ashif', 'User id Disabled', 'Polash E13/2', '2016-01-30 10:50:00', 1769762278, 0, '2016-01-30 11:05:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Rashidul Hossain', '11:08:01'),
(26, 'Library', 'Fiber has Downed. need a fiber team,', 'Library', '2016-01-30 11:00:00', 1914208028, 0, '2016-01-30 11:10:00', 'Work in progress', 'Mannan Khan', 'Solve will be hurry up', '', 'Rashidul Hossain', '12:15:44');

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
-- AUTO_INCREMENT for table `information`
--
ALTER TABLE `information`
  MODIFY `id` int(5) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=27;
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
