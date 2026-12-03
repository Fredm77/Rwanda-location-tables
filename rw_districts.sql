-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 03, 2026 at 07:19 AM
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
-- Table structure for table `rw_districts`
--

CREATE TABLE `rw_districts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `province_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rw_districts`
--

INSERT INTO `rw_districts` (`id`, `name`, `province_id`, `created_at`, `updated_at`) VALUES
(101, 'NYARUGENGE', 1, '2025-07-31 18:22:24', NULL),
(102, 'GASABO', 1, '2025-07-31 18:22:24', NULL),
(103, 'KICUKIRO', 1, '2025-07-31 18:22:24', NULL),
(201, 'NYANZA', 2, '2025-07-31 18:22:24', NULL),
(202, 'GISAGARA', 2, '2025-07-31 18:22:24', NULL),
(203, 'NYARUGURU', 2, '2025-07-31 18:22:24', NULL),
(204, 'HUYE', 2, '2025-07-31 18:22:24', NULL),
(205, 'NYAMAGABE', 2, '2025-07-31 18:22:24', NULL),
(206, 'RUHANGO', 2, '2025-07-31 18:22:24', NULL),
(207, 'MUHANGA', 2, '2025-07-31 18:22:24', NULL),
(208, 'KAMONYI', 2, '2025-07-31 18:22:24', NULL),
(301, 'KARONGI', 3, '2025-07-31 18:22:24', NULL),
(302, 'RUTSIRO', 3, '2025-07-31 18:22:24', NULL),
(303, 'RUBAVU', 3, '2025-07-31 18:22:24', NULL),
(304, 'NYABIHU', 3, '2025-07-31 18:22:24', NULL),
(305, 'NGORORERO', 3, '2025-07-31 18:22:24', NULL),
(306, 'RUSIZI', 3, '2025-07-31 18:22:24', NULL),
(307, 'NYAMASHEKE', 3, '2025-07-31 18:22:24', NULL),
(401, 'RULINDO', 4, '2025-07-31 18:22:24', NULL),
(402, 'GAKENKE', 4, '2025-07-31 18:22:24', NULL),
(403, 'MUSANZE', 4, '2025-07-31 18:22:24', NULL),
(404, 'BURERA', 4, '2025-07-31 18:22:24', NULL),
(405, 'GICUMBI', 4, '2025-07-31 18:22:24', NULL),
(501, 'RWAMAGANA', 5, '2025-07-31 18:22:24', NULL),
(502, 'NYAGATARE', 5, '2025-07-31 18:22:24', NULL),
(503, 'GATSIBO', 5, '2025-07-31 18:22:24', NULL),
(504, 'KAYONZA', 5, '2025-07-31 18:22:24', NULL),
(505, 'KIREHE', 5, '2025-07-31 18:22:24', NULL),
(506, 'NGOMA', 5, '2025-07-31 18:22:24', NULL),
(507, 'BUGESERA', 5, '2025-07-31 18:22:24', NULL),
(508, 'Kayonza', 6, '2025-08-01 10:57:29', '2025-08-01 10:57:29'),
(509, 'Kirehe', 6, '2025-08-01 10:57:29', '2025-08-01 10:57:29'),
(510, 'Ngoma', 6, '2025-08-01 10:57:30', '2025-08-01 10:57:30'),
(511, 'Bugesera', 6, '2025-08-01 10:57:33', '2025-08-01 10:57:33'),
(512, 'Rulindo', 6, '2025-08-01 10:57:39', '2025-08-01 10:57:39'),
(513, 'Nyamasheke', 4, '2025-08-01 10:57:40', '2025-08-01 10:57:40'),
(514, 'Rulindo', 3, '2025-08-01 10:57:40', '2025-08-01 10:57:40'),
(515, 'Rwamagana', 6, '2025-08-01 10:57:45', '2025-08-01 10:57:45'),
(516, 'Rwamagana', 4, '2025-08-01 10:57:45', '2025-08-01 10:57:45'),
(517, 'Gicumbi', 2, '2025-08-01 10:57:50', '2025-08-01 10:57:50'),
(518, 'Nyagatare', 6, '2025-08-01 10:57:50', '2025-08-01 10:57:50'),
(519, 'Gatsibo', 6, '2025-08-01 10:57:58', '2025-08-01 10:57:58');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `rw_districts`
--
ALTER TABLE `rw_districts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_rw_districts_province` (`province_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
