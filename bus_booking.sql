-- phpMyAdmin SQL Dump
-- version 4.8.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 23, 2025 at 02:05 PM
-- Server version: 10.1.31-MariaDB
-- PHP Version: 7.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bus_booking`
--

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int(11) NOT NULL,
  `bus_id` int(11) DEFAULT NULL,
  `customer_name` varchar(100) DEFAULT NULL,
  `seats_booked` int(11) DEFAULT NULL,
  `booking_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `bus_id`, `customer_name`, `seats_booked`, `booking_time`) VALUES
(1, 3, 'Kumar', 1, '2025-05-23 10:42:46'),
(2, 1, 'Poonga', 3, '2025-05-23 10:48:05');

-- --------------------------------------------------------

--
-- Table structure for table `buses`
--

CREATE TABLE `buses` (
  `id` int(11) NOT NULL,
  `bus_name` varchar(100) DEFAULT NULL,
  `from_city` varchar(100) DEFAULT NULL,
  `to_city` varchar(100) DEFAULT NULL,
  `departure_time` datetime DEFAULT NULL,
  `available_seats` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `buses`
--

INSERT INTO `buses` (`id`, `bus_name`, `from_city`, `to_city`, `departure_time`, `available_seats`) VALUES
(1, 'Express 101', 'New York', 'Boston', '2025-06-01 08:00:00', 37),
(2, 'City Liner', 'Chicago', 'Detroit', '2025-06-01 09:30:00', 35),
(3, 'Interstate X', 'San Francisco', 'Los Angeles', '2025-06-01 07:00:00', 49);

-- --------------------------------------------------------

--
-- Table structure for table `seats`
--

CREATE TABLE `seats` (
  `id` int(11) NOT NULL,
  `bus_id` int(11) DEFAULT NULL,
  `seat_number` varchar(10) DEFAULT NULL,
  `is_booked` tinyint(1) DEFAULT '0',
  `booking_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `seats`
--

INSERT INTO `seats` (`id`, `bus_id`, `seat_number`, `is_booked`, `booking_id`) VALUES
(1, 1, 'A1', 1, 2),
(2, 2, 'A1', 0, NULL),
(3, 3, 'A1', 0, NULL),
(4, 1, 'A2', 1, 2),
(5, 2, 'A2', 0, NULL),
(6, 3, 'A2', 0, NULL),
(7, 1, 'A3', 0, NULL),
(8, 2, 'A3', 0, NULL),
(9, 3, 'A3', 0, NULL),
(10, 1, 'A4', 0, NULL),
(11, 2, 'A4', 0, NULL),
(12, 3, 'A4', 0, NULL),
(13, 1, 'A5', 0, NULL),
(14, 2, 'A5', 0, NULL),
(15, 3, 'A5', 0, NULL),
(16, 1, 'A6', 0, NULL),
(17, 2, 'A6', 0, NULL),
(18, 3, 'A6', 0, NULL),
(19, 1, 'A7', 0, NULL),
(20, 2, 'A7', 0, NULL),
(21, 3, 'A7', 0, NULL),
(22, 1, 'A8', 0, NULL),
(23, 2, 'A8', 0, NULL),
(24, 3, 'A8', 0, NULL),
(25, 1, 'A9', 0, NULL),
(26, 2, 'A9', 0, NULL),
(27, 3, 'A9', 0, NULL),
(28, 1, 'A10', 1, 2),
(29, 2, 'A10', 0, NULL),
(30, 3, 'A10', 0, NULL),
(31, 1, 'B1', 0, NULL),
(32, 2, 'B1', 0, NULL),
(33, 3, 'B1', 0, NULL),
(34, 1, 'B2', 0, NULL),
(35, 2, 'B2', 0, NULL),
(36, 3, 'B2', 0, NULL),
(37, 1, 'B3', 0, NULL),
(38, 2, 'B3', 0, NULL),
(39, 3, 'B3', 0, NULL),
(40, 1, 'B4', 0, NULL),
(41, 2, 'B4', 0, NULL),
(42, 3, 'B4', 0, NULL),
(43, 1, 'B5', 0, NULL),
(44, 2, 'B5', 0, NULL),
(45, 3, 'B5', 0, NULL),
(46, 1, 'B6', 0, NULL),
(47, 2, 'B6', 0, NULL),
(48, 3, 'B6', 0, NULL),
(49, 1, 'B7', 0, NULL),
(50, 2, 'B7', 0, NULL),
(51, 3, 'B7', 0, NULL),
(52, 1, 'B8', 0, NULL),
(53, 2, 'B8', 0, NULL),
(54, 3, 'B8', 0, NULL),
(55, 1, 'B9', 0, NULL),
(56, 2, 'B9', 0, NULL),
(57, 3, 'B9', 0, NULL),
(58, 1, 'B10', 0, NULL),
(59, 2, 'B10', 0, NULL),
(60, 3, 'B10', 0, NULL),
(61, 1, 'C1', 0, NULL),
(62, 2, 'C1', 0, NULL),
(63, 3, 'C1', 0, NULL),
(64, 1, 'C2', 0, NULL),
(65, 2, 'C2', 0, NULL),
(66, 3, 'C2', 0, NULL),
(67, 1, 'C3', 0, NULL),
(68, 2, 'C3', 0, NULL),
(69, 3, 'C3', 0, NULL),
(70, 1, 'C4', 0, NULL),
(71, 2, 'C4', 0, NULL),
(72, 3, 'C4', 0, NULL),
(73, 1, 'C5', 0, NULL),
(74, 2, 'C5', 0, NULL),
(75, 3, 'C5', 0, NULL),
(76, 1, 'C6', 0, NULL),
(77, 2, 'C6', 0, NULL),
(78, 3, 'C6', 0, NULL),
(79, 1, 'C7', 0, NULL),
(80, 2, 'C7', 0, NULL),
(81, 3, 'C7', 0, NULL),
(82, 1, 'C8', 0, NULL),
(83, 2, 'C8', 0, NULL),
(84, 3, 'C8', 0, NULL),
(85, 1, 'C9', 0, NULL),
(86, 2, 'C9', 0, NULL),
(87, 3, 'C9', 0, NULL),
(88, 1, 'C10', 0, NULL),
(89, 2, 'C10', 0, NULL),
(90, 3, 'C10', 0, NULL),
(91, 1, 'D1', 0, NULL),
(92, 2, 'D1', 0, NULL),
(93, 3, 'D1', 0, NULL),
(94, 1, 'D2', 0, NULL),
(95, 2, 'D2', 0, NULL),
(96, 3, 'D2', 0, NULL),
(97, 1, 'D3', 0, NULL),
(98, 2, 'D3', 0, NULL),
(99, 3, 'D3', 0, NULL),
(100, 1, 'D4', 0, NULL),
(101, 2, 'D4', 0, NULL),
(102, 3, 'D4', 0, NULL),
(103, 1, 'D5', 0, NULL),
(104, 2, 'D5', 0, NULL),
(105, 3, 'D5', 0, NULL),
(106, 1, 'D6', 0, NULL),
(107, 2, 'D6', 0, NULL),
(108, 3, 'D6', 0, NULL),
(109, 1, 'D7', 0, NULL),
(110, 2, 'D7', 0, NULL),
(111, 3, 'D7', 1, 1),
(112, 1, 'D8', 0, NULL),
(113, 2, 'D8', 0, NULL),
(114, 3, 'D8', 0, NULL),
(115, 1, 'D9', 0, NULL),
(116, 2, 'D9', 0, NULL),
(117, 3, 'D9', 0, NULL),
(118, 1, 'D10', 0, NULL),
(119, 2, 'D10', 0, NULL),
(120, 3, 'D10', 0, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bus_id` (`bus_id`);

--
-- Indexes for table `buses`
--
ALTER TABLE `buses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `seats`
--
ALTER TABLE `seats`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bus_id` (`bus_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `buses`
--
ALTER TABLE `buses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `seats`
--
ALTER TABLE `seats`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=121;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`bus_id`) REFERENCES `buses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `seats`
--
ALTER TABLE `seats`
  ADD CONSTRAINT `seats_ibfk_1` FOREIGN KEY (`bus_id`) REFERENCES `buses` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
