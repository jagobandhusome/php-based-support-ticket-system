-- phpMyAdmin SQL Dump
-- version 4.2.11
-- http://www.phpmyadmin.net
--
-- Host: 127.0.0.1
-- Generation Time: Dec 20, 2015 at 08:48 AM
-- Server version: 5.6.21
-- PHP Version: 5.6.3

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `support_database`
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
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `information`
--

INSERT INTO `information` (`id`, `username`, `problem`, `location`, `datetime-local`, `mnumber`, `intercom`, `datetime-local-solve`, `problem-status`, `reported`, `disposal`, `email`, `by`, `entrytime`) VALUES
(11, 'jagobandhusome@gmail', 'sdfsdfsfsfsfsdfsdf', 'Dhaka. Mirpur', '3533-03-05 03:53:00', 1712984961, 43345353, '5335-03-04 15:53:00', 'Solved', '345353', '34535353453', 'aaaaaa@aaa.com', 0, '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `sample`
--

CREATE TABLE IF NOT EXISTS `sample` (
  `id` int(10) NOT NULL,
  `FirstName` varchar(30) NOT NULL,
  `LastName` varchar(30) NOT NULL,
  `email` varchar(30) NOT NULL,
  `phone` int(11) NOT NULL,
  `blog` varchar(60) NOT NULL,
  `comments` varchar(100) NOT NULL,
  `bool` tinyint(1) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `sample`
--

INSERT INTO `sample` (`id`, `FirstName`, `LastName`, `email`, `phone`, `blog`, `comments`, `bool`) VALUES
(1, 'naveed', 'quadri', 'naveedmurtuza@gmail.com', 123456789, 'www.blog.com/naveed', 'gf h kjk gjhgg kg khg kh', 0),
(5, 'Javagal', 'Srinath', 'sri@india.com', 34567898, 'www.sri.blogspot.com', 'comments comments comments comments', 1),
(4, 'Mathew', 'hayden', 'mat@aus.com', 2345135, 'www.mat.blogspot.com', 'comments comments comments comments', 1),
(3, 'Adam', 'Gilchrist', 'adam@deccanchargers.com', 55667788, 'www.adma.blogspot.com', 'comments comments comments comments', 1),
(2, 'Sachin', 'Tendulkar', 'sachin@tendulkar.com', 2147483647, 'www.sachin.blogspot.com', 'comments comments comments comments', 1),
(6, 'Mohd.', 'Azharuddin', 'azza@india.com', 87458709, 'www.azza.blogspot.com', 'comments comments comments comments', 1),
(7, 'Irfan', 'Pathan', 'pathan@india.com', 567874, 'www.irfan.blogspot.com', 'comments comments comments comments', 1),
(8, 'Yusuf', 'Pathan', 'pathan@rroyals.com', 567874, 'www.yusuf.blogspot.com', 'comments comments comments comments', 1),
(9, 'Brian', 'Lara', 'lara@wi.com', 567874, 'www.lara.blogspot.com', 'comments comments comments comments', 1),
(10, 'Wasim', 'Akram', 'wasim@pak.com', 564344, 'www.wasim.blogspot.com', 'comments comments comments comments', 1);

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
-- Indexes for table `sample`
--
ALTER TABLE `sample`
 ADD PRIMARY KEY (`id`);

--
-- Indexes for table `status`
--
ALTER TABLE `status`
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
MODIFY `id` int(5) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=12;
--
-- AUTO_INCREMENT for table `status`
--
ALTER TABLE `status`
MODIFY `id` int(5) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=6;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
