-- Schema only. No personal or organisation data.
-- Import this into MySQL, then create your own admin user.

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

CREATE DATABASE IF NOT EXISTS `support_tickets` DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;
USE `support_tickets`;

CREATE TABLE IF NOT EXISTS `information` (
  `id` int(5) NOT NULL AUTO_INCREMENT,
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
  `entrytime` time NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `status` (
  `id` int(5) NOT NULL AUTO_INCREMENT,
  `problem-status` varchar(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

INSERT INTO `status` (`id`, `problem-status`) VALUES
(1, 'Solved'),
(2, 'Work in progress'),
(3, 'Hardware replacement req'),
(4, 'Decision sought'),
(5, 'User unavailable');

CREATE TABLE IF NOT EXISTS `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(30) NOT NULL,
  `password` varchar(200) NOT NULL,
  `hash` varchar(200) NOT NULL DEFAULT '0',
  `active` tinyint(4) NOT NULL,
  `email` varchar(50) NOT NULL,
  `mobile-no` int(15) NOT NULL,
  `designation` varchar(30) NOT NULL,
  `category` int(11) NOT NULL,
  `full-name` varchar(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
