-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 03, 2026 at 07:18 AM
-- Server version: 10.11.20-MariaDB-cll-lve
-- PHP Version: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `trescagr_management_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `rw_provinces`
--

CREATE TABLE `rw_provinces` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rw_provinces`
--

INSERT INTO `rw_provinces` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Kigali City', '2025-07-31 18:18:14', NULL),
(2, 'Southern Province', '2025-07-31 18:18:14', NULL),
(3, 'Western Province', '2025-07-31 18:18:14', NULL),
(4, 'Northern Province', '2025-07-31 18:18:14', NULL),
(6, 'Eastern Province', '2025-08-01 10:57:29', '2025-08-01 10:57:29');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `rw_provinces`
--
ALTER TABLE `rw_provinces`
  ADD PRIMARY KEY (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
