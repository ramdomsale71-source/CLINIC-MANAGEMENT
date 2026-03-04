-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 23, 2026 at 02:06 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `schoolmanagement_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `action` varchar(100) NOT NULL,
  `action_type` varchar(50) DEFAULT NULL,
  `table_name` varchar(100) DEFAULT NULL,
  `record_id` int(11) DEFAULT NULL,
  `old_value` longtext DEFAULT NULL,
  `new_value` longtext DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `action_type`, `table_name`, `record_id`, `old_value`, `new_value`, `ip_address`, `user_agent`, `created_at`) VALUES
(1, 4, 'Document Request Created', 'CREATE', 'document_requests', 1, NULL, '{\"document_type\":\"Certificate of Graduation\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 00:29:40'),
(2, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 1, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 00:30:17'),
(3, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 1, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 00:32:03'),
(4, 3, 'Document Generated', 'GENERATE', 'document_requests', 1, '{\"document_type\":\"Certificate of Graduation\",\"file\":\"generated_1_1770769934.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 00:32:14'),
(5, 3, 'Document Released', 'RELEASE', 'document_requests', 1, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 00:32:19'),
(6, 4, 'Document Printed', 'PRINT', 'document_requests', 1, '{\"request_id\":1,\"document_type\":\"Certificate of Graduation\",\"file_name\":\"generated_1_1770769934.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 00:33:37'),
(7, 4, 'Document Request Created', 'CREATE', 'document_requests', 2, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":1,\"grade_slip_semester\":1}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 03:46:45'),
(8, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 2, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 03:46:56'),
(9, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 2, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 03:47:08'),
(10, 3, 'Document Generated', 'GENERATE', 'document_requests', 2, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_2_1770781635.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 03:47:15'),
(11, 3, 'Document Released', 'RELEASE', 'document_requests', 2, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 03:47:22'),
(12, 4, 'Document Printed', 'PRINT', 'document_requests', 2, '{\"request_id\":2,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_2_1770781635.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 03:47:58'),
(13, 4, 'Document Printed', 'PRINT', 'document_requests', 2, '{\"request_id\":2,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_2_1770781635.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 14:59:59'),
(14, 4, 'Document Printed', 'PRINT', 'document_requests', 2, '{\"request_id\":2,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_2_1770781635.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:10:35'),
(15, 4, 'Document Printed', 'PRINT', 'document_requests', 2, '{\"request_id\":2,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_2_1770781635.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:13:14'),
(16, 4, 'Document Printed', 'PRINT', 'document_requests', 2, '{\"request_id\":2,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_2_1770781635.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:13:19'),
(17, 4, 'Document Printed', 'PRINT', 'document_requests', 2, '{\"request_id\":2,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_2_1770781635.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:13:51'),
(18, 4, 'Document Printed', 'PRINT', 'document_requests', 2, '{\"request_id\":2,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_2_1770781635.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:16:32'),
(19, 4, 'Document Printed', 'PRINT', 'document_requests', 1, '{\"request_id\":1,\"document_type\":\"Certificate of Graduation\",\"file_name\":\"generated_1_1770769934.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:19:26'),
(20, 8, 'Document Request Created', 'CREATE', 'document_requests', 3, NULL, '{\"document_type\":\"Transcript of Records\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 00:49:07'),
(21, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 3, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 00:49:40'),
(22, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 3, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 00:50:05'),
(23, 3, 'Document Generated', 'GENERATE', 'document_requests', 3, '{\"document_type\":\"Transcript of Records\",\"file\":\"generated_3_1770857412.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 00:50:12'),
(24, 3, 'Document Released', 'RELEASE', 'document_requests', 3, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 00:50:17'),
(25, 8, 'Document Printed', 'PRINT', 'document_requests', 3, '{\"request_id\":3,\"document_type\":\"Transcript of Records\",\"file_name\":\"generated_3_1770857412.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 00:51:06'),
(26, 8, 'Document Printed', 'PRINT', 'document_requests', 3, '{\"request_id\":3,\"document_type\":\"Transcript of Records\",\"file_name\":\"generated_3_1770857412.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 00:53:11'),
(27, 8, 'Document Printed', 'PRINT', 'document_requests', 3, '{\"request_id\":3,\"document_type\":\"Transcript of Records\",\"file_name\":\"generated_3_1770857412.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 00:53:11'),
(28, 8, 'Document Printed', 'PRINT', 'document_requests', 3, '{\"request_id\":3,\"document_type\":\"Transcript of Records\",\"file_name\":\"generated_3_1770857412.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 00:53:11'),
(29, 8, 'Document Printed', 'PRINT', 'document_requests', 3, '{\"request_id\":3,\"document_type\":\"Transcript of Records\",\"file_name\":\"generated_3_1770857412.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 00:53:12'),
(30, 8, 'Document Printed', 'PRINT', 'document_requests', 3, '{\"request_id\":3,\"document_type\":\"Transcript of Records\",\"file_name\":\"generated_3_1770857412.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 00:53:12'),
(31, 8, 'Document Printed', 'PRINT', 'document_requests', 3, '{\"request_id\":3,\"document_type\":\"Transcript of Records\",\"file_name\":\"generated_3_1770857412.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 00:53:12'),
(32, 8, 'Document Printed', 'PRINT', 'document_requests', 3, '{\"request_id\":3,\"document_type\":\"Transcript of Records\",\"file_name\":\"generated_3_1770857412.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 01:06:43'),
(33, 8, 'Document Request Created', 'CREATE', 'document_requests', 4, NULL, '{\"document_type\":\"Transcript of Records\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 01:08:05'),
(34, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 4, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 01:08:17'),
(35, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 4, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 01:08:28'),
(36, 3, 'Document Generated', 'GENERATE', 'document_requests', 4, '{\"document_type\":\"Transcript of Records\",\"file\":\"generated_4_1770858527.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 01:08:47'),
(37, 3, 'Document Released', 'RELEASE', 'document_requests', 4, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 01:08:55'),
(38, 8, 'Document Printed', 'PRINT', 'document_requests', 4, '{\"request_id\":4,\"document_type\":\"Transcript of Records\",\"file_name\":\"generated_4_1770858527.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 01:09:07'),
(39, 8, 'Document Request Created', 'CREATE', 'document_requests', 5, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 01:26:54'),
(40, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 5, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 01:27:09'),
(41, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 5, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 01:27:20'),
(42, 3, 'Document Generated', 'GENERATE', 'document_requests', 5, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_5_1770861494.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 01:58:14'),
(43, 3, 'Document Released', 'RELEASE', 'document_requests', 5, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 01:58:38'),
(44, 8, 'Document Printed', 'PRINT', 'document_requests', 5, '{\"request_id\":5,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_5_1770861494.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 01:58:47'),
(45, 8, 'Document Request Created', 'CREATE', 'document_requests', 6, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:31:48'),
(46, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 6, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:31:59'),
(47, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 6, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:32:08'),
(48, 3, 'Document Generated', 'GENERATE', 'document_requests', 6, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_6_1770863533.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:32:13'),
(49, 3, 'Document Released', 'RELEASE', 'document_requests', 6, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:32:18'),
(50, 8, 'Document Printed', 'PRINT', 'document_requests', 6, '{\"request_id\":6,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_6_1770863533.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:32:29'),
(51, 8, 'Document Printed', 'PRINT', 'document_requests', 6, '{\"request_id\":6,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_6_1770863533.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:42:54'),
(52, 8, 'Document Printed', 'PRINT', 'document_requests', 6, '{\"request_id\":6,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_6_1770863533.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:42:55'),
(53, 8, 'Document Printed', 'PRINT', 'document_requests', 6, '{\"request_id\":6,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_6_1770863533.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:42:55'),
(54, 8, 'Document Printed', 'PRINT', 'document_requests', 6, '{\"request_id\":6,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_6_1770863533.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:42:55'),
(55, 8, 'Document Printed', 'PRINT', 'document_requests', 6, '{\"request_id\":6,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_6_1770863533.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:42:55'),
(56, 8, 'Document Printed', 'PRINT', 'document_requests', 6, '{\"request_id\":6,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_6_1770863533.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:42:55'),
(57, 8, 'Document Printed', 'PRINT', 'document_requests', 6, '{\"request_id\":6,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_6_1770863533.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:42:55'),
(58, 8, 'Document Printed', 'PRINT', 'document_requests', 6, '{\"request_id\":6,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_6_1770863533.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:42:57'),
(59, 8, 'Document Printed', 'PRINT', 'document_requests', 6, '{\"request_id\":6,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_6_1770863533.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:42:57'),
(60, 8, 'Document Printed', 'PRINT', 'document_requests', 6, '{\"request_id\":6,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_6_1770863533.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:42:57'),
(61, 8, 'Document Printed', 'PRINT', 'document_requests', 6, '{\"request_id\":6,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_6_1770863533.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:42:57'),
(62, 8, 'Document Request Created', 'CREATE', 'document_requests', 7, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:43:29'),
(63, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 7, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:43:57'),
(64, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 7, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:44:08'),
(65, 3, 'Document Generated', 'GENERATE', 'document_requests', 7, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_7_1770864253.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:44:13'),
(66, 3, 'Document Released', 'RELEASE', 'document_requests', 7, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:44:18'),
(67, 8, 'Document Printed', 'PRINT', 'document_requests', 7, '{\"request_id\":7,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_7_1770864253.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:44:35'),
(68, 8, 'Document Printed', 'PRINT', 'document_requests', 6, '{\"request_id\":6,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_6_1770863533.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:48:13'),
(69, 9, 'Document Request Created', 'CREATE', 'document_requests', 8, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:50:33'),
(70, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 8, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:52:04'),
(71, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 8, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:53:36'),
(72, 3, 'Document Generated', 'GENERATE', 'document_requests', 8, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_8_1770864825.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:53:45'),
(73, 3, 'Document Released', 'RELEASE', 'document_requests', 8, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:53:50'),
(74, 11, 'Document Request Created', 'CREATE', 'document_requests', 9, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:56:06'),
(75, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 9, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:57:10'),
(76, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 9, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:57:40'),
(77, 3, 'Document Generated', 'GENERATE', 'document_requests', 9, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_9_1770865067.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:57:47'),
(78, 3, 'Document Released', 'RELEASE', 'document_requests', 9, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:57:52'),
(79, 11, 'Document Printed', 'PRINT', 'document_requests', 9, '{\"request_id\":9,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_9_1770865067.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:58:51'),
(80, 11, 'Document Request Created', 'CREATE', 'document_requests', 10, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 03:03:13'),
(81, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 10, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 03:04:00'),
(82, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 10, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 03:04:55'),
(83, 3, 'Document Generated', 'GENERATE', 'document_requests', 10, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_10_1770865503.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 03:05:03'),
(84, 3, 'Document Released', 'RELEASE', 'document_requests', 10, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 03:05:08'),
(85, 11, 'Document Printed', 'PRINT', 'document_requests', 10, '{\"request_id\":10,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_10_1770865503.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 03:06:43'),
(86, 11, 'Document Printed', 'PRINT', 'document_requests', 10, '{\"request_id\":10,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_10_1770865503.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 03:20:59'),
(87, 11, 'Document Printed', 'PRINT', 'document_requests', 10, '{\"request_id\":10,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_10_1770865503.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 03:20:59'),
(88, 11, 'Document Printed', 'PRINT', 'document_requests', 10, '{\"request_id\":10,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_10_1770865503.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 03:20:59'),
(89, 11, 'Document Printed', 'PRINT', 'document_requests', 10, '{\"request_id\":10,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_10_1770865503.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 03:20:59'),
(90, 11, 'Document Printed', 'PRINT', 'document_requests', 10, '{\"request_id\":10,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_10_1770865503.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 03:20:59'),
(91, 11, 'Document Printed', 'PRINT', 'document_requests', 10, '{\"request_id\":10,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_10_1770865503.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 03:21:00'),
(92, 11, 'Document Request Created', 'CREATE', 'document_requests', 11, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 03:21:30'),
(93, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 11, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 03:22:07'),
(94, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 11, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 03:23:18'),
(95, 3, 'Document Generated', 'GENERATE', 'document_requests', 11, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_11_1770866605.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 03:23:25'),
(96, 3, 'Document Released', 'RELEASE', 'document_requests', 11, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 03:23:29'),
(97, 11, 'Document Printed', 'PRINT', 'document_requests', 11, '{\"request_id\":11,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_11_1770866605.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 03:24:11'),
(98, 11, 'Document Printed', 'PRINT', 'document_requests', 11, '{\"request_id\":11,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_11_1770866605.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 04:03:57'),
(99, 11, 'Document Printed', 'PRINT', 'document_requests', 11, '{\"request_id\":11,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_11_1770866605.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 04:03:58'),
(100, 11, 'Document Printed', 'PRINT', 'document_requests', 11, '{\"request_id\":11,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_11_1770866605.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 04:03:58'),
(101, 8, 'Document Printed', 'PRINT', 'document_requests', 7, '{\"request_id\":7,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_7_1770864253.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 12:02:43'),
(102, 11, 'Document Printed', 'PRINT', 'document_requests', 11, '{\"request_id\":11,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_11_1770866605.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 12:03:06'),
(103, 11, 'Document Request Created', 'CREATE', 'document_requests', 12, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":4,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 12:32:53'),
(104, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 12, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 12:33:28'),
(105, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 12, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 12:33:54'),
(106, 3, 'Document Generated', 'GENERATE', 'document_requests', 12, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_12_1770986308.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 12:38:29'),
(107, 3, 'Document Released', 'RELEASE', 'document_requests', 12, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 12:38:33'),
(108, 11, 'Document Printed', 'PRINT', 'document_requests', 12, '{\"request_id\":12,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_12_1770986308.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 12:38:46'),
(109, 11, 'Document Printed', 'PRINT', 'document_requests', 12, '{\"request_id\":12,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_12_1770986308.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 12:59:00'),
(110, 11, 'Document Request Created', 'CREATE', 'document_requests', 13, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":4,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 12:59:19'),
(111, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 13, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 12:59:32'),
(112, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 13, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 12:59:42'),
(113, 3, 'Document Generated', 'GENERATE', 'document_requests', 13, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_13_1770987589.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 12:59:49'),
(114, 3, 'Document Released', 'RELEASE', 'document_requests', 13, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 12:59:54'),
(115, 11, 'Document Printed', 'PRINT', 'document_requests', 13, '{\"request_id\":13,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_13_1770987589.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:00:09'),
(116, 11, 'Document Request Created', 'CREATE', 'document_requests', 14, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":4,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:18:05'),
(117, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 14, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:18:38'),
(118, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 14, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:18:58'),
(119, 3, 'Document Generated', 'GENERATE', 'document_requests', 14, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_14_1770988744.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:19:04'),
(120, 3, 'Document Released', 'RELEASE', 'document_requests', 14, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:19:08'),
(121, 11, 'Document Printed', 'PRINT', 'document_requests', 14, '{\"request_id\":14,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_14_1770988744.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:21:16'),
(122, 11, 'Document Printed', 'PRINT', 'document_requests', 14, '{\"request_id\":14,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_14_1770988744.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:26:36'),
(123, 8, 'Document Request Created', 'CREATE', 'document_requests', 15, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":4,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:27:35'),
(124, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 15, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:27:51'),
(125, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 15, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:28:24'),
(126, 3, 'Document Generated', 'GENERATE', 'document_requests', 15, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_15_1770989311.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:28:31'),
(127, 3, 'Document Released', 'RELEASE', 'document_requests', 15, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:28:34'),
(128, 8, 'Document Printed', 'PRINT', 'document_requests', 15, '{\"request_id\":15,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_15_1770989311.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:28:50'),
(129, 8, 'Document Printed', 'PRINT', 'document_requests', 15, '{\"request_id\":15,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_15_1770989311.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:46:01'),
(130, 8, 'Document Printed', 'PRINT', 'document_requests', 15, '{\"request_id\":15,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_15_1770989311.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:46:03'),
(131, 8, 'Document Printed', 'PRINT', 'document_requests', 15, '{\"request_id\":15,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_15_1770989311.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:46:04'),
(132, 8, 'Document Printed', 'PRINT', 'document_requests', 15, '{\"request_id\":15,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_15_1770989311.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:46:04'),
(133, 8, 'Document Printed', 'PRINT', 'document_requests', 15, '{\"request_id\":15,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_15_1770989311.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:46:04'),
(134, 8, 'Document Printed', 'PRINT', 'document_requests', 15, '{\"request_id\":15,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_15_1770989311.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:46:04'),
(135, 8, 'Document Printed', 'PRINT', 'document_requests', 15, '{\"request_id\":15,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_15_1770989311.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:46:04'),
(136, 8, 'Document Printed', 'PRINT', 'document_requests', 15, '{\"request_id\":15,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_15_1770989311.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:46:05'),
(137, 8, 'Document Printed', 'PRINT', 'document_requests', 15, '{\"request_id\":15,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_15_1770989311.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:46:05'),
(138, 8, 'Document Printed', 'PRINT', 'document_requests', 15, '{\"request_id\":15,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_15_1770989311.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:46:05'),
(139, 8, 'Document Printed', 'PRINT', 'document_requests', 15, '{\"request_id\":15,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_15_1770989311.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:46:38'),
(140, 8, 'Document Request Created', 'CREATE', 'document_requests', 16, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":4,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:47:12'),
(141, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 16, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:47:25'),
(142, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 16, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:48:02'),
(143, 3, 'Document Generated', 'GENERATE', 'document_requests', 16, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_16_1770990496.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:48:16'),
(144, 3, 'Document Released', 'RELEASE', 'document_requests', 16, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:48:20'),
(145, 8, 'Document Printed', 'PRINT', 'document_requests', 16, '{\"request_id\":16,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_16_1770990496.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:48:31'),
(146, 8, 'Document Request Created', 'CREATE', 'document_requests', 17, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":4,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:55:10'),
(147, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 17, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:55:27'),
(148, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 17, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:55:36'),
(149, 3, 'Document Generated', 'GENERATE', 'document_requests', 17, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_17_1770990942.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:55:42'),
(150, 3, 'Document Released', 'RELEASE', 'document_requests', 17, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:55:46'),
(151, 8, 'Document Printed', 'PRINT', 'document_requests', 17, '{\"request_id\":17,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_17_1770990942.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 13:55:57'),
(152, 8, 'Document Printed', 'PRINT', 'document_requests', 17, '{\"request_id\":17,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_17_1770990942.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:03:14'),
(153, 8, 'Document Printed', 'PRINT', 'document_requests', 17, '{\"request_id\":17,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_17_1770990942.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:03:15');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `action_type`, `table_name`, `record_id`, `old_value`, `new_value`, `ip_address`, `user_agent`, `created_at`) VALUES
(154, 8, 'Document Printed', 'PRINT', 'document_requests', 17, '{\"request_id\":17,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_17_1770990942.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:03:15'),
(155, 8, 'Document Printed', 'PRINT', 'document_requests', 17, '{\"request_id\":17,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_17_1770990942.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:03:15'),
(156, 8, 'Document Printed', 'PRINT', 'document_requests', 17, '{\"request_id\":17,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_17_1770990942.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:03:16'),
(157, 8, 'Document Printed', 'PRINT', 'document_requests', 17, '{\"request_id\":17,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_17_1770990942.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:03:16'),
(158, 8, 'Document Request Created', 'CREATE', 'document_requests', 18, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":4,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:03:55'),
(159, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 18, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:04:04'),
(160, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 18, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:04:15'),
(161, 3, 'Document Generated', 'GENERATE', 'document_requests', 18, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_18_1770991462.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:04:22'),
(162, 3, 'Document Released', 'RELEASE', 'document_requests', 18, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:04:27'),
(163, 8, 'Document Printed', 'PRINT', 'document_requests', 18, '{\"request_id\":18,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_18_1770991462.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:04:42'),
(164, 8, 'Document Printed', 'PRINT', 'document_requests', 18, '{\"request_id\":18,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_18_1770991462.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:06:11'),
(165, 8, 'Document Printed', 'PRINT', 'document_requests', 18, '{\"request_id\":18,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_18_1770991462.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:06:47'),
(166, 8, 'Document Request Created', 'CREATE', 'document_requests', 19, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":4,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:07:15'),
(167, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 19, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:07:27'),
(168, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 19, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:08:03'),
(169, 3, 'Document Generated', 'GENERATE', 'document_requests', 19, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_19_1770991691.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:08:11'),
(170, 3, 'Document Released', 'RELEASE', 'document_requests', 19, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:08:15'),
(171, 8, 'Document Printed', 'PRINT', 'document_requests', 19, '{\"request_id\":19,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_19_1770991691.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:08:29'),
(172, 8, 'Document Printed', 'PRINT', 'document_requests', 19, '{\"request_id\":19,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_19_1770991691.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:12:11'),
(173, 8, 'Document Printed', 'PRINT', 'document_requests', 19, '{\"request_id\":19,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_19_1770991691.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:12:11'),
(174, 8, 'Document Printed', 'PRINT', 'document_requests', 19, '{\"request_id\":19,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_19_1770991691.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:12:12'),
(175, 8, 'Document Printed', 'PRINT', 'document_requests', 19, '{\"request_id\":19,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_19_1770991691.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:12:12'),
(176, 8, 'Document Request Created', 'CREATE', 'document_requests', 20, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":4,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:12:44'),
(177, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 20, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:12:54'),
(178, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 20, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:13:06'),
(179, 3, 'Document Generated', 'GENERATE', 'document_requests', 20, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_20_1770991991.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:13:11'),
(180, 3, 'Document Released', 'RELEASE', 'document_requests', 20, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:13:15'),
(181, 8, 'Document Printed', 'PRINT', 'document_requests', 20, '{\"request_id\":20,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_20_1770991991.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:13:28'),
(182, 11, 'Document Request Created', 'CREATE', 'document_requests', 21, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":4,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:14:36'),
(183, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 21, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:14:49'),
(184, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 21, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:14:58'),
(185, 3, 'Document Generated', 'GENERATE', 'document_requests', 21, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_21_1770992115.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:15:15'),
(186, 3, 'Document Released', 'RELEASE', 'document_requests', 21, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:15:19'),
(187, 11, 'Document Printed', 'PRINT', 'document_requests', 21, '{\"request_id\":21,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_21_1770992115.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:15:29'),
(188, 11, 'Document Request Created', 'CREATE', 'document_requests', 22, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":4,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:36:18'),
(189, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 22, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:36:28'),
(190, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 22, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:36:38'),
(191, 3, 'Document Generated', 'GENERATE', 'document_requests', 22, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_22_1770993418.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:36:58'),
(192, 3, 'Document Released', 'RELEASE', 'document_requests', 22, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:37:03'),
(193, 11, 'Document Printed', 'PRINT', 'document_requests', 22, '{\"request_id\":22,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_22_1770993418.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:37:15'),
(194, 11, 'Document Request Created', 'CREATE', 'document_requests', 23, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":4,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:53:49'),
(195, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 23, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:54:03'),
(196, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 23, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:54:13'),
(197, 3, 'Document Generated', 'GENERATE', 'document_requests', 23, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_23_1770994460.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:54:20'),
(198, 3, 'Document Released', 'RELEASE', 'document_requests', 23, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:54:24'),
(199, 11, 'Document Printed', 'PRINT', 'document_requests', 23, '{\"request_id\":23,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_23_1770994460.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:54:40'),
(200, 9, 'Document Request Created', 'CREATE', 'document_requests', 24, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":4,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:55:10'),
(201, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 24, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:55:22'),
(202, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 24, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:55:33'),
(203, 3, 'Document Generated', 'GENERATE', 'document_requests', 24, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_24_1770994540.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:55:40'),
(204, 3, 'Document Released', 'RELEASE', 'document_requests', 24, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:55:43'),
(205, 9, 'Document Printed', 'PRINT', 'document_requests', 24, '{\"request_id\":24,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_24_1770994540.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:55:57'),
(206, 8, 'Document Request Created', 'CREATE', 'document_requests', 25, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":4,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:56:54'),
(207, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 25, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:57:11'),
(208, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 25, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:57:24'),
(209, 3, 'Document Generated', 'GENERATE', 'document_requests', 25, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_25_1770994650.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:57:30'),
(210, 3, 'Document Released', 'RELEASE', 'document_requests', 25, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:57:34'),
(211, 8, 'Document Printed', 'PRINT', 'document_requests', 25, '{\"request_id\":25,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_25_1770994650.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:57:45'),
(212, 8, 'Document Request Created', 'CREATE', 'document_requests', 26, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":3,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:58:18'),
(213, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 26, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:58:26'),
(214, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 26, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:58:37'),
(215, 3, 'Document Generated', 'GENERATE', 'document_requests', 26, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_26_1770994723.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:58:43'),
(216, 3, 'Document Released', 'RELEASE', 'document_requests', 26, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:58:47'),
(217, 8, 'Document Printed', 'PRINT', 'document_requests', 26, '{\"request_id\":26,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_26_1770994723.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:59:03'),
(218, 8, 'Document Request Created', 'CREATE', 'document_requests', 27, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":2,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:59:47'),
(219, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 27, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 14:59:58'),
(220, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 27, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 15:00:14'),
(221, 3, 'Document Generated', 'GENERATE', 'document_requests', 27, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_27_1770994824.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 15:00:24'),
(222, 3, 'Document Released', 'RELEASE', 'document_requests', 27, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 15:00:28'),
(223, 8, 'Document Printed', 'PRINT', 'document_requests', 27, '{\"request_id\":27,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_27_1770994824.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-13 15:00:39'),
(224, 8, 'Document Printed', 'PRINT', 'document_requests', 27, '{\"request_id\":27,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_27_1770994824.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:10:48'),
(225, 8, 'Document Request Created', 'CREATE', 'document_requests', 28, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":1,\"grade_slip_semester\":1}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:13:32'),
(226, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 28, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:13:42'),
(227, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 28, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:14:07'),
(228, 3, 'Document Generated', 'GENERATE', 'document_requests', 28, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_28_1771028057.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:14:17'),
(229, 3, 'Document Released', 'RELEASE', 'document_requests', 28, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:14:23'),
(230, 8, 'Document Printed', 'PRINT', 'document_requests', 28, '{\"request_id\":28,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_28_1771028057.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:14:37'),
(231, 8, 'Document Request Created', 'CREATE', 'document_requests', 29, NULL, '{\"document_type\":\"Transcript of Records\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:18:52'),
(232, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 29, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:19:00'),
(233, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 29, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:19:12'),
(234, 3, 'Document Generated', 'GENERATE', 'document_requests', 29, '{\"document_type\":\"Transcript of Records\",\"file\":\"generated_29_1771028541.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:22:21'),
(235, 3, 'Document Released', 'RELEASE', 'document_requests', 29, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:22:25'),
(236, 8, 'Document Printed', 'PRINT', 'document_requests', 29, '{\"request_id\":29,\"document_type\":\"Transcript of Records\",\"file_name\":\"generated_29_1771028541.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:22:36'),
(237, 8, 'Document Request Created', 'CREATE', 'document_requests', 30, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":1,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:43:54'),
(238, 8, 'Document Request Created', 'CREATE', 'document_requests', 31, NULL, '{\"document_type\":\"Transcript of Records\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:44:06'),
(239, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 30, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:44:19'),
(240, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 31, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:44:35'),
(241, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 30, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:44:49'),
(242, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 31, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:45:02'),
(243, 3, 'Document Generated', 'GENERATE', 'document_requests', 31, '{\"document_type\":\"Transcript of Records\",\"file\":\"generated_31_1771029907.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:45:07'),
(244, 3, 'Document Generated', 'GENERATE', 'document_requests', 30, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_30_1771029912.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:45:12'),
(245, 3, 'Document Released', 'RELEASE', 'document_requests', 31, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:45:18'),
(246, 3, 'Document Released', 'RELEASE', 'document_requests', 30, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:45:22'),
(247, 8, 'Document Printed', 'PRINT', 'document_requests', 31, '{\"request_id\":31,\"document_type\":\"Transcript of Records\",\"file_name\":\"generated_31_1771029907.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:45:37'),
(248, 8, 'Document Printed', 'PRINT', 'document_requests', 30, '{\"request_id\":30,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_30_1771029912.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 00:46:37'),
(249, 8, 'Document Request Created', 'CREATE', 'document_requests', 32, NULL, '{\"document_type\":\"Transcript of Records\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:00:08'),
(250, 8, 'Document Request Created', 'CREATE', 'document_requests', 33, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":1,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:00:22'),
(251, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 32, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:00:33'),
(252, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 33, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:00:43'),
(253, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 32, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:00:52'),
(254, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 33, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:00:58'),
(255, 3, 'Document Generated', 'GENERATE', 'document_requests', 33, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_33_1771030863.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:01:03'),
(256, 3, 'Document Generated', 'GENERATE', 'document_requests', 32, '{\"document_type\":\"Transcript of Records\",\"file\":\"generated_32_1771030867.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:01:07'),
(257, 3, 'Document Released', 'RELEASE', 'document_requests', 33, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:01:12'),
(258, 3, 'Document Released', 'RELEASE', 'document_requests', 32, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:01:16'),
(259, 8, 'Document Printed', 'PRINT', 'document_requests', 33, '{\"request_id\":33,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_33_1771030863.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:01:26'),
(260, 8, 'Document Printed', 'PRINT', 'document_requests', 32, '{\"request_id\":32,\"document_type\":\"Transcript of Records\",\"file_name\":\"generated_32_1771030867.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:01:40'),
(261, 8, 'Document Printed', 'PRINT', 'document_requests', 33, '{\"request_id\":33,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_33_1771030863.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:03:12'),
(262, 8, 'Document Printed', 'PRINT', 'document_requests', 33, '{\"request_id\":33,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_33_1771030863.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:06:11'),
(263, 8, 'Document Printed', 'PRINT', 'document_requests', 32, '{\"request_id\":32,\"document_type\":\"Transcript of Records\",\"file_name\":\"generated_32_1771030867.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:06:26'),
(264, 8, 'Document Request Created', 'CREATE', 'document_requests', 34, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:07:31'),
(265, 8, 'Document Request Created', 'CREATE', 'document_requests', 35, NULL, '{\"document_type\":\"Certificate of Graduation\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:07:39'),
(266, 8, 'Document Request Created', 'CREATE', 'document_requests', 36, NULL, '{\"document_type\":\"Good Moral Certificate\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:07:46'),
(267, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 34, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:07:57'),
(268, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 35, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:08:03'),
(269, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 36, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:08:09'),
(270, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 34, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:08:20'),
(271, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 35, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:08:26'),
(272, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 36, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:08:31'),
(273, 3, 'Document Generated', 'GENERATE', 'document_requests', 36, '{\"document_type\":\"Good Moral Certificate\",\"file\":\"generated_36_1771031317.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:08:37'),
(274, 3, 'Document Generated', 'GENERATE', 'document_requests', 35, '{\"document_type\":\"Certificate of Graduation\",\"file\":\"generated_35_1771031321.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:08:41'),
(275, 3, 'Document Released', 'RELEASE', 'document_requests', 36, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:08:52'),
(276, 3, 'Document Released', 'RELEASE', 'document_requests', 35, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:08:56'),
(277, 8, 'Document Printed', 'PRINT', 'document_requests', 36, '{\"request_id\":36,\"document_type\":\"Good Moral Certificate\",\"file_name\":\"generated_36_1771031317.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:09:08'),
(278, 8, 'Document Printed', 'PRINT', 'document_requests', 35, '{\"request_id\":35,\"document_type\":\"Certificate of Graduation\",\"file_name\":\"generated_35_1771031321.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:09:17'),
(279, 8, 'Document Printed', 'PRINT', 'document_requests', 36, '{\"request_id\":36,\"document_type\":\"Good Moral Certificate\",\"file_name\":\"generated_36_1771031317.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:09:40'),
(280, 8, 'Document Printed', 'PRINT', 'document_requests', 36, '{\"request_id\":36,\"document_type\":\"Good Moral Certificate\",\"file_name\":\"generated_36_1771031317.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:11:53'),
(281, 8, 'Document Request Created', 'CREATE', 'document_requests', 37, NULL, '{\"document_type\":\"Good Moral Certificate\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:20:37'),
(282, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 37, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:20:49'),
(283, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 37, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:21:01'),
(284, 3, 'Document Generated', 'GENERATE', 'document_requests', 37, '{\"document_type\":\"Good Moral Certificate\",\"file\":\"generated_37_1771032067.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:21:07'),
(285, 3, 'Document Released', 'RELEASE', 'document_requests', 37, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:21:11'),
(286, 8, 'Document Printed', 'PRINT', 'document_requests', 37, '{\"request_id\":37,\"document_type\":\"Good Moral Certificate\",\"file_name\":\"generated_37_1771032067.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:21:21'),
(287, 8, 'Document Printed', 'PRINT', 'document_requests', 37, '{\"request_id\":37,\"document_type\":\"Good Moral Certificate\",\"file_name\":\"generated_37_1771032067.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:22:18'),
(288, 3, 'Document Generated', 'GENERATE', 'document_requests', 34, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_34_1771032311.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:25:11'),
(289, 3, 'Document Released', 'RELEASE', 'document_requests', 34, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:25:15'),
(290, 8, 'Document Printed', 'PRINT', 'document_requests', 34, '{\"request_id\":34,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_34_1771032311.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:25:30'),
(291, 8, 'Document Request Created', 'CREATE', 'document_requests', 38, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:28:17'),
(292, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 38, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:28:27'),
(293, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 38, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:29:47'),
(294, 3, 'Document Generated', 'GENERATE', 'document_requests', 38, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_38_1771032595.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:29:55'),
(295, 3, 'Document Released', 'RELEASE', 'document_requests', 38, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:30:00'),
(296, 8, 'Document Printed', 'PRINT', 'document_requests', 38, '{\"request_id\":38,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_38_1771032595.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:30:10'),
(297, 8, 'Document Request Created', 'CREATE', 'document_requests', 39, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:46:34'),
(298, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 39, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:46:48'),
(299, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 39, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:47:07'),
(300, 3, 'Document Generated', 'GENERATE', 'document_requests', 39, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_39_1771033633.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:47:13'),
(301, 3, 'Document Released', 'RELEASE', 'document_requests', 39, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:47:17'),
(302, 8, 'Document Printed', 'PRINT', 'document_requests', 39, '{\"request_id\":39,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_39_1771033633.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 01:47:27'),
(303, 8, 'Document Request Created', 'CREATE', 'document_requests', 40, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:04:52'),
(304, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 40, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:05:03'),
(305, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 40, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:05:17'),
(306, 3, 'Document Generated', 'GENERATE', 'document_requests', 40, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_40_1771034733.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:05:33'),
(307, 3, 'Document Released', 'RELEASE', 'document_requests', 40, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:05:37'),
(308, 8, 'Document Printed', 'PRINT', 'document_requests', 40, '{\"request_id\":40,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_40_1771034733.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:05:53'),
(309, 8, 'Document Request Created', 'CREATE', 'document_requests', 41, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:08:53'),
(310, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 41, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:09:02'),
(311, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 41, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:09:12'),
(312, 3, 'Document Generated', 'GENERATE', 'document_requests', 41, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_41_1771034962.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:09:22');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `action_type`, `table_name`, `record_id`, `old_value`, `new_value`, `ip_address`, `user_agent`, `created_at`) VALUES
(313, 3, 'Document Released', 'RELEASE', 'document_requests', 41, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:09:27'),
(314, 8, 'Document Printed', 'PRINT', 'document_requests', 41, '{\"request_id\":41,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_41_1771034962.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:09:40'),
(315, 8, 'Document Request Created', 'CREATE', 'document_requests', 42, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:11:31'),
(316, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 42, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:11:41'),
(317, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 42, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:11:51'),
(318, 3, 'Document Generated', 'GENERATE', 'document_requests', 42, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_42_1771035116.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:11:56'),
(319, 3, 'Document Released', 'RELEASE', 'document_requests', 42, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:12:00'),
(320, 8, 'Document Printed', 'PRINT', 'document_requests', 42, '{\"request_id\":42,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_42_1771035116.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:12:11'),
(321, 8, 'Document Request Created', 'CREATE', 'document_requests', 43, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:14:56'),
(322, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 43, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:15:05'),
(323, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 43, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:15:16'),
(324, 3, 'Document Generated', 'GENERATE', 'document_requests', 43, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_43_1771035322.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:15:22'),
(325, 3, 'Document Released', 'RELEASE', 'document_requests', 43, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:15:27'),
(326, 8, 'Document Printed', 'PRINT', 'document_requests', 43, '{\"request_id\":43,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_43_1771035322.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:15:41'),
(327, 8, 'Document Request Created', 'CREATE', 'document_requests', 44, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:17:34'),
(328, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 44, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:17:42'),
(329, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 44, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:17:54'),
(330, 3, 'Document Generated', 'GENERATE', 'document_requests', 44, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_44_1771035493.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:18:13'),
(331, 3, 'Document Released', 'RELEASE', 'document_requests', 44, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:18:17'),
(332, 8, 'Document Printed', 'PRINT', 'document_requests', 44, '{\"request_id\":44,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_44_1771035493.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:18:27'),
(333, 11, 'Document Request Created', 'CREATE', 'document_requests', 45, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:21:44'),
(334, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 45, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:21:54'),
(335, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 45, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:22:06'),
(336, 3, 'Document Generated', 'GENERATE', 'document_requests', 45, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_45_1771035731.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:22:11'),
(337, 3, 'Document Released', 'RELEASE', 'document_requests', 45, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:22:15'),
(338, 11, 'Document Printed', 'PRINT', 'document_requests', 45, '{\"request_id\":45,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_45_1771035731.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:22:27'),
(339, 11, 'Document Request Created', 'CREATE', 'document_requests', 51, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:47:57'),
(340, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 51, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:48:06'),
(341, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 51, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:48:14'),
(342, 3, 'Document Generated', 'GENERATE', 'document_requests', 51, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_51_1771037301.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:48:21'),
(343, 3, 'Document Released', 'RELEASE', 'document_requests', 51, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:48:25'),
(344, 11, 'Document Printed', 'PRINT', 'document_requests', 51, '{\"request_id\":51,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_51_1771037301.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:48:36'),
(345, 11, 'Document Request Created', 'CREATE', 'document_requests', 52, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:54:26'),
(346, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 52, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:54:37'),
(347, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 52, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:54:49'),
(348, 3, 'Document Generated', 'GENERATE', 'document_requests', 52, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_52_1771037697.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:54:57'),
(349, 3, 'Document Released', 'RELEASE', 'document_requests', 52, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:55:01'),
(350, 11, 'Document Printed', 'PRINT', 'document_requests', 52, '{\"request_id\":52,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_52_1771037697.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:55:13'),
(351, 11, 'Document Printed', 'PRINT', 'document_requests', 52, '{\"request_id\":52,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_52_1771037697.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:55:33'),
(352, 11, 'Document Printed', 'PRINT', 'document_requests', 52, '{\"request_id\":52,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_52_1771037697.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 02:56:35'),
(353, 11, 'Document Request Created', 'CREATE', 'document_requests', 53, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:00:51'),
(354, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 53, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:01:01'),
(355, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 53, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:01:23'),
(356, 3, 'Document Generated', 'GENERATE', 'document_requests', 53, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_53_1771038091.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:01:31'),
(357, 3, 'Document Released', 'RELEASE', 'document_requests', 53, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:01:35'),
(358, 11, 'Document Printed', 'PRINT', 'document_requests', 53, '{\"request_id\":53,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_53_1771038091.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:01:45'),
(359, 11, 'Document Request Created', 'CREATE', 'document_requests', 54, NULL, '{\"document_type\":\"Transcript of Records\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:02:27'),
(360, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 54, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:02:37'),
(361, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 54, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:02:48'),
(362, 3, 'Document Generated', 'GENERATE', 'document_requests', 54, '{\"document_type\":\"Transcript of Records\",\"file\":\"generated_54_1771038187.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:03:07'),
(363, 3, 'Document Released', 'RELEASE', 'document_requests', 54, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:03:11'),
(364, 11, 'Document Printed', 'PRINT', 'document_requests', 54, '{\"request_id\":54,\"document_type\":\"Transcript of Records\",\"file_name\":\"generated_54_1771038187.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:03:24'),
(365, 11, 'Document Request Created', 'CREATE', 'document_requests', 55, NULL, '{\"document_type\":\"Good Moral Certificate\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:05:44'),
(366, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 55, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:05:57'),
(367, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 55, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:06:09'),
(368, 3, 'Document Generated', 'GENERATE', 'document_requests', 55, '{\"document_type\":\"Good Moral Certificate\",\"file\":\"generated_55_1771038377.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:06:17'),
(369, 3, 'Document Released', 'RELEASE', 'document_requests', 55, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:06:20'),
(370, 11, 'Document Printed', 'PRINT', 'document_requests', 55, '{\"request_id\":55,\"document_type\":\"Good Moral Certificate\",\"file_name\":\"generated_55_1771038377.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:06:32'),
(371, 11, 'Document Printed', 'PRINT', 'document_requests', 55, '{\"request_id\":55,\"document_type\":\"Good Moral Certificate\",\"file_name\":\"generated_55_1771038377.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:06:39'),
(372, 11, 'Document Request Created', 'CREATE', 'document_requests', 56, NULL, '{\"document_type\":\"Certificate of Graduation\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:06:59'),
(373, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 56, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:07:08'),
(374, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 56, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:07:19'),
(375, 3, 'Document Generated', 'GENERATE', 'document_requests', 56, '{\"document_type\":\"Certificate of Graduation\",\"file\":\"generated_56_1771038453.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:07:33'),
(376, 3, 'Document Released', 'RELEASE', 'document_requests', 56, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:07:36'),
(377, 11, 'Document Printed', 'PRINT', 'document_requests', 56, '{\"request_id\":56,\"document_type\":\"Certificate of Graduation\",\"file_name\":\"generated_56_1771038453.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:07:55'),
(378, 11, 'Document Request Created', 'CREATE', 'document_requests', 57, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":4,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:08:32'),
(379, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 57, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:08:42'),
(380, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 57, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:08:52'),
(381, 3, 'Document Generated', 'GENERATE', 'document_requests', 57, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_57_1771038536.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:08:56'),
(382, 3, 'Document Released', 'RELEASE', 'document_requests', 57, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:09:00'),
(383, 11, 'Document Printed', 'PRINT', 'document_requests', 57, '{\"request_id\":57,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_57_1771038536.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:09:11'),
(384, 11, 'Document Request Created', 'CREATE', 'document_requests', 58, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":3,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:09:42'),
(385, 11, 'Document Request Created', 'CREATE', 'document_requests', 59, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":2,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:10:14'),
(386, 11, 'Document Request Created', 'CREATE', 'document_requests', 60, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":1,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:10:30'),
(387, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 58, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:10:40'),
(388, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 59, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:10:48'),
(389, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 60, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:10:55'),
(390, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 58, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:11:06'),
(391, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 59, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:11:11'),
(392, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 60, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:11:16'),
(393, 3, 'Document Generated', 'GENERATE', 'document_requests', 60, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_60_1771038690.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:11:30'),
(394, 3, 'Document Generated', 'GENERATE', 'document_requests', 59, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_59_1771038694.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:11:34'),
(395, 3, 'Document Generated', 'GENERATE', 'document_requests', 58, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_58_1771038698.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:11:38'),
(396, 3, 'Document Released', 'RELEASE', 'document_requests', 60, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:11:42'),
(397, 3, 'Document Released', 'RELEASE', 'document_requests', 58, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:11:46'),
(398, 3, 'Document Released', 'RELEASE', 'document_requests', 59, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:11:50'),
(399, 11, 'Document Printed', 'PRINT', 'document_requests', 58, '{\"request_id\":58,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_58_1771038698.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:12:04'),
(400, 11, 'Document Printed', 'PRINT', 'document_requests', 59, '{\"request_id\":59,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_59_1771038694.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:12:16'),
(401, 11, 'Document Printed', 'PRINT', 'document_requests', 60, '{\"request_id\":60,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_60_1771038690.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:12:39'),
(402, 11, 'Document Request Created', 'CREATE', 'document_requests', 61, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":4,\"grade_slip_semester\":1}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:13:07'),
(403, 11, 'Document Request Created', 'CREATE', 'document_requests', 62, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":3,\"grade_slip_semester\":1}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:13:16'),
(404, 11, 'Document Request Created', 'CREATE', 'document_requests', 63, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":2,\"grade_slip_semester\":1}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:13:29'),
(405, 11, 'Document Request Created', 'CREATE', 'document_requests', 64, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":1,\"grade_slip_semester\":1}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:14:20'),
(406, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 61, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:14:29'),
(407, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 62, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:14:36'),
(408, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 63, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:14:41'),
(409, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 64, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:14:47'),
(410, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 61, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:14:58'),
(411, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 62, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:15:04'),
(412, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 63, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:15:09'),
(413, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 64, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:15:14'),
(414, 3, 'Document Generated', 'GENERATE', 'document_requests', 61, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_61_1771038923.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:15:23'),
(415, 3, 'Document Generated', 'GENERATE', 'document_requests', 62, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_62_1771038927.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:15:27'),
(416, 3, 'Document Generated', 'GENERATE', 'document_requests', 63, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_63_1771038931.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:15:31'),
(417, 3, 'Document Generated', 'GENERATE', 'document_requests', 64, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_64_1771038935.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:15:35'),
(418, 3, 'Document Released', 'RELEASE', 'document_requests', 64, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:15:39'),
(419, 3, 'Document Released', 'RELEASE', 'document_requests', 63, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:15:43'),
(420, 3, 'Document Released', 'RELEASE', 'document_requests', 62, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:15:46'),
(421, 3, 'Document Released', 'RELEASE', 'document_requests', 61, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:15:50'),
(422, 11, 'Document Printed', 'PRINT', 'document_requests', 61, '{\"request_id\":61,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_61_1771038923.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:16:03'),
(423, 11, 'Document Printed', 'PRINT', 'document_requests', 61, '{\"request_id\":61,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_61_1771038923.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:16:14'),
(424, 11, 'Document Printed', 'PRINT', 'document_requests', 62, '{\"request_id\":62,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_62_1771038927.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:16:40'),
(425, 11, 'Document Printed', 'PRINT', 'document_requests', 61, '{\"request_id\":61,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_61_1771038923.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:16:55'),
(426, 11, 'Document Printed', 'PRINT', 'document_requests', 62, '{\"request_id\":62,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_62_1771038927.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:17:04'),
(427, 11, 'Document Printed', 'PRINT', 'document_requests', 64, '{\"request_id\":64,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_64_1771038935.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:17:22'),
(428, 11, 'Document Printed', 'PRINT', 'document_requests', 64, '{\"request_id\":64,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_64_1771038935.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:17:33'),
(429, 11, 'Document Printed', 'PRINT', 'document_requests', 62, '{\"request_id\":62,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_62_1771038927.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:17:41'),
(430, 11, 'Document Request Created', 'CREATE', 'document_requests', 65, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":3,\"grade_slip_semester\":1}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:25:31'),
(431, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 65, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:25:43'),
(432, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 65, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:25:56'),
(433, 3, 'Document Generated', 'GENERATE', 'document_requests', 65, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_65_1771039567.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:26:07'),
(434, 3, 'Document Released', 'RELEASE', 'document_requests', 65, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:26:11'),
(435, 11, 'Document Printed', 'PRINT', 'document_requests', 65, '{\"request_id\":65,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_65_1771039567.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:26:20'),
(436, 8, 'Document Request Created', 'CREATE', 'document_requests', 66, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":3,\"grade_slip_semester\":1}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:27:35'),
(437, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 66, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:27:46'),
(438, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 66, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:28:08'),
(439, 3, 'Document Generated', 'GENERATE', 'document_requests', 66, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_66_1771039693.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:28:13'),
(440, 3, 'Document Released', 'RELEASE', 'document_requests', 66, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:28:17'),
(441, 8, 'Document Printed', 'PRINT', 'document_requests', 66, '{\"request_id\":66,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_66_1771039693.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:28:30'),
(442, 8, 'Document Request Created', 'CREATE', 'document_requests', 67, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":2,\"grade_slip_semester\":1}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:28:50'),
(443, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 67, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:29:00'),
(444, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 67, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:29:13'),
(445, 3, 'Document Generated', 'GENERATE', 'document_requests', 67, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_67_1771039760.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:29:20'),
(446, 3, 'Document Released', 'RELEASE', 'document_requests', 67, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:29:24'),
(447, 8, 'Document Printed', 'PRINT', 'document_requests', 67, '{\"request_id\":67,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_67_1771039760.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:29:59'),
(448, 8, 'Document Printed', 'PRINT', 'document_requests', 66, '{\"request_id\":66,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_66_1771039693.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:30:09'),
(449, 8, 'Document Request Created', 'CREATE', 'document_requests', 68, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":2,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:41:19'),
(450, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 68, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:41:30'),
(451, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 68, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:41:50'),
(452, 3, 'Document Generated', 'GENERATE', 'document_requests', 68, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_68_1771040516.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:41:56'),
(453, 3, 'Document Released', 'RELEASE', 'document_requests', 68, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:42:00'),
(454, 8, 'Document Printed', 'PRINT', 'document_requests', 68, '{\"request_id\":68,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_68_1771040516.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:42:09'),
(455, 8, 'Document Request Created', 'CREATE', 'document_requests', 69, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":3,\"grade_slip_semester\":1}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:42:31'),
(456, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 69, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:42:41'),
(457, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 69, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:42:51'),
(458, 3, 'Document Generated', 'GENERATE', 'document_requests', 69, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_69_1771040576.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:42:56'),
(459, 3, 'Document Released', 'RELEASE', 'document_requests', 69, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:43:00'),
(460, 8, 'Document Printed', 'PRINT', 'document_requests', 69, '{\"request_id\":69,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_69_1771040576.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:43:11'),
(461, 8, 'Document Request Created', 'CREATE', 'document_requests', 70, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":3,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:47:12'),
(462, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 70, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:47:24'),
(463, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 70, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:47:37'),
(464, 3, 'Document Generated', 'GENERATE', 'document_requests', 70, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_70_1771040862.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:47:42'),
(465, 3, 'Document Released', 'RELEASE', 'document_requests', 70, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:47:46'),
(466, 8, 'Document Printed', 'PRINT', 'document_requests', 70, '{\"request_id\":70,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_70_1771040862.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:48:02'),
(467, 11, 'Document Request Created', 'CREATE', 'document_requests', 71, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":4,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:48:29'),
(468, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 71, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:48:43'),
(469, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 71, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:48:57'),
(470, 3, 'Document Generated', 'GENERATE', 'document_requests', 71, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_71_1771040947.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:49:07'),
(471, 3, 'Document Released', 'RELEASE', 'document_requests', 71, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:49:11'),
(472, 11, 'Document Printed', 'PRINT', 'document_requests', 71, '{\"request_id\":71,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_71_1771040947.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:49:33'),
(473, 11, 'Document Request Created', 'CREATE', 'document_requests', 72, NULL, '{\"document_type\":\"Transcript of Records\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:54:24');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `action_type`, `table_name`, `record_id`, `old_value`, `new_value`, `ip_address`, `user_agent`, `created_at`) VALUES
(474, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 72, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:54:38'),
(475, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 72, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:55:05'),
(476, 3, 'Document Generated', 'GENERATE', 'document_requests', 72, '{\"document_type\":\"Transcript of Records\",\"file\":\"generated_72_1771041311.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:55:11'),
(477, 3, 'Document Released', 'RELEASE', 'document_requests', 72, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:55:15'),
(478, 11, 'Document Printed', 'PRINT', 'document_requests', 72, '{\"request_id\":72,\"document_type\":\"Transcript of Records\",\"file_name\":\"generated_72_1771041311.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 03:55:32'),
(479, 11, 'Document Printed', 'PRINT', 'document_requests', 72, '{\"request_id\":72,\"document_type\":\"Transcript of Records\",\"file_name\":\"generated_72_1771041311.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:18:39'),
(480, 11, 'Document Request Created', 'CREATE', 'document_requests', 73, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":2,\"grade_slip_semester\":1}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:19:16'),
(481, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 73, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:19:26'),
(482, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 73, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:19:41'),
(483, 3, 'Document Generated', 'GENERATE', 'document_requests', 73, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_73_1771042787.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:19:47'),
(484, 3, 'Document Released', 'RELEASE', 'document_requests', 73, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:19:51'),
(485, 11, 'Document Printed', 'PRINT', 'document_requests', 73, '{\"request_id\":73,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_73_1771042787.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:20:09'),
(486, 11, 'Document Request Created', 'CREATE', 'document_requests', 74, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":1,\"grade_slip_semester\":1}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:24:53'),
(487, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 74, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:25:01'),
(488, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 74, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:25:13'),
(489, 3, 'Document Generated', 'GENERATE', 'document_requests', 74, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_74_1771043119.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:25:19'),
(490, 3, 'Document Released', 'RELEASE', 'document_requests', 74, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:25:23'),
(491, 11, 'Document Printed', 'PRINT', 'document_requests', 74, '{\"request_id\":74,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_74_1771043119.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:25:39'),
(492, 8, 'Document Request Created', 'CREATE', 'document_requests', 75, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":1,\"grade_slip_semester\":1}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:26:16'),
(493, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 75, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:26:34'),
(494, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 75, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:26:44'),
(495, 3, 'Document Generated', 'GENERATE', 'document_requests', 75, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_75_1771043209.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:26:49'),
(496, 3, 'Document Released', 'RELEASE', 'document_requests', 75, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:26:53'),
(497, 8, 'Document Printed', 'PRINT', 'document_requests', 75, '{\"request_id\":75,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_75_1771043209.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:27:05'),
(498, 8, 'Document Request Created', 'CREATE', 'document_requests', 76, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":1,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:37:42'),
(499, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 76, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:37:53'),
(500, 3, 'Document Generated', 'GENERATE', 'document_requests', 46, '{\"document_type\":\"Transcript of Records\",\"file\":\"generated_46_1771043891.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:38:11'),
(501, 3, 'Document Released', 'RELEASE', 'document_requests', 46, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:38:15'),
(502, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 76, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:38:34'),
(503, 3, 'Document Generated', 'GENERATE', 'document_requests', 76, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_76_1771043919.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:38:39'),
(504, 3, 'Document Released', 'RELEASE', 'document_requests', 76, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:38:43'),
(505, 8, 'Document Printed', 'PRINT', 'document_requests', 76, '{\"request_id\":76,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_76_1771043919.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:38:56'),
(506, 8, 'Document Request Created', 'CREATE', 'document_requests', 77, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":2,\"grade_slip_semester\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:39:20'),
(507, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 77, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:39:32'),
(508, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 77, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:39:45'),
(509, 3, 'Document Generated', 'GENERATE', 'document_requests', 77, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_77_1771043989.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:39:49'),
(510, 3, 'Document Released', 'RELEASE', 'document_requests', 77, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:39:53'),
(511, 8, 'Document Printed', 'PRINT', 'document_requests', 77, '{\"request_id\":77,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_77_1771043989.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 04:40:11'),
(512, 11, 'Document Printed', 'PRINT', 'document_requests', 74, '{\"request_id\":74,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_74_1771043119.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-14 10:39:58'),
(513, 8, 'Document Request Created', 'CREATE', 'document_requests', 1, NULL, '{\"document_type\":\"Certificate of Enrollment\",\"quantity\":1,\"grade_slip_year\":null,\"grade_slip_semester\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-15 01:37:42'),
(514, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 1, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-15 01:38:01'),
(515, 3, 'Document Request Approved', 'UPDATE', 'document_requests', 1, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-15 01:58:57'),
(516, 3, 'Document Generated', 'GENERATE', 'document_requests', 1, '{\"document_type\":\"Certificate of Enrollment\",\"file\":\"generated_1_1771120742.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-15 01:59:02'),
(517, 3, 'Document Released', 'RELEASE', 'document_requests', 1, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-15 01:59:05'),
(518, 8, 'Document Printed', 'PRINT', 'document_requests', 1, '{\"request_id\":1,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_1_1771120742.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-15 01:59:20'),
(519, 8, 'Document Printed', 'PRINT', 'document_requests', 1, '{\"request_id\":1,\"document_type\":\"Certificate of Enrollment\",\"file_name\":\"generated_1_1771120742.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-15 02:10:03'),
(520, 11, 'Document Request Created', 'CREATE', 'document_requests', 2, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":2,\"grade_slip_semester\":1}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-22 14:04:06'),
(521, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 2, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-22 14:15:10'),
(522, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 2, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-22 14:15:23'),
(523, 2, 'Document Request Approved', 'UPDATE', 'document_requests', 2, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-22 14:15:54'),
(524, 2, 'Document Generated', 'GENERATE', 'document_requests', 2, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_2_1771769767.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-22 14:16:07'),
(525, 2, 'Document Released', 'RELEASE', 'document_requests', 2, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-22 14:16:12'),
(526, 11, 'Document Printed', 'PRINT', 'document_requests', 2, '{\"request_id\":2,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_2_1771769767.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-22 14:17:36'),
(527, 11, 'Document Request Created', 'CREATE', 'document_requests', 3, NULL, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"quantity\":1,\"grade_slip_year\":3,\"grade_slip_semester\":1}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-22 14:29:29'),
(528, 2, 'Document Request Verified', 'UPDATE', 'document_requests', 3, 'Pending', 'Verified', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-22 14:30:09'),
(529, 2, 'Document Request Approved', 'UPDATE', 'document_requests', 3, 'Verified', 'Approved', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-22 14:41:49'),
(530, 2, 'Document Generated', 'GENERATE', 'document_requests', 3, '{\"document_type\":\"Grade Slip \\/ Report Card\",\"file\":\"generated_3_1771771320.html\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-22 14:42:00'),
(531, 2, 'Document Released', 'RELEASE', 'document_requests', 3, 'Document marked as released for printing', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-22 14:42:04'),
(532, 11, 'Document Printed', 'PRINT', 'document_requests', 3, '{\"request_id\":3,\"document_type\":\"Grade Slip \\/ Report Card\",\"file_name\":\"generated_3_1771771320.html\",\"ip_address\":\"::1\"}', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-22 14:42:16');

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` int(11) NOT NULL,
  `course_code` varchar(20) NOT NULL,
  `course_name` varchar(255) NOT NULL,
  `units` int(11) NOT NULL,
  `program` varchar(100) NOT NULL,
  `year_level` int(11) NOT NULL,
  `semester` int(11) NOT NULL,
  `midterm_weight` decimal(3,2) DEFAULT 0.50,
  `final_weight` decimal(3,2) DEFAULT 0.50,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `course_code`, `course_name`, `units`, `program`, `year_level`, `semester`, `midterm_weight`, `final_weight`, `created_at`, `updated_at`) VALUES
