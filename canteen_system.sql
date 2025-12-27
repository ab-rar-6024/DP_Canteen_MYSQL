-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 27, 2025 at 01:53 PM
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
-- Database: `canteen_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `canteen_timing`
--

CREATE TABLE `canteen_timing` (
  `id` int(11) NOT NULL,
  `emp_code` varchar(20) DEFAULT NULL,
  `meal_type` varchar(20) DEFAULT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `canteen_timing`
--

INSERT INTO `canteen_timing` (`id`, `emp_code`, `meal_type`, `start_time`, `end_time`, `created_at`) VALUES
(1, 'EMP001', 'Breakfast', '07:00:00', '10:00:00', '2025-12-26 16:59:02'),
(2, 'EMP001', 'Lunch', '12:00:00', '14:30:00', '2025-12-26 16:59:33');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` int(11) NOT NULL,
  `emp_code` varchar(20) DEFAULT NULL,
  `emp_name` varchar(100) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `doj` date DEFAULT NULL,
  `department` varchar(50) DEFAULT NULL,
  `designation` varchar(50) DEFAULT NULL,
  `reporting_to` varchar(100) DEFAULT NULL,
  `access_status` enum('Yes','No') DEFAULT 'Yes',
  `shift_name` varchar(50) DEFAULT NULL,
  `company` varchar(100) DEFAULT NULL,
  `rfid_pin` varchar(4) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `active` tinyint(4) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `emp_code`, `emp_name`, `dob`, `doj`, `department`, `designation`, `reporting_to`, `access_status`, `shift_name`, `company`, `rfid_pin`, `photo`, `active`, `created_at`) VALUES
(3, 'EMP001', 'kalith', '2005-09-26', '2025-06-18', 'Operations', 'employee', 'emp1', 'Yes', 'Morning', 'DP World', '8894', NULL, 1, '2025-12-26 16:18:12');

-- --------------------------------------------------------

--
-- Table structure for table `guest_bookings`
--

CREATE TABLE `guest_bookings` (
  `id` int(11) NOT NULL,
  `booking_type` enum('Guest','Employee') NOT NULL,
  `department` varchar(50) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `person_to_meet` varchar(100) DEFAULT NULL,
  `no_of_persons` int(11) DEFAULT NULL,
  `company` varchar(100) DEFAULT NULL,
  `otp` varchar(4) NOT NULL,
  `used` tinyint(4) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `from_date` date DEFAULT NULL,
  `to_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `guest_bookings`
--

INSERT INTO `guest_bookings` (`id`, `booking_type`, `department`, `name`, `person_to_meet`, `no_of_persons`, `company`, `otp`, `used`, `created_at`, `from_date`, `to_date`) VALUES
(1, '', 'IT', 'kalith', NULL, 4, 'DP World', '9924', 1, '2025-12-27 11:36:06', '2025-12-19', '2025-12-28');

-- --------------------------------------------------------

--
-- Table structure for table `menu_items`
--

CREATE TABLE `menu_items` (
  `id` int(11) NOT NULL,
  `meal_type` varchar(20) DEFAULT NULL,
  `item_name` varchar(100) DEFAULT NULL,
  `active` tinyint(4) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu_items`
--

INSERT INTO `menu_items` (`id`, `meal_type`, `item_name`, `active`) VALUES
(1, 'Lunch', 'Rice + Sambar', 1),
(2, 'Lunch', 'Chapathi + Kurma', 1),
(3, 'Lunch', 'Egg', 1),
(4, 'Snacks', 'Bajji', 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `emp_code` varchar(20) DEFAULT NULL,
  `emp_name` varchar(100) DEFAULT NULL,
  `item` varchar(100) DEFAULT NULL,
  `meal_type` varchar(30) DEFAULT NULL,
  `order_time` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `emp_code`, `emp_name`, `item`, `meal_type`, `order_time`) VALUES
(7, 'EMP001', 'Ferosekhan A', 'Lunch Without Egg', 'Lunch', '2025-12-26 20:08:56'),
(8, 'EMP001', 'Ferosekhan A', 'Lunch With Egg', 'Lunch', '2025-12-26 20:10:27'),
(9, 'EMP001', 'Ferosekhan A', 'Lunch Without Egg', 'Lunch', '2025-12-26 20:28:39'),
(10, 'EMP001', 'Ferosekhan A', 'Lunch Without Egg', 'Lunch', '2025-12-26 20:38:59'),
(11, 'EMP001', 'kalith', 'Lunch With Egg', 'Lunch', '2025-12-26 21:47:35'),
(12, 'EMP001', 'kalith', 'Lunch With Egg', 'Lunch', '2025-12-26 22:27:03'),
(13, 'EMP001', 'kalith', 'Lunch With Egg', 'Lunch', '2025-12-26 22:40:18'),
(14, 'EMP001', 'kalith', 'Sweet', 'Snacks', '2025-12-26 22:41:23'),
(15, 'GUEST', 'kalith', 'Lunch With Egg', 'Lunch', '2025-12-27 17:07:04'),
(16, 'EMP001', 'kalith', 'Egg Only', 'Lunch', '2025-12-27 17:07:32');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `role` enum('canteen','department') DEFAULT NULL,
  `status` tinyint(4) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `status`) VALUES
(1, 'admin', 'admin123', 'department', 1),
(2, 'canteen', 'canteen123', 'canteen', 1),
(3, 'abrar', 'BywC53aV', 'department', 1),
(4, 'user1', 'user123', 'canteen', 1);

-- --------------------------------------------------------

--
-- Table structure for table `wastage`
--

CREATE TABLE `wastage` (
  `id` int(11) NOT NULL,
  `waste_date` date DEFAULT NULL,
  `breakfast` decimal(6,2) DEFAULT 0.00,
  `lunch` decimal(6,2) DEFAULT 0.00,
  `snacks` decimal(6,2) DEFAULT 0.00,
  `dinner` decimal(6,2) DEFAULT 0.00,
  `supper` decimal(6,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wastage`
--

INSERT INTO `wastage` (`id`, `waste_date`, `breakfast`, `lunch`, `snacks`, `dinner`, `supper`, `created_at`) VALUES
(1, '2025-12-25', 2.00, 5.00, 0.00, 0.00, 0.00, '2025-12-26 16:26:48');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `canteen_timing`
--
ALTER TABLE `canteen_timing`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `emp_code` (`emp_code`);

--
-- Indexes for table `guest_bookings`
--
ALTER TABLE `guest_bookings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `wastage`
--
ALTER TABLE `wastage`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `canteen_timing`
--
ALTER TABLE `canteen_timing`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `guest_bookings`
--
ALTER TABLE `guest_bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `menu_items`
--
ALTER TABLE `menu_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `wastage`
--
ALTER TABLE `wastage`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
