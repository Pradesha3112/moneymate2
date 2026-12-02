-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Dec 02, 2026 at 11:00 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `crud`
--

-- --------------------------------------------------------

--
-- Table structure for table `feed`
--

CREATE TABLE `feed` (
  `id` int(11) NOT NULL,
  `current_date` date DEFAULT NULL,
  `feed` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feed`
--

INSERT INTO `feed` (`id`, `current_date`, `feed`) VALUES
(1, '2026-11-30', 'Today feed'),
(2, NULL, 'food: 120'),
(3, NULL, 'food: 120'),
(4, NULL, 'food: 120'),
(5, NULL, 'def: 755'),
(6, NULL, 'def: 755'),
(7, NULL, 'mk: 655');

-- --------------------------------------------------------

--
-- Table structure for table `total`
--

CREATE TABLE `total` (
  `id` int(11) NOT NULL,
  `amt` int(11) NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `val` int(11) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `total`
--

INSERT INTO `total` (`id`, `amt`, `reason`, `val`, `username`, `name`) VALUES
(1, 750, NULL, NULL, NULL, NULL),
(2, 750, 'Income', NULL, NULL, NULL),
(3, 750, '', NULL, NULL, NULL),
(4, 750, '', NULL, NULL, NULL),
(5, 750, '', NULL, NULL, NULL),
(6, 830, 'income', NULL, NULL, NULL),
(7, 800, 'food', NULL, NULL, NULL),
(8, 770, 'ok', NULL, NULL, NULL),
(9, 770, '', NULL, NULL, NULL),
(10, 780, '', NULL, NULL, NULL),
(11, 814, '', NULL, NULL, NULL),
(12, 830, '', NULL, NULL, NULL),
(13, 800, '', NULL, NULL, NULL),
(14, 780, '', NULL, NULL, NULL),
(15, 814, 'abc', NULL, NULL, NULL),
(16, 848, 'abc', NULL, NULL, NULL),
(17, 840, 'ref', NULL, NULL, NULL),
(18, 832, 'ref', NULL, NULL, NULL),
(19, 852, 'abcdef', 832, NULL, NULL),
(20, 800, 'xyz', NULL, NULL, NULL),
(21, 845, 'ghi', 45, NULL, NULL),
(22, 800, 'ihg', 45, NULL, NULL),
(23, 820, 'tre', 20, NULL, NULL),
(24, 800, 'yt', 20, NULL, NULL),
(25, 823, 'ew', 23, NULL, NULL),
(26, 846, 'ew', 23, NULL, NULL),
(27, 891, 'fg', 45, NULL, NULL),
(28, 890, 'RE', 1, NULL, NULL),
(29, 100, 'abc', 100, NULL, 'def'),
(30, 300, 'income', 200, NULL, 'def'),
(31, 200, 'food', 100, NULL, 'def'),
(32, 700, 'good', 500, NULL, 'def'),
(33, 720, 'gut', 20, NULL, 'def'),
(34, 700, 'hi', 20, NULL, 'def'),
(35, 655, 'tr', 45, NULL, 'def'),
(36, 100, 'salary', 100, NULL, 'abc'),
(37, 123, 'ef', 23, NULL, 'abc'),
(38, 120, 'food', 3, NULL, 'abc'),
(39, 755, 'def', 100, NULL, 'def'),
(40, 655, 'mk', 100, NULL, 'def');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`) VALUES
(1, 'lily', 'lily@gmail.com', 'lily'),
(2, 'abc', 'abc@gmail.com', 'abc'),
(3, 'def', 'def', 'def');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `feed`
--
ALTER TABLE `feed`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `total`
--
ALTER TABLE `total`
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
-- AUTO_INCREMENT for table `feed`
--
ALTER TABLE `feed`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `total`
--
ALTER TABLE `total`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