(1, 'IT 101', 'Introduction to Computing', 3, 'Information Technology', 1, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(2, 'IT 102', 'Computer Programming 1', 3, 'Information Technology', 1, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(3, 'GE 101', 'Understanding the Self', 3, 'Information Technology', 1, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(4, 'PE 1', 'Physical Education 1', 2, 'Information Technology', 1, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(5, 'IT 103', 'Computer Programming 2', 3, 'Information Technology', 1, 2, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(6, 'IT 104', 'Discrete Mathematics', 3, 'Information Technology', 1, 2, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(7, 'CS 101', 'Introduction to Computer Science', 3, 'Computer Science', 1, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(8, 'CS 102', 'Programming Fundamentals', 3, 'Computer Science', 1, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(9, 'MATH 101', 'Calculus I', 3, 'Computer Science', 1, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(10, 'ENGG 101', 'Engineering Mechanics I', 3, 'Engineering', 1, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(11, 'ENGG 102', 'Engineering Drawing', 3, 'Engineering', 1, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(12, 'BA 101', 'Principles of Management', 3, 'Business Administration', 1, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(13, 'BA 102', 'Introduction to Accounting', 3, 'Business Administration', 1, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(14, 'ACC 101', 'Financial Accounting 1', 3, 'Accountancy', 1, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(15, 'ACC 102', 'Accounting Principles', 3, 'Accountancy', 1, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(16, 'ENGG 401', 'Capstone Project 1', 3, 'Engineering', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(17, 'ENGG 402', 'Advanced Power Systems', 3, 'Engineering', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(18, 'ENGG 403', 'Industrial Automation', 3, 'Engineering', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(19, 'ENGG 404', 'Professional Practice', 2, 'Engineering', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(20, 'ENGG 405', 'Engineering Research Project', 3, 'Engineering', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-13 14:52:41'),
(21, 'ENGG 406', 'Renewable Energy Systems', 3, 'Engineering', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(22, 'ENGG 407', 'Engineering Elective', 3, 'Engineering', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(23, 'ENGG 408', 'Thesis/Dissertation', 2, 'Engineering', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(24, 'CS 401', 'Capstone Project 1', 3, 'Computer Science', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(25, 'CS 402', 'Advanced Algorithms', 3, 'Computer Science', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(26, 'CS 403', 'Artificial Intelligence', 3, 'Computer Science', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(27, 'CS 404', 'Professional Practice', 2, 'Computer Science', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(28, 'CS 405', 'Data Science Research Project', 3, 'Computer Science', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-13 14:52:41'),
(29, 'CS 406', 'Big Data Analytics', 3, 'Computer Science', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(30, 'CS 407', 'Machine Learning', 3, 'Computer Science', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(31, 'CS 408', 'Elective', 2, 'Computer Science', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(32, 'IT 401', 'Capstone Project 1', 3, 'Information Technology', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(33, 'IT 402', 'Enterprise IT Infrastructure', 3, 'Information Technology', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(34, 'IT 403', 'IT Service Management', 3, 'Information Technology', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(35, 'IT 404', 'Professional Practice', 2, 'Information Technology', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(36, 'IT 405', 'Systems Development Capstone', 3, 'Information Technology', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-13 14:52:41'),
(37, 'IT 406', 'Cloud Computing Architecture', 3, 'Information Technology', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(38, 'IT 407', 'IT Governance and Compliance', 3, 'Information Technology', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(39, 'IT 408', 'IT Professional Elective', 2, 'Information Technology', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-13 14:40:59'),
(40, 'BA 401', 'Capstone Project 1', 3, 'Business Administration', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(41, 'BA 402', 'Strategic Management', 3, 'Business Administration', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(42, 'BA 403', 'International Business', 3, 'Business Administration', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(43, 'BA 404', 'Professional Practice', 2, 'Business Administration', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(44, 'BA 405', 'Business Research Project', 3, 'Business Administration', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-13 14:52:41'),
(45, 'BA 406', 'Entrepreneurship', 3, 'Business Administration', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(46, 'BA 407', 'Business Law', 3, 'Business Administration', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(47, 'BA 408', 'Business Elective', 2, 'Business Administration', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-13 14:40:59'),
(48, 'ACC 401', 'Capstone Project 1', 3, 'Accountancy', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(49, 'ACC 402', 'Advanced Auditing', 3, 'Accountancy', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(50, 'ACC 403', 'Tax Planning and Strategy', 3, 'Accountancy', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(51, 'ACC 404', 'Professional Practice', 2, 'Accountancy', 4, 1, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(52, 'ACC 405', 'Accounting Research Project', 3, 'Accountancy', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-13 14:52:41'),
(53, 'ACC 406', 'Forensic Accounting', 3, 'Accountancy', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(54, 'ACC 407', 'International Financial Reporting', 3, 'Accountancy', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-12 02:16:59'),
(55, 'ACC 408', 'Professional Practice in Accountancy', 2, 'Accountancy', 4, 2, 0.40, 0.60, '2026-02-12 02:16:59', '2026-02-13 14:40:44'),
(58, 'MGMT 201', 'Management Accounting', 3, 'Accountancy', 2, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(59, 'TAX 201', 'Taxation 1', 3, 'Accountancy', 2, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(62, 'AUDIT 201', 'Auditing 1', 3, 'Accountancy', 2, 2, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(64, 'AUDIT 301', 'Auditing 2', 3, 'Accountancy', 3, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(65, 'TAX 301', 'Taxation 2', 3, 'Accountancy', 3, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(66, 'FINANCE 301', 'Financial Management', 3, 'Accountancy', 3, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(68, 'GE 301', 'Business Research and Development', 3, 'Accountancy', 3, 2, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(86, 'MATH 201', 'Linear Algebra', 3, 'Computer Science', 2, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(114, 'ECON 201', 'Microeconomics', 3, 'Business Administration', 2, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(121, 'ECON 301', 'Macroeconomics', 3, 'Business Administration', 3, 1, 0.50, 0.50, '2026-02-12 01:15:43', '2026-02-12 01:15:43'),
(125, 'IT 105', 'Database Management Systems', 3, 'Information Technology', 1, 2, 0.50, 0.50, '2026-02-14 00:28:17', '2026-02-14 00:28:17'),
(126, 'IT 106', 'Discrete Mathematics', 3, 'Information Technology', 1, 2, 0.50, 0.50, '2026-02-14 00:28:17', '2026-02-14 00:28:17'),
(127, 'IT 107', 'Software Engineering Principles', 3, 'Information Technology', 1, 2, 0.50, 0.50, '2026-02-14 00:28:17', '2026-02-14 00:28:17'),
(128, 'IT 108', 'Web Development Basics', 3, 'Information Technology', 1, 2, 0.50, 0.50, '2026-02-14 00:28:35', '2026-02-14 00:28:35'),
(129, 'IT 109', 'Mobile App Development Intro', 3, 'Information Technology', 1, 2, 0.50, 0.50, '2026-02-14 00:28:35', '2026-02-14 00:28:35'),
(130, 'IT 110', 'Ethics in IT', 2, 'Information Technology', 1, 2, 0.50, 0.50, '2026-02-14 00:28:35', '2026-02-14 00:28:35'),
(131, 'BA 105', 'Business Law Fundamentals', 3, 'Business Administration', 1, 1, 0.50, 0.50, '2026-02-14 00:28:35', '2026-02-14 00:28:35'),
(132, 'BA 106', 'Economics Principles', 3, 'Business Administration', 1, 1, 0.50, 0.50, '2026-02-14 00:28:35', '2026-02-14 00:28:35'),
(133, 'BA 111', 'Organizational Behavior', 3, 'Business Administration', 1, 2, 0.50, 0.50, '2026-02-14 00:28:35', '2026-02-14 00:28:35'),
(134, 'BA 112', 'Business Ethics', 3, 'Business Administration', 1, 2, 0.50, 0.50, '2026-02-14 00:28:35', '2026-02-14 00:28:35'),
(135, 'BA 113', 'Business Communication', 3, 'Business Administration', 1, 2, 0.50, 0.50, '2026-02-14 00:28:35', '2026-02-14 00:28:35'),
(136, 'BA 114', 'Introduction to Finance', 3, 'Business Administration', 1, 2, 0.50, 0.50, '2026-02-14 00:28:35', '2026-02-14 00:28:35'),
(137, 'BA 115', 'Marketing Fundamentals', 3, 'Business Administration', 1, 2, 0.50, 0.50, '2026-02-14 00:28:35', '2026-02-14 00:28:35'),
(138, 'ENGG 103', 'Calculus II', 3, 'Engineering', 1, 1, 0.50, 0.50, '2026-02-14 00:28:35', '2026-02-14 00:28:35'),
(139, 'ENGG 104', 'Physics II', 4, 'Engineering', 1, 1, 0.50, 0.50, '2026-02-14 00:28:35', '2026-02-14 00:28:35'),
(140, 'ENGG 111', 'Engineering Design I', 3, 'Engineering', 1, 2, 0.50, 0.50, '2026-02-14 00:28:35', '2026-02-14 00:28:35'),
(141, 'ENGG 112', 'Materials Science', 3, 'Engineering', 1, 2, 0.50, 0.50, '2026-02-14 00:28:35', '2026-02-14 00:28:35'),
(142, 'ENGG 113', 'Computer-Aided Design', 3, 'Engineering', 1, 2, 0.50, 0.50, '2026-02-14 00:28:35', '2026-02-14 00:28:35'),
(143, 'ENGG 114', 'Engineering Mechanics', 3, 'Engineering', 1, 2, 0.50, 0.50, '2026-02-14 00:28:35', '2026-02-14 00:28:35'),
(144, 'ENGG 115', 'Thermodynamics Intro', 3, 'Engineering', 1, 2, 0.50, 0.50, '2026-02-14 00:28:35', '2026-02-14 00:28:35'),
(145, 'ENGG 116', 'Engineering Graphics', 2, 'Engineering', 1, 2, 0.50, 0.50, '2026-02-14 00:28:35', '2026-02-14 00:28:35'),
(146, 'ACC 103', 'Introduction to Accounting', 3, 'Accountancy', 1, 1, 0.50, 0.50, '2026-02-14 00:29:16', '2026-02-14 00:29:16'),
(147, 'ACC 104', 'Financial Accounting I', 3, 'Accountancy', 1, 1, 0.50, 0.50, '2026-02-14 00:29:16', '2026-02-14 00:29:16'),
(148, 'ACC 111', 'Financial Accounting II', 3, 'Accountancy', 1, 2, 0.50, 0.50, '2026-02-14 00:29:16', '2026-02-14 00:29:16'),
(149, 'ACC 112', 'Managerial Accounting', 3, 'Accountancy', 1, 2, 0.50, 0.50, '2026-02-14 00:29:16', '2026-02-14 00:29:16'),
(150, 'ACC 113', 'Accounting Information Systems', 3, 'Accountancy', 1, 2, 0.50, 0.50, '2026-02-14 00:29:16', '2026-02-14 00:29:16'),
(151, 'ACC 114', 'Business Law & Taxation Intro', 3, 'Accountancy', 1, 2, 0.50, 0.50, '2026-02-14 00:29:16', '2026-02-14 00:29:16'),
(152, 'ACC 115', 'Business Communication', 3, 'Accountancy', 1, 2, 0.50, 0.50, '2026-02-14 00:29:16', '2026-02-14 00:29:16'),
(153, 'CS 103', 'Programming II', 4, 'Computer Science', 1, 1, 0.50, 0.50, '2026-02-14 00:29:16', '2026-02-14 00:29:16'),
(154, 'CS 104', 'Calculus II', 3, 'Computer Science', 1, 1, 0.50, 0.50, '2026-02-14 00:29:16', '2026-02-14 00:29:16'),
(155, 'CS 105', 'Data Structures', 3, 'Computer Science', 1, 2, 0.50, 0.50, '2026-02-14 00:29:16', '2026-02-14 00:29:16'),
(156, 'CS 106', 'Discrete Mathematics', 3, 'Computer Science', 1, 2, 0.50, 0.50, '2026-02-14 00:29:16', '2026-02-14 00:29:16'),
(157, 'CS 107', 'Digital Logic Design', 3, 'Computer Science', 1, 2, 0.50, 0.50, '2026-02-14 00:29:16', '2026-02-14 00:29:16'),
(158, 'CS 108', 'Computer Architecture', 3, 'Computer Science', 1, 2, 0.50, 0.50, '2026-02-14 00:29:16', '2026-02-14 00:29:16'),
(159, 'CS 109', 'Web Development Basics', 3, 'Computer Science', 1, 2, 0.50, 0.50, '2026-02-14 00:29:16', '2026-02-14 00:29:16'),
(300, 'IT 251', 'Database Management Systems', 3, 'Information Technology', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(301, 'IT 252', 'Web Development I', 3, 'Information Technology', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(302, 'IT 253', 'Object-Oriented Programming', 3, 'Information Technology', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(303, 'IT 254', 'Systems Analysis & Design', 3, 'Information Technology', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(304, 'IT 255', 'Computer Networks I', 3, 'Information Technology', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(305, 'BA 251', 'Financial Management', 3, 'Business Administration', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(306, 'BA 252', 'Marketing Management', 3, 'Business Administration', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(307, 'BA 253', 'Human Resource Management', 3, 'Business Administration', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(308, 'BA 254', 'Operations Management', 3, 'Business Administration', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(309, 'BA 255', 'Business Statistics', 3, 'Business Administration', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(310, 'ENGG 251', 'Thermodynamics', 4, 'Engineering', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(311, 'ENGG 252', 'Fluid Mechanics', 4, 'Engineering', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(312, 'ENGG 253', 'Materials Science', 3, 'Engineering', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(313, 'ENGG 254', 'Electrical Engineering Fundamentals', 4, 'Engineering', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(314, 'ENGG 255', 'Engineering Economics', 3, 'Engineering', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(315, 'ACC 251', 'Advanced Financial Accounting', 3, 'Accountancy', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(316, 'ACC 252', 'Cost Accounting', 3, 'Accountancy', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(317, 'ACC 253', 'International Accounting Standards', 3, 'Accountancy', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(318, 'ACC 254', 'Accounting Information Systems', 3, 'Accountancy', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(319, 'ACC 255', 'Business Law & Taxation Intermediate', 3, 'Accountancy', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(320, 'CS 251', 'Algorithms & Complexity', 3, 'Computer Science', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(321, 'CS 252', 'Operating Systems', 3, 'Computer Science', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(322, 'CS 253', 'Database Systems', 3, 'Computer Science', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(323, 'CS 254', 'Data Analysis', 3, 'Computer Science', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(324, 'CS 255', 'Software Engineering I', 3, 'Computer Science', 2, 1, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(325, 'IT 256', 'Mobile App Development', 3, 'Information Technology', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(326, 'IT 257', 'Data Analytics & Visualization', 3, 'Information Technology', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(327, 'IT 258', 'Cybersecurity Fundamentals', 3, 'Information Technology', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(328, 'IT 259', 'Cloud Computing', 3, 'Information Technology', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(329, 'IT 260', 'IT Service Management', 3, 'Information Technology', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(330, 'IT 261', 'Emerging Technologies', 3, 'Information Technology', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(331, 'BA 256', 'Corporate Finance', 3, 'Business Administration', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(332, 'BA 257', 'Consumer Behavior', 3, 'Business Administration', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(333, 'BA 258', 'Strategic Planning', 3, 'Business Administration', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(334, 'BA 259', 'Supply Chain Management', 3, 'Business Administration', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(335, 'BA 260', 'Organizational Behavior', 3, 'Business Administration', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(336, 'BA 261', 'International Business', 3, 'Business Administration', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(337, 'ENGG 256', 'Heat Transfer', 4, 'Engineering', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(338, 'ENGG 257', 'Control Systems', 3, 'Engineering', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(339, 'ENGG 258', 'Manufacturing Processes', 3, 'Engineering', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(340, 'ENGG 259', 'Power Systems', 3, 'Engineering', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(341, 'ENGG 260', 'Design & Analysis', 4, 'Engineering', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(342, 'ENGG 261', 'Engineering Elective', 3, 'Engineering', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(343, 'ACC 256', 'Advanced Taxation', 3, 'Accountancy', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(344, 'ACC 257', 'Forensic Accounting', 3, 'Accountancy', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(345, 'ACC 258', 'Auditing Standards', 3, 'Accountancy', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(346, 'ACC 259', 'International Taxation', 3, 'Accountancy', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(347, 'ACC 260', 'Financial Analysis & Planning', 3, 'Accountancy', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(348, 'ACC 261', 'Professional Accounting Practice', 3, 'Accountancy', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(349, 'CS 256', 'Artificial Intelligence Basics', 3, 'Computer Science', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(350, 'CS 257', 'Machine Learning', 3, 'Computer Science', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(351, 'CS 258', 'Cloud Computing & Platforms', 3, 'Computer Science', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(352, 'CS 259', 'Security & Cryptography', 3, 'Computer Science', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(353, 'CS 260', 'Software Engineering II', 3, 'Computer Science', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(354, 'CS 261', 'Systems Administration', 3, 'Computer Science', 2, 2, 0.50, 0.50, '2026-02-14 00:36:22', '2026-02-14 00:36:22'),
(355, 'IT 351', 'Advanced Database Design', 3, 'Information Technology', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(356, 'IT 352', 'Enterprise Architecture', 3, 'Information Technology', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(357, 'IT 353', 'Advanced Security', 3, 'Information Technology', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(358, 'IT 354', 'Software Testing & QA', 3, 'Information Technology', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(359, 'IT 355', 'AI & Machine Learning Applications', 3, 'Information Technology', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(360, 'BA 351', 'Advanced Finance', 3, 'Business Administration', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(361, 'BA 352', 'Digital Marketing', 3, 'Business Administration', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(362, 'BA 353', 'Organizational Development', 3, 'Business Administration', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(363, 'BA 354', 'Entrepreneurship', 3, 'Business Administration', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(364, 'BA 355', 'Research Methods in Business', 3, 'Business Administration', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(365, 'ENGG 351', 'Advanced Thermodynamics', 4, 'Engineering', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(366, 'ENGG 352', 'Process Design & Optimization', 3, 'Engineering', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(367, 'ENGG 353', 'Equipment Design', 4, 'Engineering', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(368, 'ENGG 354', 'Environmental Engineering', 3, 'Engineering', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(369, 'ENGG 355', 'Industrial Engineering', 3, 'Engineering', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(370, 'ACC 351', 'Advanced Auditing', 3, 'Accountancy', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(371, 'ACC 352', 'Corporate Taxation', 3, 'Accountancy', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(372, 'ACC 353', 'Management Accounting Systems', 3, 'Accountancy', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(373, 'ACC 354', 'Financial Statement Analysis', 3, 'Accountancy', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(374, 'ACC 355', 'Government & Non-Profit Accounting', 3, 'Accountancy', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(375, 'CS 351', 'Advanced Algorithms', 3, 'Computer Science', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(376, 'CS 352', 'Distributed Systems', 3, 'Computer Science', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(377, 'CS 353', 'Computer Vision', 3, 'Computer Science', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(378, 'CS 354', 'Advanced Machine Learning', 3, 'Computer Science', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(379, 'CS 355', 'Software Architecture', 3, 'Computer Science', 3, 1, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(380, 'IT 356', 'DevOps & Infrastructure', 3, 'Information Technology', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(381, 'IT 357', 'IT Compliance & Governance', 3, 'Information Technology', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(382, 'IT 358', 'Advanced Networking', 3, 'Information Technology', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(383, 'IT 359', 'Technical Architecture Design', 3, 'Information Technology', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(384, 'IT 360', 'Data Science Applications', 3, 'Information Technology', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(385, 'BA 356', 'Investment Management', 3, 'Business Administration', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(386, 'BA 357', 'Brand Management', 3, 'Business Administration', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(387, 'BA 358', 'Change Management', 3, 'Business Administration', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(388, 'BA 359', 'Business Negotiation', 3, 'Business Administration', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(389, 'BA 360', 'Advanced Business Analytics', 3, 'Business Administration', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(390, 'ENGG 356', 'Advanced Heat Transfer', 4, 'Engineering', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(391, 'ENGG 357', 'Plant Design & Operation', 3, 'Engineering', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(392, 'ENGG 358', 'Safety Engineering', 3, 'Engineering', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(393, 'ENGG 359', 'Pollution Control', 3, 'Engineering', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(394, 'ENGG 360', 'Project Management Advanced', 3, 'Engineering', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(395, 'ACC 356', 'Specialized Auditing', 3, 'Accountancy', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(396, 'ACC 357', 'International Taxation Advanced', 3, 'Accountancy', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(397, 'ACC 358', 'Strategic Cost Accounting', 3, 'Accountancy', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(398, 'ACC 359', 'Financial Institutions Accounting', 3, 'Accountancy', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(399, 'ACC 360', 'Fraud Investigation', 3, 'Accountancy', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(400, 'CS 356', 'Database Administration', 3, 'Computer Science', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(401, 'CS 357', 'Network Security & Administration', 3, 'Computer Science', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(402, 'CS 358', 'Cloud Development & DevOps', 3, 'Computer Science', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(403, 'CS 359', 'Advanced Data Science', 3, 'Computer Science', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03'),
(404, 'CS 360', 'Enterprise Systems', 3, 'Computer Science', 3, 2, 0.50, 0.50, '2026-02-14 00:37:03', '2026-02-14 00:37:03');

-- --------------------------------------------------------

--
-- Table structure for table `course_schedules`
--

CREATE TABLE `course_schedules` (
  `id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `day_of_week` varchar(20) NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `room_number` varchar(50) DEFAULT NULL,
  `building` varchar(100) DEFAULT NULL,
  `instructor` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `course_schedules`
--

INSERT INTO `course_schedules` (`id`, `course_id`, `day_of_week`, `start_time`, `end_time`, `room_number`, `building`, `instructor`, `created_at`, `updated_at`) VALUES
(1, 1, 'Monday', '08:00:00', '09:30:00', '101', 'IT Building', 'Prof. John Reyes', '2026-02-12 02:10:57', '2026-02-12 02:10:57'),
(2, 1, 'Wednesday', '08:00:00', '09:30:00', '101', 'IT Building', 'Prof. John Reyes', '2026-02-12 02:10:57', '2026-02-12 02:10:57'),
(3, 1, 'Friday', '08:00:00', '09:30:00', '101', 'IT Building', 'Prof. John Reyes', '2026-02-12 02:10:57', '2026-02-12 02:10:57'),
(4, 16, 'Monday', '08:00:00', '09:30:00', '305', 'Engineering Building', 'Dr. Juan Dela Cruz', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(5, 16, 'Wednesday', '08:00:00', '09:30:00', '305', 'Engineering Building', 'Dr. Juan Dela Cruz', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(6, 17, 'Tuesday', '10:00:00', '11:30:00', '306', 'Engineering Building', 'Prof. Maria Reyes', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(7, 17, 'Thursday', '10:00:00', '11:30:00', '306', 'Engineering Building', 'Prof. Maria Reyes', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(8, 18, 'Monday', '13:00:00', '14:30:00', '307', 'Engineering Building', 'Dr. Carlos Guevarra', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(9, 18, 'Wednesday', '13:00:00', '14:30:00', '307', 'Engineering Building', 'Dr. Carlos Guevarra', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(10, 19, 'Friday', '14:00:00', '15:30:00', '308', 'Engineering Building', 'Prof. Antonio Villar', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(11, 20, 'Monday', '09:00:00', '10:30:00', '309', 'Engineering Building', 'Dr. Juan Dela Cruz', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(12, 20, 'Wednesday', '09:00:00', '10:30:00', '309', 'Engineering Building', 'Dr. Juan Dela Cruz', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(13, 21, 'Tuesday', '11:00:00', '12:30:00', '310', 'Engineering Building', 'Prof. Maria Santiago', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(14, 21, 'Thursday', '11:00:00', '12:30:00', '310', 'Engineering Building', 'Prof. Maria Santiago', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(15, 22, 'Friday', '15:00:00', '16:30:00', '311', 'Engineering Building', 'Dr. Roberto Flores', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(16, 23, 'Monday', '00:00:00', '00:00:00', 'Research Lab', 'Engineering Building', 'Dr. Francisco Reyes', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(17, 32, 'Monday', '08:00:00', '09:30:00', '201', 'IT Building', 'Dr. John Smith', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(18, 32, 'Wednesday', '08:00:00', '09:30:00', '201', 'IT Building', 'Dr. John Smith', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(19, 33, 'Tuesday', '10:00:00', '11:30:00', '202', 'IT Building', 'Prof. Alice Johnson', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(20, 33, 'Thursday', '10:00:00', '11:30:00', '202', 'IT Building', 'Prof. Alice Johnson', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(21, 34, 'Monday', '13:00:00', '14:30:00', '203', 'IT Building', 'Dr. Bob Wilson', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(22, 34, 'Wednesday', '13:00:00', '14:30:00', '203', 'IT Building', 'Dr. Bob Wilson', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(23, 35, 'Friday', '14:00:00', '15:30:00', '204', 'IT Building', 'Prof. Carol Davis', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(24, 24, 'Tuesday', '08:00:00', '09:30:00', '401', 'Science Building', 'Dr. David Brown', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(25, 24, 'Thursday', '08:00:00', '09:30:00', '401', 'Science Building', 'Dr. David Brown', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(26, 25, 'Monday', '10:00:00', '11:30:00', '402', 'Science Building', 'Prof. Emma White', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(27, 25, 'Wednesday', '10:00:00', '11:30:00', '402', 'Science Building', 'Prof. Emma White', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(28, 26, 'Tuesday', '13:00:00', '14:30:00', '403', 'Science Building', 'Dr. Frank Miller', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(29, 26, 'Thursday', '13:00:00', '14:30:00', '403', 'Science Building', 'Dr. Frank Miller', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(30, 27, 'Friday', '15:00:00', '16:30:00', '404', 'Science Building', 'Prof. Grace Lee', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(31, 40, 'Monday', '08:00:00', '09:30:00', '501', 'Business Building', 'Dr. Henry Taylor', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(32, 40, 'Wednesday', '08:00:00', '09:30:00', '501', 'Business Building', 'Dr. Henry Taylor', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(33, 41, 'Tuesday', '10:00:00', '11:30:00', '502', 'Business Building', 'Prof. Iris Chang', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(34, 41, 'Thursday', '10:00:00', '11:30:00', '502', 'Business Building', 'Prof. Iris Chang', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(35, 48, 'Monday', '09:00:00', '10:30:00', '601', 'Accounting Building', 'Dr. Jack Nelson', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(36, 48, 'Wednesday', '09:00:00', '10:30:00', '601', 'Accounting Building', 'Dr. Jack Nelson', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(37, 49, 'Tuesday', '11:00:00', '12:30:00', '602', 'Accounting Building', 'Prof. Karen Young', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(38, 49, 'Thursday', '11:00:00', '12:30:00', '602', 'Accounting Building', 'Prof. Karen Young', '2026-02-12 02:17:50', '2026-02-12 02:17:50'),
(39, 12, 'Tuesday', '14:00:00', '15:30:00', '503', 'Business Building', 'Prof. Michael Brown', '2026-02-14 02:10:54', '2026-02-14 02:10:54'),
(40, 12, 'Thursday', '14:00:00', '15:30:00', '503', 'Business Building', 'Prof. Michael Brown', '2026-02-14 02:10:54', '2026-02-14 02:10:54'),
(41, 13, 'Monday', '10:00:00', '11:30:00', '504', 'Business Building', 'Dr. Patricia White', '2026-02-14 02:10:54', '2026-02-14 02:10:54'),
(42, 13, 'Wednesday', '10:00:00', '11:30:00', '504', 'Business Building', 'Dr. Patricia White', '2026-02-14 02:10:54', '2026-02-14 02:10:54'),
(43, 305, 'Monday', '08:00:00', '09:30:00', '505', 'Business Building', 'Prof. Robert Lee', '2026-02-14 02:14:07', '2026-02-14 02:14:07'),
(44, 305, 'Wednesday', '08:00:00', '09:30:00', '505', 'Business Building', 'Prof. Robert Lee', '2026-02-14 02:14:07', '2026-02-14 02:14:07'),
(45, 306, 'Tuesday', '10:00:00', '11:30:00', '506', 'Business Building', 'Prof. Sarah Martinez', '2026-02-14 02:14:07', '2026-02-14 02:14:07'),
(46, 306, 'Thursday', '10:00:00', '11:30:00', '506', 'Business Building', 'Prof. Sarah Martinez', '2026-02-14 02:14:07', '2026-02-14 02:14:07'),
(47, 307, 'Monday', '14:00:00', '15:30:00', '507', 'Business Building', 'Dr. James Wilson', '2026-02-14 02:14:07', '2026-02-14 02:14:07'),
(48, 307, 'Wednesday', '14:00:00', '15:30:00', '507', 'Business Building', 'Dr. James Wilson', '2026-02-14 02:14:07', '2026-02-14 02:14:07'),
(49, 308, 'Tuesday', '13:00:00', '14:30:00', '508', 'Business Building', 'Prof. Lisa Anderson', '2026-02-14 02:14:07', '2026-02-14 02:14:07'),
(50, 308, 'Thursday', '13:00:00', '14:30:00', '508', 'Business Building', 'Prof. Lisa Anderson', '2026-02-14 02:14:07', '2026-02-14 02:14:07'),
(51, 309, 'Friday', '10:00:00', '11:30:00', '509', 'Business Building', 'Dr. Michael Chen', '2026-02-14 02:14:07', '2026-02-14 02:14:07'),
(52, 114, 'Friday', '15:00:00', '16:30:00', '510', 'Business Building', 'Prof. David Kumar', '2026-02-14 02:14:07', '2026-02-14 02:14:07'),
(53, 305, 'Tuesday', '18:00:00', '19:30:00', NULL, 'Online', 'Prof. Robert Lee', '2026-02-14 02:16:58', '2026-02-14 02:16:58'),
(54, 306, 'Wednesday', '19:00:00', '20:30:00', NULL, 'Online', 'Prof. Sarah Martinez', '2026-02-14 02:16:58', '2026-02-14 02:16:58'),
(55, 307, 'Thursday', '18:00:00', '19:30:00', NULL, 'Online', 'Dr. James Wilson', '2026-02-14 02:16:58', '2026-02-14 02:16:58'),
(56, 308, 'Friday', '19:00:00', '20:30:00', NULL, 'Online', 'Prof. Lisa Anderson', '2026-02-14 02:16:58', '2026-02-14 02:16:58'),
(57, 309, 'Monday', '20:00:00', '21:30:00', NULL, 'Online', 'Dr. Michael Chen', '2026-02-14 02:16:58', '2026-02-14 02:16:58'),
(58, 114, 'Saturday', '10:00:00', '11:30:00', NULL, 'Online', 'Prof. David Kumar', '2026-02-14 02:16:58', '2026-02-14 02:16:58'),
(59, 2, 'Monday', '08:00:00', '09:30:00', 'Room-2', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(60, 3, 'Monday', '08:00:00', '09:30:00', 'Room-3', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(61, 4, 'Monday', '08:00:00', '09:30:00', 'Room-4', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(62, 5, 'Monday', '08:00:00', '09:30:00', 'Room-5', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(63, 6, 'Monday', '08:00:00', '09:30:00', 'Room-6', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(64, 7, 'Monday', '08:00:00', '09:30:00', 'Room-7', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(65, 8, 'Monday', '08:00:00', '09:30:00', 'Room-8', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(66, 9, 'Monday', '08:00:00', '09:30:00', 'Room-9', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(67, 10, 'Monday', '08:00:00', '09:30:00', 'Room-10', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(68, 11, 'Monday', '08:00:00', '09:30:00', 'Room-11', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(69, 14, 'Monday', '08:00:00', '09:30:00', 'Room-14', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(70, 15, 'Monday', '08:00:00', '09:30:00', 'Room-15', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(74, 64, 'Monday', '08:00:00', '09:30:00', 'Room-64', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(75, 65, 'Monday', '08:00:00', '09:30:00', 'Room-65', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(76, 66, 'Monday', '08:00:00', '09:30:00', 'Room-66', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(77, 68, 'Monday', '08:00:00', '09:30:00', 'Room-68', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(78, 86, 'Monday', '08:00:00', '09:30:00', 'Room-86', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(79, 121, 'Monday', '08:00:00', '09:30:00', 'Room-121', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(80, 125, 'Monday', '08:00:00', '09:30:00', 'Room-125', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(81, 126, 'Monday', '08:00:00', '09:30:00', 'Room-126', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(82, 127, 'Monday', '08:00:00', '09:30:00', 'Room-127', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(83, 128, 'Monday', '08:00:00', '09:30:00', 'Room-128', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(84, 129, 'Monday', '08:00:00', '09:30:00', 'Room-129', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(85, 130, 'Monday', '08:00:00', '09:30:00', 'Room-130', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(86, 131, 'Monday', '08:00:00', '09:30:00', 'Room-131', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(87, 132, 'Monday', '08:00:00', '09:30:00', 'Room-132', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(88, 133, 'Monday', '08:00:00', '09:30:00', 'Room-133', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(89, 134, 'Monday', '08:00:00', '09:30:00', 'Room-134', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(90, 135, 'Monday', '08:00:00', '09:30:00', 'Room-135', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(91, 136, 'Monday', '08:00:00', '09:30:00', 'Room-136', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(92, 137, 'Monday', '08:00:00', '09:30:00', 'Room-137', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(93, 138, 'Monday', '08:00:00', '09:30:00', 'Room-138', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(94, 139, 'Monday', '08:00:00', '09:30:00', 'Room-139', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(95, 140, 'Monday', '08:00:00', '09:30:00', 'Room-140', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(96, 141, 'Monday', '08:00:00', '09:30:00', 'Room-141', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(97, 142, 'Monday', '08:00:00', '09:30:00', 'Room-142', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(98, 143, 'Monday', '08:00:00', '09:30:00', 'Room-143', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(99, 144, 'Monday', '08:00:00', '09:30:00', 'Room-144', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(100, 145, 'Monday', '08:00:00', '09:30:00', 'Room-145', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(101, 146, 'Monday', '08:00:00', '09:30:00', 'Room-146', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(102, 147, 'Monday', '08:00:00', '09:30:00', 'Room-147', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(103, 148, 'Monday', '08:00:00', '09:30:00', 'Room-148', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(104, 149, 'Monday', '08:00:00', '09:30:00', 'Room-149', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(105, 150, 'Monday', '08:00:00', '09:30:00', 'Room-150', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(106, 151, 'Monday', '08:00:00', '09:30:00', 'Room-151', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(107, 152, 'Monday', '08:00:00', '09:30:00', 'Room-152', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(108, 153, 'Monday', '08:00:00', '09:30:00', 'Room-153', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(109, 154, 'Monday', '08:00:00', '09:30:00', 'Room-154', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(110, 155, 'Monday', '08:00:00', '09:30:00', 'Room-155', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(111, 156, 'Monday', '08:00:00', '09:30:00', 'Room-156', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(112, 157, 'Monday', '08:00:00', '09:30:00', 'Room-157', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(113, 158, 'Monday', '08:00:00', '09:30:00', 'Room-158', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(114, 159, 'Monday', '08:00:00', '09:30:00', 'Room-159', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(115, 300, 'Monday', '08:00:00', '09:30:00', 'Room-300', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(116, 301, 'Monday', '08:00:00', '09:30:00', 'Room-301', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(117, 302, 'Monday', '08:00:00', '09:30:00', 'Room-302', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(118, 303, 'Monday', '08:00:00', '09:30:00', 'Room-303', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(119, 304, 'Monday', '08:00:00', '09:30:00', 'Room-304', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(120, 310, 'Monday', '08:00:00', '09:30:00', 'Room-310', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(121, 311, 'Monday', '08:00:00', '09:30:00', 'Room-311', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(122, 312, 'Monday', '08:00:00', '09:30:00', 'Room-312', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(123, 313, 'Monday', '08:00:00', '09:30:00', 'Room-313', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(124, 314, 'Monday', '08:00:00', '09:30:00', 'Room-314', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(130, 320, 'Monday', '08:00:00', '09:30:00', 'Room-320', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(131, 321, 'Monday', '08:00:00', '09:30:00', 'Room-321', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(132, 322, 'Monday', '08:00:00', '09:30:00', 'Room-322', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(133, 323, 'Monday', '08:00:00', '09:30:00', 'Room-323', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(134, 324, 'Monday', '08:00:00', '09:30:00', 'Room-324', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(135, 325, 'Monday', '08:00:00', '09:30:00', 'Room-325', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(136, 326, 'Monday', '08:00:00', '09:30:00', 'Room-326', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(137, 327, 'Monday', '08:00:00', '09:30:00', 'Room-327', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(138, 328, 'Monday', '08:00:00', '09:30:00', 'Room-328', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(139, 329, 'Monday', '08:00:00', '09:30:00', 'Room-329', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(140, 330, 'Monday', '08:00:00', '09:30:00', 'Room-330', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(147, 337, 'Monday', '08:00:00', '09:30:00', 'Room-337', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(148, 338, 'Monday', '08:00:00', '09:30:00', 'Room-338', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(149, 339, 'Monday', '08:00:00', '09:30:00', 'Room-339', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(150, 340, 'Monday', '08:00:00', '09:30:00', 'Room-340', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(151, 341, 'Monday', '08:00:00', '09:30:00', 'Room-341', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(152, 342, 'Monday', '08:00:00', '09:30:00', 'Room-342', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(159, 349, 'Monday', '08:00:00', '09:30:00', 'Room-349', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(160, 350, 'Monday', '08:00:00', '09:30:00', 'Room-350', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(161, 351, 'Monday', '08:00:00', '09:30:00', 'Room-351', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(162, 352, 'Monday', '08:00:00', '09:30:00', 'Room-352', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(163, 353, 'Monday', '08:00:00', '09:30:00', 'Room-353', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(164, 354, 'Monday', '08:00:00', '09:30:00', 'Room-354', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(165, 355, 'Monday', '08:00:00', '09:30:00', 'Room-355', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(166, 356, 'Monday', '08:00:00', '09:30:00', 'Room-356', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(167, 357, 'Monday', '08:00:00', '09:30:00', 'Room-357', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(168, 358, 'Monday', '08:00:00', '09:30:00', 'Room-358', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(169, 359, 'Monday', '08:00:00', '09:30:00', 'Room-359', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(170, 360, 'Monday', '08:00:00', '09:30:00', 'Room-360', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(171, 361, 'Monday', '08:00:00', '09:30:00', 'Room-361', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(172, 362, 'Monday', '08:00:00', '09:30:00', 'Room-362', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(173, 363, 'Monday', '08:00:00', '09:30:00', 'Room-363', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(174, 364, 'Monday', '08:00:00', '09:30:00', 'Room-364', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(175, 365, 'Monday', '08:00:00', '09:30:00', 'Room-365', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(176, 366, 'Monday', '08:00:00', '09:30:00', 'Room-366', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(177, 367, 'Monday', '08:00:00', '09:30:00', 'Room-367', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(178, 368, 'Monday', '08:00:00', '09:30:00', 'Room-368', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(179, 369, 'Monday', '08:00:00', '09:30:00', 'Room-369', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(180, 370, 'Monday', '08:00:00', '09:30:00', 'Room-370', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(181, 371, 'Monday', '08:00:00', '09:30:00', 'Room-371', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(182, 372, 'Monday', '08:00:00', '09:30:00', 'Room-372', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(183, 373, 'Monday', '08:00:00', '09:30:00', 'Room-373', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(184, 374, 'Monday', '08:00:00', '09:30:00', 'Room-374', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(185, 375, 'Monday', '08:00:00', '09:30:00', 'Room-375', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(186, 376, 'Monday', '08:00:00', '09:30:00', 'Room-376', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(187, 377, 'Monday', '08:00:00', '09:30:00', 'Room-377', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(188, 378, 'Monday', '08:00:00', '09:30:00', 'Room-378', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(189, 379, 'Monday', '08:00:00', '09:30:00', 'Room-379', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(190, 380, 'Monday', '08:00:00', '09:30:00', 'Room-380', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(191, 381, 'Monday', '08:00:00', '09:30:00', 'Room-381', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(192, 382, 'Monday', '08:00:00', '09:30:00', 'Room-382', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(193, 383, 'Monday', '08:00:00', '09:30:00', 'Room-383', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(194, 384, 'Monday', '08:00:00', '09:30:00', 'Room-384', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(195, 385, 'Monday', '08:00:00', '09:30:00', 'Room-385', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(196, 386, 'Monday', '08:00:00', '09:30:00', 'Room-386', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(197, 387, 'Monday', '08:00:00', '09:30:00', 'Room-387', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(198, 388, 'Monday', '08:00:00', '09:30:00', 'Room-388', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(199, 389, 'Monday', '08:00:00', '09:30:00', 'Room-389', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(200, 390, 'Monday', '08:00:00', '09:30:00', 'Room-390', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(201, 391, 'Monday', '08:00:00', '09:30:00', 'Room-391', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(202, 392, 'Monday', '08:00:00', '09:30:00', 'Room-392', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(203, 393, 'Monday', '08:00:00', '09:30:00', 'Room-393', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(204, 394, 'Monday', '08:00:00', '09:30:00', 'Room-394', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(205, 395, 'Monday', '08:00:00', '09:30:00', 'Room-395', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(206, 396, 'Monday', '08:00:00', '09:30:00', 'Room-396', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(207, 397, 'Monday', '08:00:00', '09:30:00', 'Room-397', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(208, 398, 'Monday', '08:00:00', '09:30:00', 'Room-398', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(209, 399, 'Monday', '08:00:00', '09:30:00', 'Room-399', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(210, 400, 'Monday', '08:00:00', '09:30:00', 'Room-400', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(211, 401, 'Monday', '08:00:00', '09:30:00', 'Room-401', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(212, 402, 'Monday', '08:00:00', '09:30:00', 'Room-402', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(213, 403, 'Monday', '08:00:00', '09:30:00', 'Room-403', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(214, 404, 'Monday', '08:00:00', '09:30:00', 'Room-404', 'Main Building', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(314, 2, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(315, 3, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(316, 4, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(317, 5, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(318, 6, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(319, 7, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(320, 8, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(321, 9, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(322, 10, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(323, 11, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(324, 12, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(325, 14, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(326, 15, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(330, 64, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(331, 65, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(332, 66, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(333, 68, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(334, 86, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(335, 114, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(336, 121, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(337, 125, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(338, 126, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(339, 127, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(340, 128, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(341, 129, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(342, 130, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(343, 131, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(344, 132, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(345, 133, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(346, 134, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(347, 135, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(348, 136, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(349, 137, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(350, 138, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(351, 139, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(352, 140, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(353, 141, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(354, 142, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(355, 143, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(356, 144, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(357, 145, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(358, 146, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(359, 147, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(360, 148, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(361, 149, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(362, 150, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(363, 151, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(364, 152, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(365, 153, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(366, 154, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(367, 155, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(368, 156, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(369, 157, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(370, 158, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(371, 159, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(372, 300, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(373, 301, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(374, 302, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(375, 303, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(376, 304, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(377, 308, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(378, 309, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(379, 310, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(380, 311, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(381, 312, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(382, 313, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(383, 314, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(389, 320, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(390, 321, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(391, 322, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(392, 323, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(393, 324, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(394, 325, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(395, 326, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(396, 327, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(397, 328, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(398, 329, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(399, 330, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(406, 337, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(407, 338, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(408, 339, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(409, 340, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(410, 341, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(411, 342, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(418, 349, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(419, 350, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(420, 351, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(421, 352, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(422, 353, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(423, 354, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(424, 355, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(425, 356, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(426, 357, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(427, 358, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(428, 359, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(429, 360, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(430, 361, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(431, 362, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(432, 363, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(433, 364, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(434, 365, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(435, 366, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(436, 367, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(437, 368, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(438, 369, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(439, 370, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(440, 371, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(441, 372, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(442, 373, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(443, 374, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(444, 375, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(445, 376, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(446, 377, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(447, 378, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(448, 379, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(449, 380, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(450, 381, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(451, 382, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(452, 383, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(453, 384, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(454, 385, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(455, 386, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(456, 387, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(457, 388, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(458, 389, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(459, 390, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(460, 391, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(461, 392, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(462, 393, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(463, 394, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(464, 395, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(465, 396, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(466, 397, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(467, 398, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(468, 399, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(469, 400, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(470, 401, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(471, 402, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(472, 403, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(473, 404, 'Wednesday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:20:25', '2026-02-14 02:20:25'),
(569, 331, 'Tuesday', '10:00:00', '11:30:00', '520', 'Business Building', 'Instructor TBA', '2026-02-14 02:52:48', '2026-02-14 02:52:48'),
(570, 331, 'Thursday', '10:00:00', '11:30:00', '520', 'Business Building', 'Instructor TBA', '2026-02-14 02:52:48', '2026-02-14 02:52:48'),
(571, 331, 'Friday', '19:00:00', '20:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:52:48', '2026-02-14 02:52:48'),
(572, 332, 'Wednesday', '13:00:00', '14:30:00', '521', 'Business Building', 'Instructor TBA', '2026-02-14 02:52:48', '2026-02-14 02:52:48'),
(573, 332, 'Friday', '13:00:00', '14:30:00', '521', 'Business Building', 'Instructor TBA', '2026-02-14 02:52:48', '2026-02-14 02:52:48'),
(574, 332, 'Tuesday', '19:00:00', '20:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:52:48', '2026-02-14 02:52:48'),
(575, 333, 'Monday', '15:00:00', '16:30:00', '522', 'Business Building', 'Instructor TBA', '2026-02-14 02:52:48', '2026-02-14 02:52:48'),
(576, 333, 'Thursday', '15:00:00', '16:30:00', '522', 'Business Building', 'Instructor TBA', '2026-02-14 02:52:48', '2026-02-14 02:52:48'),
(577, 333, 'Saturday', '09:00:00', '10:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:52:48', '2026-02-14 02:52:48'),
(578, 334, 'Tuesday', '14:00:00', '15:30:00', '523', 'Business Building', 'Instructor TBA', '2026-02-14 02:52:48', '2026-02-14 02:52:48'),
(579, 334, 'Friday', '14:00:00', '15:30:00', '523', 'Business Building', 'Instructor TBA', '2026-02-14 02:52:48', '2026-02-14 02:52:48'),
(580, 334, 'Wednesday', '20:00:00', '21:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:52:48', '2026-02-14 02:52:48'),
(581, 335, 'Wednesday', '11:00:00', '12:30:00', '524', 'Business Building', 'Instructor TBA', '2026-02-14 02:52:48', '2026-02-14 02:52:48'),
(582, 335, 'Friday', '11:00:00', '12:30:00', '524', 'Business Building', 'Instructor TBA', '2026-02-14 02:52:48', '2026-02-14 02:52:48'),
(583, 335, 'Monday', '19:00:00', '20:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:52:48', '2026-02-14 02:52:48'),
(584, 336, 'Monday', '11:00:00', '12:30:00', '525', 'Business Building', 'Instructor TBA', '2026-02-14 02:52:48', '2026-02-14 02:52:48'),
(585, 336, 'Friday', '11:00:00', '12:30:00', '525', 'Business Building', 'Instructor TBA', '2026-02-14 02:52:48', '2026-02-14 02:52:48'),
(586, 336, 'Saturday', '10:30:00', '12:00:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:52:48', '2026-02-14 02:52:48'),
(587, 315, 'Tuesday', '09:00:00', '10:30:00', '610', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(588, 315, 'Thursday', '09:00:00', '10:30:00', '610', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(589, 315, 'Friday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(590, 316, 'Wednesday', '10:00:00', '11:30:00', '611', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(591, 316, 'Friday', '10:00:00', '11:30:00', '611', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(592, 316, 'Monday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(593, 317, 'Monday', '13:00:00', '14:30:00', '612', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(594, 317, 'Thursday', '13:00:00', '14:30:00', '612', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(595, 317, 'Saturday', '09:00:00', '10:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(596, 318, 'Tuesday', '14:00:00', '15:30:00', '613', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(597, 318, 'Friday', '14:00:00', '15:30:00', '613', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(598, 318, 'Wednesday', '19:00:00', '20:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(599, 319, 'Wednesday', '15:00:00', '16:30:00', '614', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(600, 319, 'Friday', '15:00:00', '16:30:00', '614', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(601, 319, 'Tuesday', '19:00:00', '20:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(602, 343, 'Monday', '10:00:00', '11:30:00', '615', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(603, 343, 'Wednesday', '10:00:00', '11:30:00', '615', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(604, 343, 'Thursday', '19:00:00', '20:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(605, 344, 'Tuesday', '11:00:00', '12:30:00', '616', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(606, 344, 'Thursday', '11:00:00', '12:30:00', '616', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(607, 344, 'Saturday', '10:00:00', '11:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(608, 345, 'Wednesday', '11:00:00', '12:30:00', '617', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(609, 345, 'Friday', '11:00:00', '12:30:00', '617', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12');
INSERT INTO `course_schedules` (`id`, `course_id`, `day_of_week`, `start_time`, `end_time`, `room_number`, `building`, `instructor`, `created_at`, `updated_at`) VALUES
(610, 345, 'Monday', '19:00:00', '20:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(611, 346, 'Monday', '14:00:00', '15:30:00', '618', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(612, 346, 'Friday', '14:00:00', '15:30:00', '618', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(613, 346, 'Tuesday', '20:00:00', '21:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(614, 347, 'Tuesday', '15:00:00', '16:30:00', '619', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(615, 347, 'Friday', '15:00:00', '16:30:00', '619', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(616, 347, 'Thursday', '20:00:00', '21:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(617, 348, 'Wednesday', '14:00:00', '15:30:00', '620', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(618, 348, 'Thursday', '14:00:00', '15:30:00', '620', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(619, 348, 'Saturday', '11:00:00', '12:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(620, 62, 'Monday', '08:00:00', '09:30:00', '621', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(621, 62, 'Wednesday', '08:00:00', '09:30:00', '621', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(622, 62, 'Friday', '19:00:00', '20:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(623, 58, 'Tuesday', '13:00:00', '14:30:00', '622', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(624, 58, 'Thursday', '13:00:00', '14:30:00', '622', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(625, 58, 'Monday', '20:00:00', '21:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(626, 59, 'Wednesday', '09:00:00', '10:30:00', '623', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(627, 59, 'Friday', '09:00:00', '10:30:00', '623', 'Accounting Building', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12'),
(628, 59, 'Thursday', '18:00:00', '19:30:00', NULL, 'Online', 'Instructor TBA', '2026-02-14 02:58:12', '2026-02-14 02:58:12');

-- --------------------------------------------------------

--
-- Table structure for table `destruction_log`
--

CREATE TABLE `destruction_log` (
  `id` int(11) NOT NULL,
  `intake_id` int(11) NOT NULL,
  `destruction_reason` varchar(50) DEFAULT NULL,
  `destruction_method` varchar(50) DEFAULT NULL,
  `destruction_notes` text DEFAULT NULL,
  `destroyed_by` int(11) NOT NULL,
  `destroyed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `ip_address` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `digital_signatures`
--

CREATE TABLE `digital_signatures` (
  `id` int(11) NOT NULL,
  `request_id` int(11) NOT NULL,
  `signature_path` varchar(255) DEFAULT NULL,
  `signed_by` int(11) DEFAULT NULL,
  `signed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `signature_reason` text DEFAULT NULL,
  `is_valid` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `document_drafts`
--

CREATE TABLE `document_drafts` (
  `id` int(11) NOT NULL,
  `request_id` int(11) NOT NULL,
  `draft_content` longtext DEFAULT NULL,
  `draft_file_path` varchar(255) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `document_files`
--

CREATE TABLE `document_files` (
  `id` int(11) NOT NULL,
  `request_id` int(11) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_size` int(11) DEFAULT NULL,
  `file_type` varchar(10) DEFAULT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `uploaded_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `document_files`
--

INSERT INTO `document_files` (`id`, `request_id`, `file_name`, `file_path`, `file_size`, `file_type`, `uploaded_at`, `uploaded_by`) VALUES
(1, 1, 'generated_1_1771120742.html', 'C:\\xampp\\htdocs\\schoolmanagement/uploads/documents/generated_1_1771120742.html', 13303, NULL, '2026-02-15 01:59:02', 3),
(2, 2, 'generated_2_1771769767.html', 'C:\\xampp\\htdocs\\schoolmanagement/uploads/documents/generated_2_1771769767.html', 6791, NULL, '2026-02-22 14:16:07', 2),
(3, 3, 'generated_3_1771771320.html', 'C:\\xampp\\htdocs\\schoolmanagement/uploads/documents/generated_3_1771771320.html', 6938, NULL, '2026-02-22 14:42:00', 2);

-- --------------------------------------------------------

--
-- Table structure for table `document_intake`
--

CREATE TABLE `document_intake` (
  `id` int(11) NOT NULL,
  `student_name` varchar(100) NOT NULL,
  `student_id` varchar(20) DEFAULT NULL,
  `document_type` varchar(100) NOT NULL,
  `doc_condition` varchar(20) DEFAULT NULL,
  `physical_location` varchar(255) DEFAULT NULL,
  `date_found` date DEFAULT NULL,
  `date_received` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `assessment_notes` longtext DEFAULT NULL,
  `intake_status` varchar(20) DEFAULT 'assessed',
  `created_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `ip_address` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `document_requests`
--

CREATE TABLE `document_requests` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `document_type` varchar(100) NOT NULL,
  `status` varchar(20) DEFAULT 'Pending',
  `purpose` text DEFAULT NULL,
  `quantity` int(11) DEFAULT 1,
  `requested_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `verified_at` timestamp NULL DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `released_at` timestamp NULL DEFAULT NULL,
  `rejected_reason` text DEFAULT NULL,
  `created_by` int(11) NOT NULL,
  `verified_by` int(11) DEFAULT NULL,
  `approved_by` int(11) DEFAULT NULL,
  `released_by` int(11) DEFAULT NULL,
  `grade_slip_year` int(11) DEFAULT NULL,
  `grade_slip_semester` int(11) DEFAULT NULL,
  `archived_at` timestamp NULL DEFAULT NULL,
  `archived_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `document_requests`
--

INSERT INTO `document_requests` (`id`, `student_id`, `document_type`, `status`, `purpose`, `quantity`, `requested_at`, `verified_at`, `approved_at`, `released_at`, `rejected_reason`, `created_by`, `verified_by`, `approved_by`, `released_by`, `grade_slip_year`, `grade_slip_semester`, `archived_at`, `archived_by`) VALUES
(1, 4, 'Certificate of Enrollment', 'Released', 'SEWR', 1, '2026-02-15 01:37:42', '2026-02-14 18:38:01', '2026-02-14 18:58:57', '2026-02-14 18:59:05', NULL, 8, 2, 3, 3, NULL, NULL, NULL, NULL),
(2, 7, 'Grade Slip / Report Card', 'Released', 'uhgdvy', 1, '2026-02-22 14:04:06', '2026-02-22 07:15:23', '2026-02-22 07:15:54', '2026-02-22 07:16:12', NULL, 11, 2, 2, 2, 2, 1, NULL, NULL),
(3, 7, 'Grade Slip / Report Card', 'Released', 'efesfesfs', 1, '2026-02-22 14:29:29', '2026-02-22 07:30:09', '2026-02-22 07:41:49', '2026-02-22 07:42:04', NULL, 11, 2, 2, 2, 3, 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `manual_archives`
--

CREATE TABLE `manual_archives` (
  `id` int(11) NOT NULL,
  `student_name` varchar(100) NOT NULL,
  `student_id` varchar(20) DEFAULT NULL,
  `document_type` varchar(100) NOT NULL,
  `doc_condition` varchar(20) DEFAULT 'good',
  `date_found` date DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `ip_address` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `print_history`
--

CREATE TABLE `print_history` (
  `id` int(11) NOT NULL,
  `request_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `printed_by` int(11) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `printed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `print_history`
--

INSERT INTO `print_history` (`id`, `request_id`, `student_id`, `printed_by`, `ip_address`, `user_agent`, `printed_at`) VALUES
(1, 1, 4, 8, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-15 01:59:20'),
(2, 1, 4, 8, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-15 02:10:03'),
(3, 2, 7, 11, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-22 14:17:36'),
(4, 3, 7, 11, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-22 14:42:16');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `student_id` varchar(20) NOT NULL,
  `course` varchar(100) DEFAULT NULL,
  `year_level` int(11) DEFAULT NULL,
  `section` varchar(20) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `admission_date` date DEFAULT NULL,
  `graduation_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `user_id`, `student_id`, `course`, `year_level`, `section`, `date_of_birth`, `gender`, `admission_date`, `graduation_date`, `created_at`, `updated_at`) VALUES
(3, 7, '2024-001', 'Information Technology', 3, 'BSIT-3A', '2002-08-15', 'Female', '2022-06-01', '2026-05-30', '2026-02-12 00:41:37', '2026-02-12 00:41:37'),
(4, 8, '2024-002', 'Business Administration', 2, 'BSBA-2B', '2003-03-20', 'Male', '2023-06-01', '2027-05-30', '2026-02-12 00:41:37', '2026-02-12 00:41:37'),
(5, 9, '2024-003', 'Computer Science', 1, 'BSCS-1A', '2004-11-08', 'Female', '2024-06-01', '2028-05-30', '2026-02-12 00:41:37', '2026-02-12 00:41:37'),
(6, 10, '2024-004', 'Engineering', 4, 'BSEE-4C', '2001-05-12', 'Male', '2021-06-01', '2025-05-30', '2026-02-12 00:41:37', '2026-02-12 00:41:37'),
(7, 11, '2024-005', 'Accountancy', 2, 'BSAC-2A', '2003-07-22', 'Female', '2023-06-01', '2027-05-30', '2026-02-12 00:41:37', '2026-02-12 00:41:37'),
(8, 4, '10001', '', 1, NULL, '0000-00-00', '0', '2026-02-12', NULL, '2026-02-12 00:46:59', '2026-02-12 00:46:59');

-- --------------------------------------------------------

--
-- Table structure for table `student_enrollments`
--

CREATE TABLE `student_enrollments` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `academic_year` int(11) NOT NULL,
  `semester` int(11) NOT NULL,
  `enrollment_status` varchar(20) DEFAULT 'Enrolled',
  `enrollment_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_grades`
--

CREATE TABLE `student_grades` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `midterm` decimal(5,2) DEFAULT 0.00,
  `final` decimal(5,2) DEFAULT 0.00,
  `attendance` int(11) DEFAULT 0,
  `participation` int(11) DEFAULT 0,
  `assignment_score` decimal(5,2) DEFAULT 0.00,
  `final_grade` decimal(5,2) GENERATED ALWAYS AS (round(`midterm` * 0.5 + `final` * 0.5,2)) STORED,
  `remarks` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_grades`
--

INSERT INTO `student_grades` (`id`, `student_id`, `course_id`, `midterm`, `final`, `attendance`, `participation`, `assignment_score`, `remarks`, `created_at`, `updated_at`) VALUES
(1, 3, 1, 93.92, 92.87, 76, 79, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(2, 3, 2, 94.06, 93.18, 87, 75, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(3, 3, 3, 93.18, 93.85, 76, 81, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(4, 3, 4, 93.21, 93.97, 91, 85, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(5, 3, 5, 93.69, 94.00, 95, 76, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(6, 4, 1, 87.26, 86.52, 87, 88, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(7, 4, 2, 85.48, 86.52, 81, 89, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(8, 4, 3, 86.84, 87.30, 83, 88, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(9, 4, 4, 86.66, 86.08, 76, 87, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(10, 4, 5, 87.07, 85.77, 84, 81, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(11, 5, 1, 97.41, 98.08, 87, 85, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(12, 5, 2, 97.75, 98.11, 86, 82, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(13, 5, 3, 96.88, 97.66, 91, 75, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(14, 5, 4, 97.27, 96.95, 91, 70, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(15, 5, 5, 96.52, 97.33, 87, 72, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(16, 6, 1, 84.08, 84.38, 87, 81, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(17, 6, 2, 83.85, 84.26, 81, 73, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(18, 6, 3, 83.96, 85.20, 78, 74, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(19, 6, 4, 84.29, 84.05, 81, 81, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(20, 6, 5, 85.54, 85.72, 94, 81, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(21, 7, 1, 92.38, 92.11, 80, 77, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(22, 7, 2, 93.39, 92.60, 87, 78, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(23, 7, 3, 92.81, 92.25, 92, 74, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(24, 7, 4, 92.77, 93.07, 84, 74, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(25, 7, 5, 93.05, 93.99, 82, 74, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(26, 5, 7, 97.19, 98.40, 95, 89, 89.00, NULL, '2026-02-12 01:18:32', '2026-02-14 04:32:41'),
(27, 5, 8, 98.01, 96.46, 94, 95, 83.00, NULL, '2026-02-12 01:18:32', '2026-02-14 04:32:41'),
(28, 5, 9, 97.85, 97.45, 100, 86, 95.00, NULL, '2026-02-12 01:18:32', '2026-02-14 04:32:41'),
(31, 7, 58, 90.08, 90.53, 83, 78, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(32, 7, 59, 89.25, 89.47, 88, 81, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(35, 7, 62, 90.42, 90.51, 84, 80, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(50, 3, 32, 81.15, 80.95, 87, 82, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(51, 3, 33, 81.09, 80.39, 88, 83, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(52, 3, 34, 80.50, 81.14, 85, 81, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(53, 3, 35, 81.99, 80.32, 89, 82, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(54, 3, 36, 81.42, 81.95, 90, 84, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(55, 3, 37, 81.31, 80.49, 87, 82, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(56, 3, 38, 80.31, 81.89, 88, 83, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(57, 3, 39, 80.32, 81.72, 86, 80, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(61, 4, 114, 85.36, 85.84, 86, 79, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(68, 4, 121, 79.78, 80.22, 85, 82, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(72, 4, 40, 76.65, 76.75, 87, 82, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(73, 4, 41, 77.19, 77.07, 88, 83, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(74, 4, 42, 77.16, 77.99, 85, 81, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(75, 4, 43, 77.86, 76.74, 89, 82, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(76, 4, 44, 77.50, 76.66, 90, 84, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(77, 4, 45, 78.20, 78.41, 87, 82, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(78, 4, 46, 76.82, 78.26, 88, 83, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(79, 4, 47, 78.23, 77.78, 86, 80, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(83, 5, 86, 94.84, 95.23, 86, 79, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(94, 5, 24, 82.95, 82.56, 87, 82, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(95, 5, 25, 82.94, 82.00, 88, 83, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(96, 5, 26, 82.14, 81.71, 85, 81, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(97, 5, 27, 81.08, 81.28, 89, 82, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(98, 5, 28, 82.12, 81.74, 90, 84, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(99, 5, 29, 81.30, 82.30, 87, 82, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(100, 5, 30, 82.55, 82.85, 88, 83, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(101, 5, 31, 81.56, 82.24, 86, 80, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(116, 6, 16, 74.99, 75.27, 87, 82, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(117, 6, 17, 74.87, 76.06, 88, 83, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(118, 6, 18, 75.20, 75.33, 85, 81, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(119, 6, 19, 74.53, 76.17, 89, 82, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(120, 6, 20, 74.77, 74.83, 90, 84, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(121, 6, 21, 75.36, 75.78, 87, 82, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(122, 6, 22, 76.35, 75.89, 88, 83, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(123, 6, 23, 75.90, 75.31, 86, 80, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(125, 7, 64, 81.99, 81.09, 87, 82, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(126, 7, 65, 81.38, 81.54, 83, 78, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(127, 7, 66, 81.47, 80.60, 88, 81, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(129, 7, 68, 80.51, 80.66, 89, 83, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(130, 7, 48, 76.34, 74.86, 87, 82, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(131, 7, 49, 76.48, 75.04, 88, 83, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(132, 7, 50, 74.99, 75.02, 85, 81, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(133, 7, 51, 75.35, 74.92, 89, 82, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(134, 7, 52, 75.73, 75.10, 90, 84, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(135, 7, 53, 75.54, 75.60, 87, 82, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(136, 7, 54, 76.59, 75.37, 88, 83, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(137, 7, 55, 76.28, 76.49, 86, 80, 0.00, NULL, '2026-02-12 01:15:43', '2026-02-14 04:32:41'),
(138, 6, 10, 83.86, 84.93, 85, 82, 0.00, NULL, '2026-02-13 13:15:25', '2026-02-14 04:32:41'),
(139, 6, 11, 85.22, 85.51, 84, 81, 0.00, NULL, '2026-02-13 13:15:25', '2026-02-14 04:32:41'),
(140, 4, 12, 85.59, 85.54, 85, 81, 0.00, NULL, '2026-02-13 13:15:25', '2026-02-14 04:32:41'),
(141, 4, 13, 85.61, 86.10, 84, 80, 0.00, NULL, '2026-02-13 13:15:25', '2026-02-14 04:32:41'),
(142, 7, 14, 93.02, 92.71, 87, 82, 0.00, NULL, '2026-02-13 13:15:25', '2026-02-14 04:32:41'),
(143, 7, 15, 92.48, 92.26, 85, 83, 0.00, NULL, '2026-02-13 13:15:25', '2026-02-14 04:32:41'),
(144, 3, 6, 94.34, 92.89, 86, 82, 0.00, NULL, '2026-02-13 13:15:25', '2026-02-14 04:32:41'),
(145, 3, 125, 92.90, 93.32, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(146, 3, 126, 93.37, 94.40, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(147, 3, 127, 93.34, 92.98, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(148, 3, 128, 94.35, 94.32, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(149, 3, 129, 94.00, 92.55, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(150, 3, 130, 94.21, 92.87, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(151, 3, 300, 90.41, 90.08, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(152, 3, 301, 91.46, 91.31, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(153, 3, 302, 90.43, 90.51, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(154, 3, 303, 91.53, 90.39, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(155, 3, 304, 91.61, 91.15, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(156, 3, 325, 91.20, 90.81, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(157, 3, 326, 90.74, 91.54, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(158, 3, 327, 89.74, 90.37, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(159, 3, 328, 90.87, 91.51, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(160, 3, 329, 91.22, 89.84, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(161, 3, 330, 89.80, 89.75, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(162, 3, 355, 83.40, 82.95, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(163, 3, 356, 83.03, 82.83, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(164, 3, 357, 81.52, 81.65, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(165, 3, 358, 82.16, 82.36, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(166, 3, 359, 81.81, 82.48, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(167, 3, 380, 83.48, 82.43, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(168, 3, 381, 82.23, 82.35, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(169, 3, 382, 81.55, 83.23, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(170, 3, 383, 81.98, 82.70, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(171, 3, 384, 82.07, 82.74, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(176, 4, 131, 85.82, 86.07, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(177, 4, 132, 85.56, 86.24, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(178, 4, 133, 87.19, 85.91, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(179, 4, 134, 86.65, 86.17, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(180, 4, 135, 85.58, 86.06, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(181, 4, 136, 86.21, 85.57, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(182, 4, 137, 85.87, 85.33, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(183, 4, 305, 84.47, 85.95, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(184, 4, 306, 84.26, 85.32, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(185, 4, 307, 85.75, 84.67, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(186, 4, 308, 86.02, 85.97, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(187, 4, 309, 85.68, 84.39, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(188, 4, 331, 84.81, 84.80, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(189, 4, 332, 85.44, 84.73, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(190, 4, 333, 85.23, 85.85, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(191, 4, 334, 85.48, 85.73, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(192, 4, 335, 84.10, 85.24, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(193, 4, 336, 85.79, 85.11, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(194, 4, 360, 80.84, 79.72, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(195, 4, 361, 79.23, 80.14, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(196, 4, 362, 80.15, 79.45, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(197, 4, 363, 79.95, 80.56, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(198, 4, 364, 80.09, 79.88, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(199, 4, 385, 80.28, 78.92, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(200, 4, 386, 78.90, 78.88, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(201, 4, 387, 80.81, 80.59, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(202, 4, 388, 79.63, 79.52, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(203, 4, 389, 79.87, 79.90, 0, 0, 0.00, NULL, '2026-02-14 00:58:29', '2026-02-14 04:32:41'),
(207, 5, 153, 96.61, 98.26, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(208, 5, 154, 97.07, 98.16, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(209, 5, 155, 97.20, 97.08, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(210, 5, 156, 97.40, 97.35, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(211, 5, 157, 98.14, 98.23, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(212, 5, 158, 98.31, 96.45, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(213, 5, 159, 96.91, 96.79, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(214, 5, 320, 94.27, 94.75, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(215, 5, 321, 95.11, 95.42, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(216, 5, 322, 93.91, 95.42, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(217, 5, 323, 95.53, 95.53, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(218, 5, 324, 95.21, 95.57, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(219, 5, 349, 94.38, 95.34, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(220, 5, 350, 95.67, 94.48, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(221, 5, 351, 95.55, 94.43, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(222, 5, 352, 95.65, 95.09, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(223, 5, 353, 94.66, 94.14, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(224, 5, 354, 94.87, 94.08, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(225, 5, 375, 86.22, 87.82, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(226, 5, 376, 86.32, 87.97, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(227, 5, 377, 86.76, 87.73, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(228, 5, 378, 86.22, 87.76, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(229, 5, 379, 88.00, 86.57, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(230, 5, 400, 86.70, 87.63, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(231, 5, 401, 87.92, 86.57, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(232, 5, 402, 86.92, 86.73, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(233, 5, 403, 86.73, 87.34, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(234, 5, 404, 86.34, 87.53, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(238, 6, 138, 84.15, 85.35, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(239, 6, 139, 84.48, 84.54, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(240, 6, 140, 85.42, 85.66, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(241, 6, 141, 84.24, 84.37, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(242, 6, 142, 85.32, 85.67, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(243, 6, 143, 84.56, 83.96, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(244, 6, 144, 84.32, 83.89, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(245, 6, 145, 84.68, 83.89, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(246, 6, 310, 85.78, 84.67, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(247, 6, 311, 85.99, 85.93, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(248, 6, 312, 85.68, 84.58, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(249, 6, 313, 85.86, 85.56, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(250, 6, 314, 84.21, 84.37, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(251, 6, 337, 85.21, 84.94, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(252, 6, 338, 85.04, 84.36, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(253, 6, 339, 84.68, 84.33, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(254, 6, 340, 85.59, 84.97, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(255, 6, 341, 84.04, 85.29, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(256, 6, 342, 84.32, 85.74, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(257, 6, 365, 79.34, 78.95, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(258, 6, 366, 79.11, 79.06, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(259, 6, 367, 78.34, 78.86, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(260, 6, 368, 77.64, 78.00, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(261, 6, 369, 79.43, 79.52, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(262, 6, 390, 77.68, 78.18, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(263, 6, 391, 78.22, 78.91, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(264, 6, 392, 78.27, 78.97, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(265, 6, 393, 78.41, 79.47, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(266, 6, 394, 78.51, 78.49, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(269, 7, 146, 93.66, 93.68, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(270, 7, 147, 93.38, 93.84, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(271, 7, 148, 93.03, 93.62, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(272, 7, 149, 92.98, 92.02, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(273, 7, 150, 93.16, 93.72, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(274, 7, 151, 93.10, 92.30, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(275, 7, 152, 92.18, 93.97, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(276, 7, 315, 90.46, 89.74, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(277, 7, 316, 90.14, 90.31, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(278, 7, 317, 89.95, 89.62, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(279, 7, 318, 91.07, 89.34, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(280, 7, 319, 90.28, 90.21, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(281, 7, 343, 91.03, 89.34, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(282, 7, 344, 90.42, 90.89, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(283, 7, 345, 90.03, 90.30, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(284, 7, 346, 90.24, 91.12, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(285, 7, 347, 89.71, 90.00, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(286, 7, 348, 89.69, 89.26, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(287, 7, 370, 80.98, 80.24, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(288, 7, 371, 80.17, 82.02, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(289, 7, 372, 81.50, 81.33, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(290, 7, 373, 82.04, 80.10, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(291, 7, 374, 80.30, 81.10, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(292, 7, 395, 80.52, 81.17, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(293, 7, 396, 80.20, 81.40, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(294, 7, 397, 80.29, 81.14, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(295, 7, 398, 80.76, 80.25, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41'),
(296, 7, 399, 80.87, 81.49, 0, 0, 0.00, NULL, '2026-02-14 00:58:30', '2026-02-14 04:32:41');

-- --------------------------------------------------------

--
-- Table structure for table `system_logs`
--

CREATE TABLE `system_logs` (
  `id` int(11) NOT NULL,
  `log_type` varchar(50) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `details` longtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `id` int(11) NOT NULL,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` longtext DEFAULT NULL,
  `setting_type` varchar(20) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`id`, `setting_key`, `setting_value`, `setting_type`, `description`, `updated_by`, `updated_at`) VALUES
(1, 'school_name', 'Your School Name', 'string', 'Name of the school', NULL, '2026-02-11 00:28:03'),
(2, 'school_address', 'School Address', 'string', 'Physical address of the school', NULL, '2026-02-11 00:28:03'),
(3, 'school_phone', '+1-234-567-8900', 'string', 'Contact phone number', NULL, '2026-02-11 00:28:03'),
(4, 'school_email', 'registrar@school.edu', 'string', 'Registrar email address', NULL, '2026-02-11 00:28:03'),
(5, 'processing_days', '5', 'number', 'Number of days to process document requests', NULL, '2026-02-11 00:28:03'),
(6, 'enable_digital_signatures', '1', 'boolean', 'Enable digital signatures for documents', NULL, '2026-02-11 00:28:03'),
(7, 'max_upload_size', '5242880', 'number', 'Maximum file upload size in bytes', NULL, '2026-02-11 00:28:03');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `role` int(11) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `password`, `first_name`, `last_name`, `role`, `phone`, `address`, `created_at`, `updated_at`, `is_active`) VALUES
(1, 'admin@school.edu', '$2y$10$ywXLlS.Omf5hH7xeeK8A1efIn4pduDXMIOPdDbZ881Q4m0DfWZrEe', 'System', 'Administrator', 4, '+1-234-567-8900', NULL, '2026-02-10 04:36:58', '2026-02-10 04:36:58', 1),
(2, 'registrar@school.edu', '$2y$10$n.inXRWFyAzjaNR1Q/hDmOCFOtBoZGLkiYN1.FjsTRFV/tmhc32ti', 'Registrar', 'Staff', 2, '+1-234-567-8901', NULL, '2026-02-10 04:36:58', '2026-02-10 04:36:58', 1),
(3, 'head@school.edu', '$2y$10$OxRICwyAYt89GYJ8ZZNIg.q76kPajnzhQdqcr9oyCzbU88z7mf9Li', 'Head', 'Registrar', 3, '+1-234-567-8902', NULL, '2026-02-10 04:36:58', '2026-02-10 04:36:58', 1),
(4, 'student@school.edu', '$2y$10$sr7idwsA2qPlV3E5ajeU4.nF6YYMS09Rqp8MFd8XT/PAMxbVaCWQq', 'Demo', 'Student', 1, '+1-234-567-8903', NULL, '2026-02-10 04:36:58', '2026-02-10 04:36:58', 1),
(7, 'maria.santos@student.edu', '$2y$10$uuEIDOtgdEs8AtSuu9xGvOVFOOM5vYZhZDF3MQQMOwHcH5av3DsY2', 'Maria', 'Santos', 1, NULL, NULL, '2026-02-12 00:41:37', '2026-02-12 00:48:00', 1),
(8, 'juan.cruz@student.edu', '$2y$10$uuEIDOtgdEs8AtSuu9xGvOVFOOM5vYZhZDF3MQQMOwHcH5av3DsY2', 'Juan', 'Cruz', 1, NULL, NULL, '2026-02-12 00:41:37', '2026-02-12 00:48:00', 1),
(9, 'ana.reyes@student.edu', '$2y$10$uuEIDOtgdEs8AtSuu9xGvOVFOOM5vYZhZDF3MQQMOwHcH5av3DsY2', 'Ana', 'Reyes', 1, NULL, NULL, '2026-02-12 00:41:37', '2026-02-12 00:48:00', 1),
(10, 'carlos.garcia@student.edu', '$2y$10$uuEIDOtgdEs8AtSuu9xGvOVFOOM5vYZhZDF3MQQMOwHcH5av3DsY2', 'Carlos', 'Garcia', 1, NULL, NULL, '2026-02-12 00:41:37', '2026-02-12 00:48:00', 1),
(11, 'rosa.lopez@student.edu', '$2y$10$uuEIDOtgdEs8AtSuu9xGvOVFOOM5vYZhZDF3MQQMOwHcH5av3DsY2', 'Rosa', 'Lopez', 1, NULL, NULL, '2026-02-12 00:41:37', '2026-02-12 00:48:00', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_created_at` (`created_at`),
  ADD KEY `idx_action` (`action`),
  ADD KEY `idx_audit_logs_date` (`created_at`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `course_code` (`course_code`);

--
-- Indexes for table `course_schedules`
--
ALTER TABLE `course_schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_id` (`course_id`);

--
-- Indexes for table `destruction_log`
--
ALTER TABLE `destruction_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `destroyed_by` (`destroyed_by`),
  ADD KEY `idx_intake_id` (`intake_id`),
  ADD KEY `idx_destroyed_at` (`destroyed_at`);

--
-- Indexes for table `digital_signatures`
--
ALTER TABLE `digital_signatures`
  ADD PRIMARY KEY (`id`),
  ADD KEY `signed_by` (`signed_by`),
  ADD KEY `idx_request_id` (`request_id`);

--
-- Indexes for table `document_drafts`
--
ALTER TABLE `document_drafts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `idx_request_id` (`request_id`);

--
-- Indexes for table `document_files`
--
ALTER TABLE `document_files`
  ADD PRIMARY KEY (`id`),
  ADD KEY `uploaded_by` (`uploaded_by`),
  ADD KEY `idx_request_id` (`request_id`);

--
-- Indexes for table `document_intake`
--
ALTER TABLE `document_intake`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `idx_student_name` (`student_name`),
  ADD KEY `idx_intake_status` (`intake_status`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `document_requests`
--
ALTER TABLE `document_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `verified_by` (`verified_by`),
  ADD KEY `approved_by` (`approved_by`),
  ADD KEY `released_by` (`released_by`),
  ADD KEY `idx_student_id` (`student_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_requested_at` (`requested_at`),
  ADD KEY `idx_document_requests_status` (`status`),
  ADD KEY `idx_document_requests_student` (`student_id`);

--
-- Indexes for table `manual_archives`
--
ALTER TABLE `manual_archives`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `idx_student_name` (`student_name`),
  ADD KEY `idx_document_type` (`document_type`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `print_history`
--
ALTER TABLE `print_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `printed_by` (`printed_by`),
  ADD KEY `idx_request_id` (`request_id`),
  ADD KEY `idx_student_id` (`student_id`),
  ADD KEY `idx_printed_at` (`printed_at`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD UNIQUE KEY `student_id` (`student_id`),
  ADD KEY `idx_student_id` (`student_id`),
  ADD KEY `idx_course` (`course`);

--
-- Indexes for table `student_enrollments`
--
ALTER TABLE `student_enrollments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `enrollment_unique` (`student_id`,`course_id`,`academic_year`,`semester`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `course_id` (`course_id`);

--
-- Indexes for table `student_grades`
--
ALTER TABLE `student_grades`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_student_course` (`student_id`,`course_id`),
  ADD KEY `course_id` (`course_id`);

--
-- Indexes for table `system_logs`
--
ALTER TABLE `system_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_log_type` (`log_type`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`),
  ADD KEY `updated_by` (`updated_by`),
  ADD KEY `idx_setting_key` (`setting_key`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_role` (`role`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=533;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=405;

--
-- AUTO_INCREMENT for table `course_schedules`
--
ALTER TABLE `course_schedules`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=629;

--
-- AUTO_INCREMENT for table `destruction_log`
--
ALTER TABLE `destruction_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `digital_signatures`
--
ALTER TABLE `digital_signatures`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `document_drafts`
--
ALTER TABLE `document_drafts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `document_files`
--
ALTER TABLE `document_files`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `document_intake`
--
ALTER TABLE `document_intake`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `document_requests`
--
ALTER TABLE `document_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `manual_archives`
--
ALTER TABLE `manual_archives`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `print_history`
--
ALTER TABLE `print_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `student_enrollments`
--
ALTER TABLE `student_enrollments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_grades`
--
ALTER TABLE `student_grades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=297;

--
-- AUTO_INCREMENT for table `system_logs`
--
ALTER TABLE `system_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `audit_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `course_schedules`
--
ALTER TABLE `course_schedules`
  ADD CONSTRAINT `course_schedules_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `destruction_log`
--
ALTER TABLE `destruction_log`
  ADD CONSTRAINT `destruction_log_ibfk_1` FOREIGN KEY (`intake_id`) REFERENCES `document_intake` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `destruction_log_ibfk_2` FOREIGN KEY (`destroyed_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `digital_signatures`
--
ALTER TABLE `digital_signatures`
  ADD CONSTRAINT `digital_signatures_ibfk_1` FOREIGN KEY (`request_id`) REFERENCES `document_requests` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `digital_signatures_ibfk_2` FOREIGN KEY (`signed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `document_drafts`
--
ALTER TABLE `document_drafts`
  ADD CONSTRAINT `document_drafts_ibfk_1` FOREIGN KEY (`request_id`) REFERENCES `document_requests` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `document_drafts_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `document_files`
--
ALTER TABLE `document_files`
  ADD CONSTRAINT `document_files_ibfk_1` FOREIGN KEY (`request_id`) REFERENCES `document_requests` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `document_files_ibfk_2` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `document_intake`
--
ALTER TABLE `document_intake`
  ADD CONSTRAINT `document_intake_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `document_requests`
--
ALTER TABLE `document_requests`
  ADD CONSTRAINT `document_requests_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `document_requests_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `document_requests_ibfk_3` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `document_requests_ibfk_4` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `document_requests_ibfk_5` FOREIGN KEY (`released_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `manual_archives`
--
ALTER TABLE `manual_archives`
  ADD CONSTRAINT `manual_archives_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `print_history`
--
ALTER TABLE `print_history`
  ADD CONSTRAINT `print_history_ibfk_1` FOREIGN KEY (`request_id`) REFERENCES `document_requests` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `print_history_ibfk_2` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `print_history_ibfk_3` FOREIGN KEY (`printed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `students_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_enrollments`
--
ALTER TABLE `student_enrollments`
  ADD CONSTRAINT `student_enrollments_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `student_enrollments_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_grades`
--
ALTER TABLE `student_grades`
  ADD CONSTRAINT `student_grades_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`),
  ADD CONSTRAINT `student_grades_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`);

--
-- Constraints for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD CONSTRAINT `system_settings_ibfk_1` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
