-- phpMyAdmin SQL Dump
-- version 4.3.8
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Feb 13, 2016 at 11:52 PM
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
) ENGINE=InnoDB AUTO_INCREMENT=145 DEFAULT CHARSET=latin1;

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
(26, 'Library', 'Fiber has Downed. need a fiber team,', 'Library', '2016-01-30 11:00:00', 1914208028, 0, '2016-01-30 11:10:00', 'Work in progress', 'Mannan Khan', 'Solve will be hurry up', '', 'Rashidul Hossain', '12:15:44'),
(27, 'Fatema', 'Switch Power Off', 'Polash E12/1', '2016-01-30 20:00:00', 1720141924, 0, '2016-01-30 21:10:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Rashidul Hossain', '09:55:08'),
(28, '	Brig Gen Kamal', 'internat problea', '	Bokul 2nd Floo', '2016-01-30 10:00:00', 17, 0, '2016-01-30 10:15:00', 'Solved', 'Mannan Khan', 'NO Problem', 'jewel.rana56@yahoo.com', 'Jewel Rana', '08:25:57'),
(29, 'Tashfiq ', 'Router Problem', 'Osmany Ext:C', '2016-01-30 15:00:00', 1721018585, 0, '2016-01-30 16:00:00', 'Solved', '', 'Solved', 'jewel.rana56@yahoo.com', 'Jewel Rana', '08:35:55'),
(30, 'Mamun', 'Connector Problem', 'Osmani R-419', '2016-01-31 11:20:00', 1766135307, 0, '2016-01-31 11:35:00', 'Solved', 'Mannan', 'Solved', 'mistmamun2015@gmail.com', 'Rashidul Hossain', '11:35:42'),
(31, 'Sharif', 'Router Configure Rong', 'Osmani Stantion', '0006-03-01 12:00:00', 1787378199, 0, '2016-03-01 12:25:00', 'Solved', 'Mannan Khan', 'Solved', 'sharifmisteece13@gmail.com', 'Rashidul Hossain', '12:27:49'),
(35, 'Lec Sajib S&h', 'new canacktion', 'Office', '2016-01-31 13:00:00', 1, 0, '2016-01-31 13:15:00', 'Solved', '', 'ok', 'jewel.rana56@yahoo.com', 'Jewel Rana', '01:18:33'),
(37, 'Commandent', 'Chak ', 'Office', '2016-01-31 08:00:00', 1737, 0, '2016-01-31 08:00:00', 'Solved', '', 'no problem', 'jewel.rana56@yahoo.com', 'Jewel Rana', '02:56:17'),
(38, 'Billal', 'New canacktion', 'PBAX Lab', '2016-02-01 10:00:00', 17, 0, '2016-02-01 10:30:00', 'Solved', 'Mannan Khan', 'OK', 'jewel.rana56@yahoo.com', 'Jewel Rana', '12:06:07'),
(39, 'Comdt MIST', 'Schedule Internet Check', 'Office', '0000-00-00 00:00:00', 1769023802, 0, '0000-00-00 00:00:00', 'Solved', 'Mannan', 'OK', 'jewel.rana56@yahoo.com', 'Jewel Rana', '10:18:02'),
(40, 'Maj Mamun Dq', 'New Connection', 'Office', '2002-02-16 09:30:00', 1769023822, 0, '2002-02-16 09:50:00', 'Solved', 'Mannan', 'Ok', 'jewel.rana56@yahoo.com', 'Jewel Rana', '10:31:00'),
(41, 'Had IPE', 'PC time found not OK', 'Office T2 10F', '0000-00-00 00:00:00', 1712288965, 0, '0000-00-00 00:00:00', 'Solved', 'Mannan', 'OK', 'jewel.rana56@yahoo.com', 'Jewel Rana', '10:35:33'),
(42, 'Prof Mahboob ', 'Laptop Wifi PROBLEM', 'CSE Dept, 8th F', '2016-02-02 09:09:00', 1919727111, 0, '2016-02-02 09:20:00', 'Solved', 'Azmal Sir', '', '1@1.com', 'Jagobandhu Some', '11:48:47'),
(43, 'Head CSE', 'IP', 'T1 8F', '2002-02-16 11:30:00', 17, 0, '2002-02-16 11:50:00', 'Solved', 'No', 'OK', 'jewel.rana56@yahoo.com', 'Jewel Rana', '01:41:02'),
(44, 'Capt Muntahith', 'Conection problem', 'BOQ 505/204', '0000-00-00 00:00:00', 1759990432, 0, '0000-00-00 00:00:00', 'Solved', 'Arif', 'Solved', 'mmceorvin@gmail.com', 'Rashidul Hossain', '04:52:40'),
(45, 'Mej Nazrul', 'Router Hang', 'Polash E 11/2', '2016-02-02 14:50:00', 1725560099, 0, '2016-02-02 15:50:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '05:55:24'),
(46, 'Laibarary', 'Utp cabal problem', 'Laibarary', '2016-02-03 08:15:00', 17, 0, '2016-02-03 08:30:00', 'Solved', 'Shome', 'Ok', 'jewel.rana56@yahoo.com', 'Jewel Rana', '11:14:55'),
(47, 'Maj Mamun Dq', 'Wifi Problem', 'Admin bill', '2016-02-03 09:00:00', 17, 0, '2016-02-03 09:30:00', 'User unavailable', 'Mannan', 'User unavailable', 'jewel.rana56@yahoo.com', 'Jewel Rana', '11:19:13'),
(48, 'Librarian Sir', 'EPSON POS Printer setup', 'Library', '2016-02-03 07:55:00', 1715116188, 0, '2016-02-03 08:10:00', 'Solved', 'Azmal Sir', 'Complex printer and barcode scanner. Cable problem. Need to change USB cable.', '', 'Jagobandhu Some', '11:43:04'),
(49, 'Mej Kaji Ashif', 'Conection Luj', 'T-1 #R917', '2016-02-03 13:30:00', 1, 1, '2016-02-03 13:50:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Rashidul Hossain', '01:52:05'),
(50, 'Com Enayet', 'Tagor Switch OFF', 'WorkShop', '0000-00-00 00:00:00', 1711589746, 0, '0000-00-00 00:00:00', 'Solved', 'Zafor', 'Solved', '', 'Rashidul Hossain', '05:30:53'),
(51, 'Laibrary', 'Browser & Hardware Problem', 'Laybrary', '2016-02-04 10:10:00', 1, 0, '2016-02-04 10:20:00', 'Work in progress', 'Zafor Sadek', '', '', 'Rashidul Hossain', '11:00:57'),
(52, 'Supryo', 'New Conection', 'T-2 /2nd Floor', '2016-04-01 09:00:00', 1, 0, '2016-02-04 09:20:00', 'Solved', 'Shome', 'NEW Conection Laptop. Cell Phone\r\nBOQ 14/123', '', 'Rashidul Hossain', '11:08:54'),
(53, ' Prof Shoma Huq', 'IP Disable', 'T-1/9', '2004-01-16 11:30:00', 1, 0, '2004-01-16 11:50:00', 'Solved', 'Shome', 'Solved', '', 'Rashidul Hossain', '11:44:41'),
(54, 'Col Zubaer', 'New Connection', 'T-2/9', '2004-02-16 12:00:00', 1769018388, 0, '2004-02-16 12:10:00', 'Solved', 'Shome', 'Solved', '', 'Rashidul Hossain', '12:12:07'),
(55, 'Capt Taniya', 'Cable 10 M, New Conection', 'Lady BOQ-305', '2016-02-04 12:30:00', 1, 0, '2016-02-04 13:00:00', 'Decission sought', 'Switch need', '', '', 'Rashidul Hossain', '01:42:50'),
(56, 'Capt Muntahid', 'Acces poent Hang', 'BOQ 505/204', '2016-02-04 20:00:00', 1759990432, 0, '2016-02-04 20:27:00', 'Solved', 'Mannan', 'Solved', '', 'Rashidul Hossain', '08:21:45'),
(57, 'Mashrur', 'Switch Power off', 'Osmani hall mal', '2016-02-05 10:00:00', 1719486439, 0, '2016-02-05 11:00:00', 'Solved', '', 'Solved', '', 'Rashidul Hossain', '11:09:10'),
(58, 'BOQ', 'Switch Cable Problem', 'Boq 505/206', '2016-02-05 09:20:00', 1, 0, '2016-02-05 09:40:00', 'Solved', '', '', '', 'Rashidul Hossain', '11:10:56'),
(59, 'Mumu', 'Switch Power off', 'Osmani hall fem', '2016-02-05 11:00:00', 1927096282, 0, '2016-02-05 11:50:00', 'Solved', '', 'Solved', '', 'Rashidul Hossain', '11:58:13'),
(60, 'Capt Raihan', 'Werless Router Hang', 'BOQ 16/309', '2016-02-05 12:00:00', 1769555588, 0, '2016-02-05 12:15:00', 'Solved', '', 'Solved', '', 'Rashidul Hossain', '07:29:41'),
(61, 'Forenar', 'new connection', 'Osmani hall R-4', '2076-06-02 10:30:00', 1701, 0, '2016-02-06 10:50:00', 'Solved', 'Azmal Sir', 'Solved', '', 'Rashidul Hossain', '01:40:38'),
(62, 'Osmani hall 314', 'Connector Connect ware', 'Osmani hall 314', '2016-02-06 14:30:00', 1, 0, '2016-02-06 15:00:00', 'Solved', '', 'Solved', '', 'Rashidul Hossain', '05:59:42'),
(63, 'Osmani hall 217', 'internet problem', 'Osmani hall 217', '2016-02-06 14:40:00', 1, 0, '2016-02-06 16:20:00', 'Solved', '', 'Solved', '', 'Rashidul Hossain', '06:01:40'),
(64, 'Mej Sadman', 'Dialop missing', '505/308', '2016-02-06 17:20:00', 1556778651, 0, '2016-02-06 17:40:00', 'Solved', '', 'Solved', '', 'Rashidul Hossain', '06:05:54'),
(65, 'S.M.Ziauddin', 'ianer net problaem', 'Osmany Hall,612', '2016-02-06 20:05:00', 2, 0, '2016-02-06 20:33:00', 'Solved', '', 'Solved', '', 'Rashidul Hossain', '08:56:34'),
(66, 'Maj Abdullah', 'New Connection And dialop create', 'BOQ 16/101', '0000-00-00 00:00:00', 1716596124, 0, '0000-00-00 00:00:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '03:27:14'),
(67, 'Maj Najeeb', 'New Connection And dialop create', 'BOQ 16/220', '0000-00-00 00:00:00', 1733337878, 0, '0000-00-00 00:00:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '03:29:12'),
(68, 'Afshana', 'Dialop Missing', 'osmani hall fw', '0000-00-00 00:00:00', 1990042390, 0, '0000-00-00 00:00:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '04:09:44'),
(69, 'juthi', 'Dialop Missing', 'osmani hall fw ', '0000-00-00 00:00:00', 1858142080, 0, '0000-00-00 00:00:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '04:13:14'),
(70, 'Naymur', 'Mac problem', 'Osmani hall 213', '2016-02-07 16:00:00', 1789084319, 0, '2016-02-07 16:30:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '04:36:29'),
(71, 'Sakib', 'Conector ', 'osmani hall 212', '2016-02-07 16:10:00', 1754, 0, '2016-02-07 16:20:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '04:38:14'),
(72, 'Mahmudul Hoque', 'Router User name Password worng', 'osmani hall 217', '2016-02-07 16:30:00', 1758189533, 0, '2016-02-07 16:50:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '04:51:51'),
(73, 'Maj Mustafiz', 'Dialop Problem', 'BOQ 16/104', '2016-02-07 17:00:00', 1713143388, 0, '2016-02-07 17:26:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '05:27:01'),
(74, 'Capt Mostofa', 'New conection & Dialop', 'BOQ 16/310', '2016-02-07 19:50:00', 1722727262, 0, '2016-02-07 20:00:00', 'Solved', 'Arif', 'Solved', 'mostofa2100@gmail.com', 'Rashidul Hossain', '08:05:55'),
(75, 'Md. Tariq Mannan Ano', 'Md. Tariq Mannan Anon', 'BOQ 16/302', '2016-02-07 19:00:00', 1735074707, 0, '2016-02-07 20:00:00', 'Solved', 'Arif', 'Solved', 'Tarieq.anon68@outlook.com', 'Rashidul Hossain', '08:06:41'),
(76, 'Capt Nakib', 'New connection & dialop', 'BOQ 16/306', '2016-02-07 19:00:00', 1737392134, 0, '2016-02-07 20:10:00', 'Solved', 'Arif', 'Solved', 'nakibhassan8127@gmail.com', 'Rashidul Hossain', '08:08:48'),
(77, 'Maj Mahbub', 'New Dialop Create & Connection', 'BOQ 16/320', '0000-00-00 00:00:00', 1747799444, 0, '0000-00-00 00:00:00', 'Solved', '', 'Solved', '', 'Rashidul Hossain', '10:53:13'),
(78, 'Fokrul', 'New Connection', 'Osmani hall 313', '2016-02-08 14:00:00', 1789783965, 0, '2016-02-08 14:10:00', 'Solved', '', 'Solved', '', 'Rashidul Hossain', '02:15:41'),
(79, 'Lef Cornel Jahangir', 'Cable 7 miter and new connection', 'Tower 2/9 f', '2016-02-08 21:00:00', 1, 0, '2016-02-08 21:30:00', 'Solved', '', 'Solved', '', 'Rashidul Hossain', '02:17:40'),
(80, 'Library', 'Cabal problem & new Conection 2 Pc', 'Library', '0000-00-00 00:00:00', 17, 0, '0000-00-00 00:00:00', 'Solved', 'Mannan', ' Ok', 'jewel.rana56@yahoo.com', 'Jewel Rana', '04:37:39'),
(81, 'Lec Mowa Cse', 'IP&mac', 'T1 8F', '0000-00-00 00:00:00', 17, 0, '0000-00-00 00:00:00', 'Solved', 'Mannan', 'Ok', 'jewel.rana56@yahoo.com', 'Jewel Rana', '04:40:37'),
(82, 'Col Salauddin', 'Labtop lan card problem', 'T2 7F', '0000-00-00 00:00:00', 17, 0, '0000-00-00 00:00:00', 'Solved', 'Mannan', 'Ok', 'jewel.rana56@yahoo.com', 'Jewel Rana', '04:46:30'),
(83, 'Asst Prof Masud Jaha', 'Mobile Mac Problem', 'T1 9F', '0000-00-00 00:00:00', 17, 0, '0000-00-00 00:00:00', 'Solved', 'Mannan', 'Ok', 'jewel.rana56@yahoo.com', 'Jewel Rana', '04:51:23'),
(84, 'Boq 14&16&505', 'All Bldg internat Chak', 'Boq 14&16&505', '0000-00-00 00:00:00', 17, 0, '0000-00-00 00:00:00', 'Solved', 'Azmal Sir', 'Ok', 'jewel.rana56@yahoo.com', 'Jewel Rana', '05:08:03'),
(85, 'Dr MD Towhid', 'Cable Room Shifting', 'Shapla C-5', '2016-02-08 19:02:00', 17, 0, '2016-02-08 20:00:00', 'Solved', 'Rashed', 'Solved', '', 'Jewel Rana', '10:17:19'),
(86, 'Lt Col Mahabub', 'Router Hang', 'Shapla C-10', '2016-02-08 18:00:00', 17, 0, '2016-02-08 19:20:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Jewel Rana', '10:19:31'),
(87, 'BOQ ', 'Speed Slow & DisConnect', 'BOQ 505/403', '2016-02-08 20:30:00', 1718589128, 0, '2016-02-08 21:00:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Jewel Rana', '10:21:36'),
(88, 'BOQ 16', 'Drasing', 'BOQ 16', '2016-02-08 16:30:00', 17, 0, '2016-02-08 18:00:00', 'Solved', 'Shome', 'Solved', '', 'Jewel Rana', '10:23:53'),
(89, 'Capt Towhid', 'Mac Problem', 'T-2 10 Floor', '2016-02-09 09:00:00', 1, 0, '2016-02-09 09:20:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Jewel Rana', '10:25:49'),
(90, 'Lec Jawad', 'IP Problem', 'T-2 10 Floor', '2016-02-09 09:30:00', 1, 0, '2016-02-09 10:00:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Jewel Rana', '10:27:08'),
(91, 'Brig Saljar', 'Switch Power off', 'T-2 7 Floor', '2016-02-09 09:15:00', 1, 0, '2016-02-09 10:30:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Jewel Rana', '10:29:59'),
(92, 'mej Mahabub', 'Dialop Problem', 'BOQ 16', '2016-02-08 19:30:00', 1733337876, 0, '2016-02-08 20:00:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '11:05:24'),
(93, '505/210', 'Signa problem', '505/210', '2016-02-08 22:00:00', 1, 0, '2016-02-08 22:10:00', 'Solved', '', '', '', 'Rashidul Hossain', '11:08:10'),
(94, 'Osmani hall', ' Student 15 user created', 'Office', '2016-02-08 08:30:00', 1, 0, '2016-02-08 13:00:00', 'Solved', 'Office', 'Solved', '', 'Rashidul Hossain', '11:10:22'),
(95, 'Osmani hall', 'Mac problem 4 user', 'osmani hall 212', '2016-02-08 19:20:00', 1735926350, 0, '2016-02-08 22:00:00', 'Solved', '', 'Solved', '', 'Rashidul Hossain', '11:12:38'),
(96, 'Tower 1/9', 'New Pc connection And 10 miter Cable', 'Tower 1/9 offic', '2016-02-08 11:00:00', 1, 0, '2016-02-08 11:30:00', 'Decission sought', 'Mannan Khan', 'Main line switch 7 floor, there port has not line up.\r\nits not solved', '', 'Rashidul Hossain', '11:19:11'),
(97, 'EECE office', 'Faceplate Problem', 'EECE office', '2016-02-08 09:00:00', 1738074230, 0, '2016-02-08 10:00:00', 'Solved', 'Office', 'Solved', '', 'Rashidul Hossain', '11:21:24'),
(98, 'Admin', 'Connection switch luj', 'Admin Ali Sir r', '2016-02-08 11:20:00', 1, 0, '2016-02-08 23:30:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Rashidul Hossain', '11:24:52'),
(99, 'Room No 221', 'Rj 45 canacktor', 'Admin bill', '2016-02-09 11:00:00', 1, 0, '2016-02-09 12:00:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Jewel Rana', '12:27:55'),
(100, 'Lec Zakir', 'New Connection with Cabal 10 M', 'T-2 7 Floo6', '2016-02-09 13:00:00', 1, 0, '2016-02-09 13:30:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Jewel Rana', '01:35:28'),
(101, 'PME G2', 'New Connection ', 'T-1 7F', '2016-02-09 13:30:00', 1, 0, '2016-02-09 14:00:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Jewel Rana', '02:49:26'),
(102, 'Lec  Raneia', 'Pc Cange', 'T-1-8F', '2016-02-09 14:10:00', 1, 0, '2016-02-09 14:50:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Jewel Rana', '02:52:15'),
(103, 'Capt Imran', 'Net slow', '505/202', '0000-00-00 00:00:00', 1769058413, 0, '0000-00-00 00:00:00', 'Solved', '', 'Solved', '', 'Rashidul Hossain', '09:35:57'),
(104, 'Capt Mahmuda', 'Cable 5 miter & connection', 'Polash E-11/1', '2016-02-09 16:00:00', 1686751325, 0, '2016-02-09 16:20:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '11:40:35'),
(105, 'BOQ', 'internet problem But room lock', 'Boq 16/313', '2016-02-09 15:00:00', 1, 0, '2016-02-09 15:10:00', 'Decission sought', 'Arif', '', '', 'Rashidul Hossain', '11:43:21'),
(106, 'Capt Mostafiz', 'Dialop Problem', 'BOQ 16/104', '2016-02-09 15:00:00', 1713143388, 0, '2016-02-09 15:50:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '11:48:10'),
(107, 'Maj Jannatul', 'Router Hang', 'Polash E7/2', '2016-02-09 15:00:00', 1, 0, '2016-02-09 15:40:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '11:51:06'),
(108, 'Stantion C', 'Router Seting', 'DOHS 291/7-Floo', '2016-02-09 18:00:00', 1749109990, 0, '2016-02-09 19:00:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '11:53:55'),
(109, 'Stantion C', 'Router Configaration', 'DOHS 291/6-Floo', '2016-02-09 18:00:00', 1749109990, 0, '2016-02-09 19:10:00', 'Solved', 'Arif', '& all Floor net check, 1st Floor Router Configar', '', 'Rashidul Hossain', '11:57:02'),
(110, 'Stantion A', '6th Floor Router Configer& All floor net check', 'DOHS Stantion A', '2016-02-09 20:00:00', 1, 0, '2016-02-09 20:30:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '11:59:57'),
(111, 'Capt Shakib', 'Cable Connection', '505/210', '2016-02-09 16:00:00', 1769024010, 0, '2016-02-09 22:30:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '12:02:25'),
(112, 'BOQ', 'Conector & New Connection', 'BOQ 14/401', '2016-02-09 15:40:00', 1, 0, '2016-02-09 16:00:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '12:04:49'),
(113, 'BOQ', 'Dialop Problem', 'BOQ 14/402', '2016-02-09 15:00:00', 1, 0, '2016-02-09 16:10:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '12:06:32'),
(114, 'BOQ', 'Cable Connection & Router ConFigar', 'BOQ 14/224', '2016-02-09 17:00:00', 1, 0, '2016-05-20 17:30:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '12:08:34'),
(115, 'polash', 'no internet', 'polash E11/2', '2016-02-09 18:00:00', 1, 0, '2016-02-09 18:20:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '12:10:32'),
(116, 'capt Sadman', 'Router Range Problem', '505/308', '2016-02-09 16:00:00', 1, 0, '2016-02-09 16:01:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '12:12:11'),
(117, 'Osmani', 'Dialop Problem', 'Osmani hall 612', '2016-02-09 21:00:00', 1, 0, '2016-02-09 21:10:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '12:13:52'),
(118, 'Ashiq', 'New Dialop Create', '14', '2016-02-09 16:00:00', 1, 0, '2016-02-09 16:20:00', 'Solved', 'Arif', 'Solved', '', 'Rashidul Hossain', '12:15:21'),
(119, 'Dr Alamgir ME Dept', 'Faspalat', 'T-2 10 Floor', '2016-02-10 08:30:00', 1, 0, '2016-02-10 08:40:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Jewel Rana', '08:47:56'),
(120, 'Mohaimin Billah', 'Floor Switch Power off', 'Polash E-1/1', '2016-02-10 15:00:00', 1678022444, 0, '2016-02-10 15:30:00', 'Solved', 'Shome', 'Solved', '', 'Rashidul Hossain', '08:54:02'),
(121, 'Mej Mahabub', 'Cable Problem', 'Shapla C-15', '2016-02-10 20:20:00', 1, 0, '2016-02-10 22:00:00', 'Solved', 'Shome', 'Solved', '', 'Rashidul Hossain', '08:56:26'),
(122, 'Fahim', 'Connection Problem', 'Osmani hall 515', '2016-02-10 19:20:00', 1, 0, '2016-02-10 19:30:00', 'Solved', 'Shome', 'Solved', '', 'Rashidul Hossain', '08:58:27'),
(123, 'Nafiz', 'Cable Connection', 'osmani hall', '2016-02-10 19:00:00', 1, 0, '2016-02-10 19:30:00', 'Solved', 'Shome', 'Solved', '', 'Rashidul Hossain', '09:01:46'),
(124, 'Bulbul', 'Conector Change', 'Osmani hall 515', '2016-02-10 19:20:00', 1, 0, '2016-02-10 19:30:00', 'Solved', 'Shome', 'Solved', '', 'Rashidul Hossain', '09:11:24'),
(125, 'Shakil', 'New Dialop Create', 'Osmani hall 515', '2016-02-10 20:00:00', 1, 0, '2016-02-10 20:10:00', 'Solved', 'Shome', 'Solved', '', 'Rashidul Hossain', '09:18:02'),
(126, 'osmani hall', 'Not Conect dialop But data rechive and not browser internet', 'Osmani hall 516', '2016-02-10 20:30:00', 1, 0, '2016-02-10 21:00:00', 'Work in progress', 'Shome', 'not solved , ', '', 'Rashidul Hossain', '09:23:40'),
(127, 'Let Cor Mahabub', 'IP Problem', 'Toter 1 mahabub', '0000-00-00 00:00:00', 1, 0, '0000-00-00 00:00:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Rashidul Hossain', '11:21:44'),
(128, 'Boq', 'connection Problem', 'BOQ 14/316', '2016-02-11 14:00:00', 1769000743, 0, '2016-02-11 14:20:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Rashidul Hossain', '10:42:04'),
(129, 'WorkShop', 'internet Problem', 'Workshop', '2016-02-11 14:20:00', 1, 0, '2016-02-11 14:40:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Rashidul Hossain', '10:43:47'),
(130, 'Capt Imran', 'Faceplate Problem', 'Tower1/ room-71', '2016-02-11 22:20:00', 1, 0, '2016-02-11 13:30:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Rashidul Hossain', '10:45:53'),
(131, 'MD. NAZMUL ISLAM', 'Cable problem', 'osmani hall 813', '2016-02-12 17:00:00', 1761283300, 0, '2016-02-12 18:37:00', 'Solved', '', 'Solved', '', 'Rashidul Hossain', '06:37:25'),
(132, 'Mej Mahbub', 'Router Configer Problem', 'Togor 3rd Folor', '2016-02-12 18:00:00', 1769024138, 0, '2016-02-12 19:30:00', 'Solved', '', 'Solved', '', 'Rashidul Hossain', '07:33:10'),
(133, 'Mashrur', 'Dialop Connection Problem', 'BOQ 14/217', '2013-02-16 00:00:00', 1612100694, 0, '2013-02-16 00:00:00', 'Solved', '', 'Solved', '', 'Rashidul Hossain', '12:41:39'),
(134, 'Intekhab', 'Dialop Problem', 'BOQ 14/215', '0000-00-00 00:00:00', 1675248632, 0, '0000-00-00 00:00:00', 'Solved', '', 'Solved', '', 'Rashidul Hossain', '12:43:01'),
(135, 'Ashraful Alam', 'Internet Problem', 'Osmani hall 217', '2016-02-13 14:00:00', 1521486072, 0, '2016-02-13 14:29:00', 'Solved', '', 'Solved', '', 'Rashidul Hossain', '02:29:52'),
(136, 'Abul khair', 'Internet Connection Problem', 'Osmani hall-618', '2016-02-13 14:20:00', 1758669181, 0, '2016-02-13 14:38:00', 'Solved', '', 'Solved', '', 'Rashidul Hossain', '02:38:10'),
(137, 'Capt Nowrin', 'Up Link', 'Polash E2/1', '2016-02-11 15:30:00', 1, 0, '2016-02-11 18:00:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Jewel Rana', '09:03:05'),
(138, 'Maj Tarek', 'Up Link', 'Polash E2/2', '2016-02-11 15:00:00', 17, 0, '2016-02-11 18:00:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Jewel Rana', '09:05:27'),
(139, 'Capt Taniya', 'New canacktion', 'Lady BOQ-540 R ', '2016-02-11 16:00:00', 1, 0, '2016-02-11 16:30:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Jewel Rana', '09:21:37'),
(140, 'Aysha', 'Rj 45 canacktor& labtop', 'Osmani Female R', '2016-02-11 16:00:00', 1, 0, '2016-02-11 17:00:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Jewel Rana', '09:23:40'),
(141, 'Osmani hall ', 'New canacktion 3 ', 'Osmani hall ', '2016-02-11 17:00:00', 17, 0, '2016-02-11 17:45:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Jewel Rana', '09:26:40'),
(142, 'BA 8924', 'Speed Slow & DisConnect', 'BOQ 505', '2016-02-11 18:00:00', 17, 0, '2016-02-11 18:30:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Jewel Rana', '09:29:15'),
(143, 'ag sub lt  Tamanna ', 'New canacktion', 'BL540 R 504', '2016-02-11 18:00:00', 17, 0, '2016-02-11 19:00:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Jewel Rana', '11:48:24'),
(144, 'ag sub lt  Tamanna ', 'New canacktion', 'BL540 R 504', '2016-02-11 18:00:00', 17, 0, '2016-02-11 19:00:00', 'Solved', 'Mannan Khan', 'Solved', '', 'Jewel Rana', '11:49:40');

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
  `hash` varchar(200) NOT NULL DEFAULT '0',
  `active` tinyint(4) NOT NULL,
  `email` varchar(50) NOT NULL,
  `mobile-no` int(15) NOT NULL,
  `designation` varchar(30) NOT NULL,
  `category` int(11) NOT NULL,
  `full-name` varchar(30) NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `hash`, `active`, `email`, `mobile-no`, `designation`, `category`, `full-name`) VALUES
(1, 'shome', 'c7ad44cbad762a5da0a452f9e854fdc1e0e7a52a38015f23f3eab1d80b931dd472634dfac71cd34ebc35d16ab7fb8a90c81f975113d6c7538dc69dd8de9077ec', '8d89aa701de5a35b24cfadbd2088986ae13311d1a7c63abe5c780c62bc939a0577c3a78cf7ee4951c1b09f6849074c21ca1f7023e89bee683c1dbb2134a984d0', 1, 'jagobandhusome@gmail.com', 1712984961, 'Sub Assistant Engineer', 1, 'Jagobandhu Some'),
(2, 'salahuddin', 'acbcdf5ad68e453224fccf3fc084656cebab8d611cfaaefaebaf6e3b4345c28290af876a0ceae871b6ecaac4bc6c98f2bb790bdcb2bf6ee87a1733425dcfba3b', '0', 1, 'opu_bka@yahoo.com', 1769024188, 'Director, ICT', 1, 'Abu Zafor Mohammad Salahuddin'),
(3, 'r2rashidul', '916e7c5dc81fa2c2dff04e114824c4f662cc5a61df7fe6fb65113393e6db26849d93cd52c0ebef71025ed586991fdcea0a5d7a216851923313b7130ff8eaef1a', '0', 1, 'r2rashidul@gmail.com', 1721018585, 'Technical Executive', 1, 'Rashidul Hossain'),
(4, 'azmal', '09ae794eca713625f79af15b5b884c010905538fc60dbc2c8e2a64c7a9db9f89500e1308ba92fee07b8926d036edb01c7a3ef9811909b03296ed1f6c7f49a9d4', '0', 1, 'azmal1002@yahoo.com', 1769023938, 'Mant. Engineer', 1, 'Azmal Hossain'),
(5, 'jewel', '2738e37692222dc34f1c113f26feaaca6c3e10e279e54e72f224b25ff0db38e2f05059b25e55a4436425a44ea39a5a9e7ee78b5f704ffb3ea9d56202c056dea9', '0', 1, 'jewel.rana56@yahoo.com', 1737362427, 'Techintian', 1, 'Jewel Rana'),
(6, 'jafour', 'd2ab360fdef5fb6fb0ac47dc74f53b424d3e126c02cd78ac3c1e4c53ea3f2a781fa88cba49d57d9b40b0a0d1e5bc809fd1fc77d0639887ca74977a3b5476e378', '0', 1, 'jafoursadek@gmail.com', 1678054306, 'Lab Demonostrator', 1, 'Jafour Sadek'),
(7, 'mamkhandk', '9a7dfd0f9f469d3a859800c8bef852fbc2ae330950526905faafa616b8ef89ae6d8b4b2769f8d72baa0f09b117d9507a82e1ae088177872976e4d57a5f29d460', '0', 1, 'mamkhandk@gmail.com', 1678022587, 'System Admin', 1, 'Mannan Khan');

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
  MODIFY `id` int(5) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=145;
--
-- AUTO_INCREMENT for table `status`
--
ALTER TABLE `status`
  MODIFY `id` int(5) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=6;
--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=8;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
