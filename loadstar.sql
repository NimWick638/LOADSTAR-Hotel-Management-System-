-- phpMyAdmin SQL Dump
-- version 4.8.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Jun 13, 2023 at 03:05 AM
-- Server version: 5.7.24
-- PHP Version: 7.2.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `loadstar`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
CREATE TABLE IF NOT EXISTS `admin` (
  `name` varchar(50) NOT NULL,
  `admin_Id` varchar(20) NOT NULL,
  `email` varchar(40) NOT NULL,
  `password` varchar(10) NOT NULL,
  `admin_nic` varchar(15) NOT NULL,
  PRIMARY KEY (`admin_Id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`name`, `admin_Id`, `email`, `password`, `admin_nic`) VALUES
('Tharushi Cooray', 'cooray111', 'cooray', 'cooray', '11111111111'),
('wewe', 'wewe', 'wewe', 'wewe', 'wewe'),
('NimanthaWickramasinghe', 'Nima', 'bnvbnvnbvbn', 'Nima', '109109108108180'),
('vbv', 'Nima1', 'erer', 'Nima', 'xcxc');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
CREATE TABLE IF NOT EXISTS `customer` (
  `cust_nic` varchar(20) NOT NULL,
  `name` varchar(20) NOT NULL,
  `email` varchar(20) NOT NULL,
  `password` varchar(10) NOT NULL,
  PRIMARY KEY (`cust_nic`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`cust_nic`, `name`, `email`, `password`) VALUES
('200134901769', 'Nimantha', 'ooop@gmail.com', 'oops123'),
('11', '1', '11', '1111'),
('11111111', 'Nimantha', 'nima#', 'NimWick'),
('1005464567456', 'nima', 'dfhfghgfh', 'loop'),
('3009109091', 'tharu', 'noom', 'tharu'),
('1111114', 'tttt', 'mnmnmn', 'tharu');

-- --------------------------------------------------------

--
-- Table structure for table `hall`
--

DROP TABLE IF EXISTS `hall`;
CREATE TABLE IF NOT EXISTS `hall` (
  `hall_Id` varchar(15) NOT NULL,
  `hallDescription` varchar(1000) NOT NULL,
  `pricePerDay` decimal(10,0) NOT NULL,
  `hallCapacity` int(11) NOT NULL,
  PRIMARY KEY (`hall_Id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hall`
--

INSERT INTO `hall` (`hall_Id`, `hallDescription`, `pricePerDay`, `hallCapacity`) VALUES
('0001', 'Wedding Hall', '900', 800),
('0002', 'Convocation Hall,Wedding Hall\nParty Hall', '300', 600);

-- --------------------------------------------------------

--
-- Table structure for table `manage`
--

DROP TABLE IF EXISTS `manage`;
CREATE TABLE IF NOT EXISTS `manage` (
  `managementNo` int(11) NOT NULL,
  `hall_Id` int(11) NOT NULL,
  `ManagemenType` int(11) NOT NULL,
  `admin_Id` int(11) NOT NULL,
  PRIMARY KEY (`managementNo`),
  KEY `hall_Id` (`hall_Id`),
  KEY `admin_Id` (`admin_Id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
CREATE TABLE IF NOT EXISTS `payment` (
  `payment_Id` int(20) NOT NULL AUTO_INCREMENT,
  `dateAndTime` varchar(50) NOT NULL,
  `paymentType` varchar(15) NOT NULL,
  `amount` double NOT NULL,
  PRIMARY KEY (`payment_Id`)
) ENGINE=MyISAM AUTO_INCREMENT=21 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`payment_Id`, `dateAndTime`, `paymentType`, `amount`) VALUES
(1, '2023-06-13, 02:37:45', 'card', 27000),
(2, '2023-06-13, 02:47:55', 'card', 27000),
(3, '2023-06-13, 03:02:52', 'card', 36000),
(4, '2023-06-13, 03:08:34', 'card', 36000),
(5, '2023-06-13, 03:10:26', 'card', 9000),
(6, '2023-06-13, 03:39:26', 'card', 36000),
(7, '2023-06-13, 03:42:40', 'card', 27000),
(8, '2023-06-13, 04:08:26', 'card', 9000),
(9, '2023-06-13, 04:22:09', 'card', 9000),
(10, '2023-06-13, 04:46:05', 'card', 27000),
(11, '2023-06-13, 04:49:39', 'card', 9000),
(12, '2023-06-13, 04:57:21', 'card', 18000),
(13, '2023-06-13, 05:10:30', 'card', 9000),
(14, '2023-06-13, 05:15:38', 'card', 600),
(15, '2023-06-13, 05:45:14', 'check', 600),
(16, '2023-06-13, 05:45:26', 'card', 600),
(17, '2023-06-13, 05:54:43', 'card', 18000),
(18, '2023-06-13, 05:56:35', 'card', 18000),
(19, '2023-06-13, 05:59:33', 'card', 18000),
(20, '2023-06-13, 08:31:38', 'card', 600);

-- --------------------------------------------------------

--
-- Table structure for table `refund`
--

DROP TABLE IF EXISTS `refund`;
CREATE TABLE IF NOT EXISTS `refund` (
  `ref_Id` varchar(15) NOT NULL,
  `request_Id` varchar(15) NOT NULL,
  `dateAndTime` datetime NOT NULL,
  `admin_Id` varchar(30) NOT NULL,
  `payment_Id` varchar(15) NOT NULL,
  PRIMARY KEY (`ref_Id`),
  KEY `request_Id` (`request_Id`),
  KEY `admin_Id` (`admin_Id`),
  KEY `payment_Id` (`payment_Id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `refund_request`
--

DROP TABLE IF EXISTS `refund_request`;
CREATE TABLE IF NOT EXISTS `refund_request` (
  `request_Id` varchar(15) NOT NULL,
  `cust_nic` varchar(15) NOT NULL,
  `reservation_Id` varchar(15) NOT NULL,
  `requestStatus` varchar(15) NOT NULL,
  PRIMARY KEY (`request_Id`),
  KEY `cust_nic` (`cust_nic`),
  KEY `reservation_Id` (`reservation_Id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `reservation`
--

DROP TABLE IF EXISTS `reservation`;
CREATE TABLE IF NOT EXISTS `reservation` (
  `reservation_Id` int(15) NOT NULL AUTO_INCREMENT,
  `dateAndTime` varchar(40) NOT NULL,
  `hall_Id` varchar(15) NOT NULL,
  `cust_nic` varchar(15) NOT NULL,
  `payment_Id` varchar(15) NOT NULL,
  PRIMARY KEY (`reservation_Id`),
  KEY `cust_nic` (`cust_nic`),
  KEY `hall_Id` (`hall_Id`),
  KEY `payment_Id` (`payment_Id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `reservation`
--

INSERT INTO `reservation` (`reservation_Id`, `dateAndTime`, `hall_Id`, `cust_nic`, `payment_Id`) VALUES
(1, '2023-06-13, 05:10:45', '0001', '11', '13'),
(2, '2023-06-13, 05:16:19', '0002', '11111111', '14'),
(3, '2023-06-13, 05:57:07', '0001', '1005464567456', '18'),
(4, '2023-06-13, 06:00:03', '0001', '3009109091', '19'),
(5, '2023-06-13, 08:32:07', '0002', '1111114', '20');

-- --------------------------------------------------------

--
-- Table structure for table `reserved_date`
--

DROP TABLE IF EXISTS `reserved_date`;
CREATE TABLE IF NOT EXISTS `reserved_date` (
  `rd_Id` int(11) NOT NULL AUTO_INCREMENT,
  `hall_Id` varchar(15) NOT NULL,
  `reservation_Id` varchar(15) NOT NULL,
  `resDate` varchar(50) NOT NULL,
  PRIMARY KEY (`rd_Id`),
  KEY `hall_Id` (`hall_Id`),
  KEY `reservation_Id` (`reservation_Id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `reserved_date`
--

INSERT INTO `reserved_date` (`rd_Id`, `hall_Id`, `reservation_Id`, `resDate`) VALUES
(1, '0001', '111111', '2023-06-23');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
