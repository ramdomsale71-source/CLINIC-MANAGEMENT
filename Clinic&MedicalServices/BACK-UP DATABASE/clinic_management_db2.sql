-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 26, 2026 at 10:47 AM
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
-- Database: `clinic_management_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `ip_address` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `description`, `ip_address`, `created_at`) VALUES
(1, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: nurse1', '::1', '2026-02-16 23:52:18'),
(2, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: nurse1', '::1', '2026-02-16 23:52:50'),
(3, 1, 'LOGIN', 'User logged in', '::1', '2026-02-16 23:59:50'),
(4, 1, 'LOGOUT', 'User logged out', '::1', '2026-02-17 00:00:18'),
(5, 1, 'LOGIN', 'User logged in', '::1', '2026-02-17 00:01:24'),
(6, 1, 'LOGOUT', 'User logged out', '::1', '2026-02-17 00:01:30'),
(7, 1, 'LOGIN', 'User logged in', '::1', '2026-02-17 00:05:09'),
(8, 1, 'LOGOUT', 'User logged out', '::1', '2026-02-17 00:29:42'),
(9, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: nurse1', '::1', '2026-02-17 00:29:46'),
(10, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: nurse1', '::1', '2026-02-17 00:29:49'),
(11, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: nurse1', '::1', '2026-02-17 00:29:59'),
(12, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: nurse1', '::1', '2026-02-17 00:30:00'),
(13, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: nurse1', '::1', '2026-02-17 00:30:00'),
(14, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: nurse1', '::1', '2026-02-17 00:30:01'),
(15, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: nurse1', '::1', '2026-02-17 00:30:01'),
(16, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: nurse1', '::1', '2026-02-17 00:30:02'),
(17, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: nurse1', '::1', '2026-02-17 00:30:02'),
(18, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: nurse1', '::1', '2026-02-17 00:30:13'),
(19, 1, 'LOGIN', 'User logged in', '::1', '2026-02-17 00:30:33'),
(20, 1, 'LOGIN', 'User logged in', '::1', '2026-02-17 01:41:02'),
(21, 1, 'LOGIN', 'User logged in', '::1', '2026-02-17 02:33:11'),
(22, 1, 'LOGOUT', 'User logged out', '::1', '2026-02-17 02:36:57'),
(23, 1, 'LOGIN', 'User logged in', '::1', '2026-02-17 02:38:05'),
(24, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record for student: STU-2024-001', '::1', '2026-02-17 02:46:50'),
(25, 1, 'ADD_MEDICINE', 'Added medicine: Test Medicine', '::1', '2026-02-17 03:52:13'),
(26, 1, 'ADD_MEDICINE', 'Added medicine: Test Medicine', '::1', '2026-02-17 03:55:36'),
(27, 1, 'ADD_MEDICINE', 'Added medicine: YAKAPSULE', '::1', '2026-02-17 03:58:36'),
(28, 1, 'ADD_MEDICINE', 'Added medicine: koksilon', '::1', '2026-02-17 04:04:34'),
(29, 1, 'ADD_MEDICINE', 'Added medicine: hj', '::1', '2026-02-17 04:07:20'),
(30, 1, 'UPDATE_MEDICINE', 'Updated medicine: Amoxicillin', '::1', '2026-02-17 04:09:41'),
(31, 1, 'UPDATE_MEDICINE', 'Updated medicine: Amoxicillin', '::1', '2026-02-17 04:09:52'),
(32, 1, 'REPORT_INCIDENT', 'Reported incident for student: MATEO', '::1', '2026-02-17 05:39:17'),
(33, 1, 'REPORT_INCIDENT', 'Reported incident for student: kupal', '::1', '2026-02-17 05:41:27'),
(34, 1, 'REPORT_INCIDENT', 'Reported incident for student: Tanga', '::1', '2026-02-17 05:50:17'),
(35, 1, 'LOGOUT', 'User logged out', '::1', '2026-02-17 05:55:11'),
(36, 1, 'LOGIN', 'User logged in', '::1', '2026-02-17 11:45:17'),
(37, 1, 'REPORT_INCIDENT', 'Reported incident for student: TEST', '::1', '2026-02-17 12:54:42'),
(38, 1, 'REPORT_INCIDENT', 'Reported incident for student: TEST4', '::1', '2026-02-17 13:01:27'),
(39, 1, 'LOGOUT', 'User logged out', '::1', '2026-02-17 13:02:23'),
(40, 1, 'LOGIN', 'User logged in', '::1', '2026-02-17 13:03:56'),
(41, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record for student: STU-2024-001', '::1', '2026-02-17 13:04:24'),
(42, 1, 'LOGIN', 'User logged in', '::1', '2026-02-17 15:09:50'),
(43, 1, 'LOGOUT', 'User logged out', '::1', '2026-02-17 15:12:22'),
(44, 1, 'LOGIN', 'User logged in', '::1', '2026-02-17 15:12:24'),
(45, 1, 'LOGIN', 'User logged in', '::1', '2026-02-17 15:26:37'),
(46, 1, 'CREATE_MEDICAL_RECORD', 'Created medical record for student: STU-2024-020', '::1', '2026-02-17 15:29:17'),
(47, 1, 'CREATE_MEDICAL_RECORD', 'Created medical record for student: STU-2024-021', '::1', '2026-02-18 08:10:41'),
(48, 1, 'CREATE_MEDICAL_RECORD', 'Created medical record for student: STU-2024-023', '::1', '2026-02-18 08:20:13'),
(49, 1, 'DISPENSE_MEDICINE', 'Auto-dispensed 100 of medicine ID: 6 during consultation', '::1', '2026-02-18 08:24:06'),
(50, 1, 'CREATE_CONSULTATION', 'Logged consultation for student: STU-2024-023', '::1', '2026-02-18 08:24:06'),
(51, 1, 'CREATE_MEDICAL_RECORD', 'Created medical record for student: STU-2024-024', '::1', '2026-02-18 09:15:22'),
(52, 1, 'DISPENSE_MEDICINE', 'Auto-dispensed 20 of medicine ID: 6 during consultation', '::1', '2026-02-18 09:17:19'),
(53, 1, 'CREATE_CONSULTATION', 'Logged consultation for student: STU-2024-024', '::1', '2026-02-18 09:17:19'),
(54, 1, 'DISPENSE_MEDICINE', 'Auto-dispensed 100 of medicine ID: 12 during consultation', '::1', '2026-02-18 09:27:43'),
(55, 1, 'CREATE_CONSULTATION', 'Logged consultation for student: STU-2024-023', '::1', '2026-02-18 09:27:43'),
(56, 1, 'DISPENSE_MEDICINE', 'Auto-dispensed 100 of medicine ID: 12 during consultation', '::1', '2026-02-18 09:34:26'),
(57, 1, 'CREATE_CONSULTATION', 'Logged consultation for student: STU-2024-023', '::1', '2026-02-18 09:34:26'),
(58, 1, 'LOGIN', 'User logged in', '::1', '2026-02-17 15:29:19'),
(59, 1, 'DISPENSE_MEDICINE', 'Auto-dispensed 20 of medicine ID: 16 during consultation', '::1', '2026-02-18 09:52:05'),
(60, 1, 'CREATE_CONSULTATION', 'Logged consultation for student: STU-2024-023', '::1', '2026-02-18 09:52:05'),
(61, 1, 'DISPENSE_MEDICINE', 'Auto-dispensed 20 of medicine ID: 20 during consultation', '::1', '2026-02-18 10:25:45'),
(62, 1, 'CREATE_CONSULTATION', 'Logged consultation for student: STU-2024-023', '::1', '2026-02-18 10:25:45'),
(63, 1, 'DISPENSE_MEDICINE', 'Auto-dispensed 20 of medicine ID: 11 during consultation', '::1', '2026-02-18 10:28:57'),
(64, 1, 'CREATE_CONSULTATION', 'Logged consultation for student: STU-2024-023', '::1', '2026-02-18 10:28:57'),
(65, 1, 'CREATE_CONSULTATION', 'Logged consultation for student: STU-2024-023', '::1', '2026-02-18 10:31:45'),
(66, 1, 'CREATE_CONSULTATION', 'Logged consultation for student: STU-2024-023', '::1', '2026-02-18 10:33:49'),
(67, 1, 'CREATE_CONSULTATION', 'Logged consultation for student: STU-2024-023', '::1', '2026-02-18 10:36:22'),
(68, 1, 'DISPENSE_MEDICINE', 'Auto-dispensed 20 of medicine ID: 8 during consultation', '::1', '2026-02-18 10:39:27'),
(69, 1, 'CREATE_CONSULTATION', 'Logged consultation for student: STU-2024-023', '::1', '2026-02-18 10:39:27'),
(70, 1, 'LOGOUT', 'User logged out', '::1', '2026-02-18 11:05:14'),
(71, 1, 'LOGIN', 'User logged in', '::1', '2026-02-18 11:05:21'),
(72, 1, 'LOGOUT', 'User logged out', '::1', '2026-02-18 11:16:43'),
(73, 1, 'LOGIN', 'User logged in', '::1', '2026-02-18 11:16:47'),
(74, 1, 'DISPENSE_MEDICINE', 'Auto-dispensed 20 of medicine ID: 10 during consultation', '::1', '2026-02-18 12:16:28'),
(75, 1, 'CREATE_CONSULTATION', 'Logged consultation for student: STU-2024-023', '::1', '2026-02-18 12:16:28'),
(76, 1, 'UPDATE_MEDICINE', 'Updated medicine: Paracetamol', '::1', '2026-02-18 12:19:47'),
(77, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: maria.santos@school.edu', '::1', '2026-02-18 12:45:06'),
(78, 1, 'LOGIN', 'User logged in', '::1', '2026-02-18 12:45:09'),
(79, 1, 'LOGOUT', 'User logged out', '::1', '2026-02-18 12:49:27'),
(80, 1, 'LOGIN', 'User logged in', '::1', '2026-02-18 12:49:53'),
(81, 1, 'LOGIN', 'User logged in', '::1', '2026-02-18 12:51:36'),
(82, 1, 'LOGOUT', 'User logged out', '::1', '2026-02-18 12:57:31'),
(83, 1, 'LOGIN', 'User logged in', '::1', '2026-02-18 12:57:34'),
(84, 1, 'LOGOUT', 'User logged out', '::1', '2026-02-18 12:57:40'),
(85, 1, 'LOGIN', 'User logged in', '::1', '2026-02-18 13:21:11'),
(86, 1, 'LOGIN', 'User logged in', '::1', '2026-02-18 13:28:38'),
(87, 1, 'LOGIN', 'User logged in', '::1', '2026-02-19 11:33:10'),
(88, 1, 'LOGIN', 'User logged in', '::1', '2026-02-19 11:35:15'),
(89, 1, 'LOGOUT', 'User logged out', '::1', '2026-02-19 11:50:59'),
(90, 1, 'LOGIN', 'User logged in', '::1', '2026-02-19 11:51:03'),
(91, 1, 'LOGIN', 'User logged in', '::1', '2026-02-19 12:06:03'),
(92, 1, 'LOGIN', 'User logged in', '::1', '2026-02-19 15:09:20'),
(93, 1, 'LOGOUT', 'User logged out', '::1', '2026-02-19 15:34:46'),
(94, 1, 'LOGIN', 'User logged in', '::1', '2026-02-19 15:36:03'),
(95, 1, 'LOGIN', 'User logged in', '::1', '2026-02-19 23:30:39'),
(96, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 13', '::1', '2026-02-20 01:02:25'),
(97, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 13', '::1', '2026-02-20 01:04:20'),
(98, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 13', '::1', '2026-02-20 01:05:17'),
(99, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 13', '::1', '2026-02-20 01:09:44'),
(100, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 13', '::1', '2026-02-20 01:12:12'),
(101, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 13', '::1', '2026-02-20 01:12:17'),
(102, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 13', '::1', '2026-02-20 01:12:32'),
(103, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 13', '::1', '2026-02-20 01:13:38'),
(104, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 13', '::1', '2026-02-20 01:13:45'),
(105, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 13', '::1', '2026-02-20 01:14:18'),
(106, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 13', '::1', '2026-02-20 01:15:14'),
(107, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 13', '::1', '2026-02-20 01:15:32'),
(108, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 13', '::1', '2026-02-20 01:15:38'),
(109, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 13', '::1', '2026-02-20 01:15:40'),
(110, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 13', '::1', '2026-02-20 01:15:40'),
(111, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 13', '::1', '2026-02-20 01:15:47'),
(112, 1, 'LOGIN', 'User logged in', '::1', '2026-02-20 01:54:20'),
(113, 1, 'LOGIN', 'User logged in', '::1', '2026-02-20 01:59:54'),
(114, 1, 'LOGIN', 'User logged in', '::1', '2026-02-20 02:00:19'),
(115, 1, 'LOGIN', 'User logged in', '::1', '2026-02-20 02:11:31'),
(116, 1, 'LOGIN', 'User logged in', '::1', '2026-02-20 07:28:38'),
(117, 1, 'LOGIN', 'User logged in', '::1', '2026-02-20 07:42:27'),
(118, 1, 'LOGIN', 'User logged in', '::1', '2026-02-20 07:45:05'),
(119, 1, 'LOGIN', 'User logged in', '::1', '2026-02-20 07:47:08'),
(120, 1, 'LOGIN', 'User logged in', '::1', '2026-02-20 07:48:21'),
(121, 1, 'LOGIN', 'User logged in', '::1', '2026-02-20 07:54:39'),
(122, 1, 'CREATE_MEDICAL_RECORD', 'Created medical record for student: STU-2024-025', '::1', '2026-02-21 10:09:37'),
(123, 1, 'CREATE_MEDICAL_RECORD', 'Created medical record for student: STU-2024-026', '::1', '2026-02-21 10:11:08'),
(124, 1, 'CREATE_MEDICAL_RECORD', 'Created medical record for student: STU-2024-027', '::1', '2026-02-21 10:19:55'),
(125, 1, 'CREATE_MEDICAL_RECORD', 'Created medical record for student: STU-2024-028', '::1', '2026-02-21 10:25:39'),
(126, 1, 'CREATE_MEDICAL_RECORD', 'Created medical record for student: STU-2024-029', '::1', '2026-02-21 10:41:56'),
(127, 1, 'CREATE_MEDICAL_RECORD', 'Created medical record for student: STU-2024-030', '::1', '2026-02-21 11:22:21'),
(128, 1, 'CREATE_MEDICAL_RECORD', 'Created medical record for student: STU-2024-031', '::1', '2026-02-21 11:27:49'),
(129, 1, 'CREATE_MEDICAL_RECORD', 'Created medical record for student: STU-2024-032', '::1', '2026-02-21 11:29:27'),
(130, 1, 'CREATE_MEDICAL_RECORD', 'Created medical record for student: STU-2024-033', '::1', '2026-02-21 11:40:55'),
(131, 1, 'CREATE_MEDICAL_RECORD', 'Created medical record for student: STU-2024-034', '::1', '2026-02-21 11:46:41'),
(132, 1, 'CREATE_MEDICAL_RECORD', 'Created medical record for student: STU-2024-035', '::1', '2026-02-21 12:07:05'),
(133, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 24', '::1', '2026-02-21 12:10:46'),
(134, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 24', '::1', '2026-02-21 12:10:46'),
(135, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 24', '::1', '2026-02-21 12:10:47'),
(136, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 24', '::1', '2026-02-21 12:10:47'),
(137, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 24', '::1', '2026-02-21 12:11:00'),
(138, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 24', '::1', '2026-02-21 12:11:00'),
(139, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 24', '::1', '2026-02-21 12:11:13'),
(140, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 24', '::1', '2026-02-21 12:11:16'),
(141, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 23', '::1', '2026-02-21 12:14:28'),
(142, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 23', '::1', '2026-02-21 12:14:28'),
(143, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 23', '::1', '2026-02-21 12:28:00'),
(144, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 23', '::1', '2026-02-21 12:28:08'),
(145, 1, 'LOGIN', 'User logged in', '::1', '2026-02-22 06:16:53'),
(146, 1, 'LOGIN', 'User logged in', '::1', '2026-02-22 06:39:13'),
(147, 1, 'LOGOUT', 'User logged out', '::1', '2026-02-22 14:45:52'),
(148, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: angeladelacruz@educ.com', '::1', '2026-02-22 14:46:29'),
(149, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: angelicadelacruz@educ.com', '::1', '2026-02-22 14:47:44'),
(150, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: angelicadelacruz@educ.com', '::1', '2026-02-22 14:48:08'),
(151, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: angelicadelacruz@educ.com', '::1', '2026-02-22 14:48:18'),
(152, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: nurse@clinic.local', '::1', '2026-02-22 14:48:41'),
(153, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: angelicadelacruz@educ.com', '::1', '2026-02-22 14:49:46'),
(154, NULL, 'LOGIN_FAILED', 'Failed login attempt for user: angelicadelacruz@educ.com', '::1', '2026-02-22 14:49:55'),
(155, 1, 'LOGIN', 'User logged in', '::1', '2026-02-22 14:51:26'),
(156, 1, 'LOGIN', 'User logged in', '::1', '2026-02-25 12:19:24'),
(157, 1, 'LOGIN', 'User logged in', '::1', '2026-02-26 01:39:08'),
(158, 1, 'LOGIN', 'User logged in', '::1', '2026-02-26 09:38:42'),
(159, 1, 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: 13', '::1', '2026-02-26 09:43:51');

-- --------------------------------------------------------

--
-- Table structure for table `consultations`
--

CREATE TABLE `consultations` (
  `id` int(11) NOT NULL,
  `student_id` varchar(50) NOT NULL,
  `visit_date` datetime NOT NULL,
  `reason` text NOT NULL,
  `vital_signs` text DEFAULT NULL,
  `bp_systolic` int(11) DEFAULT NULL,
  `bp_diastolic` int(11) DEFAULT NULL,
  `temperature` decimal(5,2) DEFAULT NULL,
  `pulse` int(11) DEFAULT NULL,
  `diagnosis` text DEFAULT NULL,
  `treatment` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `reviewed_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `consultations`
--

INSERT INTO `consultations` (`id`, `student_id`, `visit_date`, `reason`, `vital_signs`, `bp_systolic`, `bp_diastolic`, `temperature`, `pulse`, `diagnosis`, `treatment`, `notes`, `created_by`, `reviewed_by`, `created_at`, `updated_at`) VALUES
(4, 'STU-2024-001', '2025-02-10 09:30:00', 'Asthma attack symptoms', 'All vital signs monitored', 120, 80, 37.50, 78, 'Mild asthma exacerbation', 'Prescribed inhaler, rest recommended', 'Patient responsive to treatment', 1, 2, '2026-02-17 00:09:44', '2026-02-17 00:09:44'),
(5, 'STU-2024-002', '2025-02-12 10:15:00', 'Regular checkup with headache complaint', 'Normal vital signs', 118, 78, 37.20, 76, 'Tension headache, monitor BP', 'Pain reliever prescribed, hydration', 'Advised to reduce stress and sleep well', 1, 2, '2026-02-17 00:09:44', '2026-02-17 00:09:44'),
(6, 'STU-2024-003', '2025-02-14 14:00:00', 'Sports physical exam', 'All normal', 115, 75, 36.80, 72, 'Cleared for sports activities', 'No treatment needed, continue exercise', 'Excellent health condition', 1, 2, '2026-02-17 00:09:44', '2026-02-17 00:09:44');

-- --------------------------------------------------------

--
-- Table structure for table `dispensing`
--

CREATE TABLE `dispensing` (
  `id` int(11) NOT NULL,
  `medicine_id` int(11) NOT NULL,
  `patient_name` varchar(255) NOT NULL,
  `quantity_dispensed` int(11) NOT NULL,
  `unit` varchar(50) DEFAULT NULL,
  `dispensing_date` datetime DEFAULT current_timestamp(),
  `reason_notes` text DEFAULT NULL,
  `dispensed_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dispensing`
--

INSERT INTO `dispensing` (`id`, `medicine_id`, `patient_name`, `quantity_dispensed`, `unit`, `dispensing_date`, `reason_notes`, `dispensed_by`, `created_at`, `updated_at`) VALUES
(1, 18, 'Jose Garcia', 2, 'tablets', '2026-02-09 05:19:45', 'Blood pressure management', 2, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(2, 18, 'Juan Dela Cruz', 8, 'tablets', '2026-02-16 05:19:45', 'Pain relief', 1, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(3, 18, 'Juan Dela Cruz', 5, 'tablets', '2026-02-09 05:19:45', 'Stomach pain', 1, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(4, 27, 'Sofia Gonzales', 5, 'Tablets', '2026-01-31 05:19:45', 'Diabetes management', 3, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(5, 27, 'Anna Lee', 3, 'Tablets', '2026-01-21 05:19:45', 'Allergies', 2, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(6, 27, 'Carlos Reyes', 7, 'Tablets', '2026-02-10 05:19:45', 'Diabetes management', 1, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(7, 23, 'Sofia Gonzales', 1, 'tablets', '2026-01-20 05:19:45', 'Blood pressure management', 2, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(8, 23, 'Anna Lee', 8, 'tablets', '2026-02-15 05:19:45', 'Pain relief', 1, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(9, 23, 'Anna Lee', 8, 'tablets', '2026-01-27 05:19:45', 'Allergies', 1, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(10, 22, 'Jose Garcia', 1, 'capsules', '2026-01-23 05:19:45', 'Cold symptoms', 2, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(11, 22, 'Sofia Gonzales', 5, 'capsules', '2026-02-03 05:19:45', 'Headache', 1, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(12, 22, 'Sofia Gonzales', 1, 'capsules', '2026-01-29 05:19:45', 'Cold symptoms', 3, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(13, 12, 'Carlos Reyes', 9, 'tablets', '2026-01-29 05:19:45', 'Fever and cough', 3, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(14, 12, 'Juan Dela Cruz', 10, 'tablets', '2026-02-01 05:19:45', 'Stomach pain', 2, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(15, 12, 'Maria Santos', 2, 'tablets', '2026-02-03 05:19:45', 'Blood pressure management', 2, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(16, 21, 'Anna Lee', 8, 'tablets', '2026-02-15 05:19:45', 'Headache', 1, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(17, 21, 'Rosa Mendoza', 7, 'tablets', '2026-02-04 05:19:45', 'Headache', 3, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(18, 21, 'Juan Dela Cruz', 10, 'tablets', '2026-01-19 05:19:45', 'Allergies', 3, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(19, 9, 'Jose Garcia', 6, 'tablets', '2026-02-16 05:19:45', 'Fever and cough', 3, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(20, 9, 'Miguel Torres', 9, 'tablets', '2026-01-26 05:19:45', 'Blood pressure management', 2, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(21, 9, 'Carlos Reyes', 6, 'tablets', '2026-01-22 05:19:45', 'Stomach pain', 3, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(22, 25, 'Rosa Mendoza', 5, 'Capsules', '2026-02-11 05:19:45', 'Fever and cough', 1, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(23, 25, 'Maria Santos', 4, 'Capsules', '2026-01-25 05:19:45', 'Pain relief', 3, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(24, 25, 'Anna Lee', 9, 'Capsules', '2026-02-11 05:19:45', 'Fever and cough', 3, '2026-02-17 12:19:45', '2026-02-17 12:19:45'),
(25, 6, 'Unknown', 100, 'tablets', '2026-02-18 16:24:05', 'Prescribed during consultation - EVERY SECOND', 1, '2026-02-18 16:24:05', '2026-02-18 16:24:05'),
(26, 6, 'Unknown', 20, 'tablets', '2026-02-18 17:17:19', 'Prescribed during consultation - EVERY MINUTES', 1, '2026-02-18 17:17:19', '2026-02-18 17:17:19'),
(27, 12, 'Unknown', 100, 'tablets', '2026-02-18 17:27:43', 'Prescribed during consultation - TAKE AFTER MEALS', 1, '2026-02-18 17:27:43', '2026-02-18 17:27:43'),
(28, 12, 'Unknown', 100, 'tablets', '2026-02-18 17:34:26', 'Prescribed during consultation - 50', 1, '2026-02-18 17:34:26', '2026-02-18 17:34:26'),
(29, 16, 'Unknown', 20, 'tablets', '2026-02-18 17:52:05', 'Prescribed during consultation - sdafwefcwdf', 1, '2026-02-18 17:52:05', '2026-02-18 17:52:05'),
(30, 20, 'Unknown', 20, 'tablets', '2026-02-18 18:25:45', 'Prescribed during consultation - No remarks', 1, '2026-02-18 18:25:45', '2026-02-18 18:25:45'),
(31, 11, 'Unknown', 20, 'tablets', '2026-02-18 18:28:57', 'Prescribed during consultation - DSADWQQ', 1, '2026-02-18 18:28:57', '2026-02-18 18:28:57');

-- --------------------------------------------------------

--
-- Table structure for table `document_uploads`
--

CREATE TABLE `document_uploads` (
  `id` int(11) NOT NULL,
  `record_type` varchar(50) DEFAULT NULL,
  `record_id` int(11) DEFAULT NULL,
  `student_id` varchar(50) DEFAULT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_type` varchar(50) DEFAULT NULL,
  `file_size` int(11) DEFAULT NULL,
  `uploaded_by` int(11) DEFAULT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `incident_reports`
--

CREATE TABLE `incident_reports` (
  `id` int(11) NOT NULL,
  `date_of_incident` date NOT NULL,
  `time_of_incident` time NOT NULL,
  `location` varchar(255) NOT NULL,
  `reported_by_witness` varchar(100) DEFAULT NULL,
  `student_name` varchar(100) NOT NULL,
  `student_id` varchar(50) DEFAULT NULL,
  `nature_of_injury` varchar(100) NOT NULL,
  `narrative` text NOT NULL,
  `first_aid_applied` tinyint(1) DEFAULT 0,
  `sent_to_hospital` tinyint(1) DEFAULT 0,
  `parents_notified` tinyint(1) DEFAULT 0,
  `outcome` text DEFAULT NULL,
  `filed_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `incident_reports`
--

INSERT INTO `incident_reports` (`id`, `date_of_incident`, `time_of_incident`, `location`, `reported_by_witness`, `student_name`, `student_id`, `nature_of_injury`, `narrative`, `first_aid_applied`, `sent_to_hospital`, `parents_notified`, `outcome`, `filed_by`, `created_at`, `updated_at`) VALUES
(6, '2026-02-01', '06:49:00', 'class', 'Sir Jorge', 'Tanga', 'STU-2024-011', 'Poisoning', 'patay gutom', 1, 0, 0, 'lamot', 1, '2026-02-17 05:50:17', '2026-02-17 05:50:17'),
(7, '2026-02-01', '13:53:00', 'class', 'SIR JORGE', 'TEST', 'STU-2024-012', 'Allergic Reaction', 'NOTHING', 1, 1, 1, 'NOTING', 1, '2026-02-17 12:54:42', '2026-02-17 12:54:42'),
(8, '2026-02-04', '18:00:00', 'AIRPORT', 'Sir Jorge', 'TEST4', 'STU-2024-013', 'Burn', 'TANGA', 1, 0, 1, 'TANGA', 1, '2026-02-17 13:01:27', '2026-02-17 13:01:27');

-- --------------------------------------------------------

--
-- Table structure for table `medical_clearance`
--

CREATE TABLE `medical_clearance` (
  `id` int(11) NOT NULL,
  `student_id` varchar(50) NOT NULL,
  `clearance_status` enum('Pending','Approved','Denied') DEFAULT 'Pending',
  `reason_for_clearance` varchar(255) DEFAULT NULL,
  `control_number` varchar(100) DEFAULT NULL,
  `requested_by` int(11) DEFAULT NULL,
  `approved_by` int(11) DEFAULT NULL,
  `issued_date` date DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `medical_clearance`
--

INSERT INTO `medical_clearance` (`id`, `student_id`, `clearance_status`, `reason_for_clearance`, `control_number`, `requested_by`, `approved_by`, `issued_date`, `expiry_date`, `remarks`, `created_at`, `updated_at`) VALUES
(1, 'STU-2024-001', 'Approved', 'Sports Participation', 'CLR-20250217-65d8a2c4a1', 1, 2, '2025-02-10', '2026-02-10', 'Student cleared for all sports activities', '2026-02-17 00:09:44', '2026-02-17 00:09:44'),
(2, 'STU-2024-002', 'Pending', 'School Enrollment', 'CLR-20250217-65d8a2c4a2', 1, NULL, NULL, NULL, '', '2026-02-17 00:09:44', '2026-02-17 00:09:44'),
(3, 'STU-2024-003', 'Approved', 'Field Trip', 'CLR-20250217-65d8a2c4a3', 1, 2, '2025-02-14', '2025-03-14', 'Approved for 2-week field trip', '2026-02-17 00:09:44', '2026-02-17 00:09:44');

-- --------------------------------------------------------

--
-- Table structure for table `medical_clearances`
--

CREATE TABLE `medical_clearances` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `clearance_purpose` varchar(100) NOT NULL,
  `physical_exam` varchar(20) DEFAULT NULL COMMENT 'passed/failed/na',
  `dental_checkup` varchar(20) DEFAULT NULL COMMENT 'passed/failed/na',
  `chest_xray` varchar(20) DEFAULT NULL COMMENT 'passed/failed/na',
  `drug_test` varchar(20) DEFAULT NULL COMMENT 'passed/failed/na',
  `overall_findings` text DEFAULT NULL,
  `valid_until` date DEFAULT NULL,
  `issued_by` int(11) DEFAULT NULL,
  `issued_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `medical_clearances`
--

INSERT INTO `medical_clearances` (`id`, `student_id`, `clearance_purpose`, `physical_exam`, `dental_checkup`, `chest_xray`, `drug_test`, `overall_findings`, `valid_until`, `issued_by`, `issued_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'Annual Enrollment', 'passed', 'passed', 'passed', 'na', 'Fit for enrollment. No restrictions.', '2027-02-17', 1, '2026-02-17 05:11:11', '2026-02-17 05:11:11', '2026-02-17 05:11:11'),
(2, 2, 'Sports', 'passed', 'passed', 'passed', 'passed', 'Approved for athletic activities.', '2027-02-17', 1, '2026-02-17 05:11:11', '2026-02-17 05:11:11', '2026-02-17 05:11:11'),
(3, 3, 'Field Trip', 'passed', 'na', 'na', 'na', 'Cleared for field trip participation.', '2027-02-17', 2, '2026-02-17 05:11:11', '2026-02-17 05:11:11', '2026-02-17 05:11:11'),
(4, 4, 'OJT', 'passed', 'passed', 'passed', 'passed', 'Ready for on-the-job training.', '2027-02-17', 2, '2026-02-17 05:11:11', '2026-02-17 05:11:11', '2026-02-17 05:11:11'),
(5, 5, 'Annual Enrollment', 'passed', 'failed', 'passed', 'na', 'Needs dental work completion before clearance.', '2026-08-17', 1, '2026-02-17 05:11:11', '2026-02-17 05:11:11', '2026-02-17 05:11:11');

-- --------------------------------------------------------

--
-- Table structure for table `medical_records`
--

CREATE TABLE `medical_records` (
  `id` int(11) NOT NULL,
  `student_id` varchar(50) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `course_grade` varchar(100) DEFAULT NULL,
  `section` varchar(50) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `sex` enum('Male','Female','Other') DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `blood_type` varchar(5) DEFAULT NULL,
  `allergies` text DEFAULT NULL,
  `drug_allergies` text DEFAULT NULL,
  `food_allergies` text DEFAULT NULL,
  `maintenance_meds` text DEFAULT NULL,
  `medical_history` text DEFAULT NULL,
  `surgical_history` text DEFAULT NULL,
  `medical_conditions` text DEFAULT NULL,
  `vaccination_record` text DEFAULT NULL,
  `health_remarks` text DEFAULT NULL,
  `emergency_contact` varchar(100) DEFAULT NULL,
  `emergency_phone` varchar(15) DEFAULT NULL,
  `status` enum('Active','Archived') DEFAULT 'Active',
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `medical_records`
--

INSERT INTO `medical_records` (`id`, `student_id`, `full_name`, `course_grade`, `section`, `age`, `sex`, `date_of_birth`, `blood_type`, `allergies`, `drug_allergies`, `food_allergies`, `maintenance_meds`, `medical_history`, `surgical_history`, `medical_conditions`, `vaccination_record`, `health_remarks`, `emergency_contact`, `emergency_phone`, `status`, `created_by`, `created_at`, `updated_at`) VALUES
(7, 'STU-2024-001', 'Juan Dela Cruz', 'Grade 10', 'Science A', NULL, NULL, '2008-05-15', 'O+', 'Penicillin', NULL, NULL, NULL, 'Asthma - Mild', NULL, NULL, 'Fully vaccinated', NULL, 'Maria Dela Cruz', '09123456789', 'Active', 1, '2026-02-17 00:09:44', '2026-02-17 13:04:24'),
(8, 'STU-2024-002', 'Maria Santos', 'Grade 11', 'Science B', NULL, NULL, '2007-08-22', 'A+', 'Shellfish, Dairy', NULL, NULL, NULL, 'Hypertension - Family History', NULL, NULL, 'Fully vaccinated', NULL, 'Jose Santos', '09198765432', 'Active', 1, '2026-02-17 00:09:44', '2026-02-17 00:09:44'),
(9, 'STU-2024-003', 'Carlos Reyes', 'Grade 10', 'Humanities A', NULL, NULL, '2008-12-10', 'B-', 'None', NULL, NULL, NULL, 'No major illnesses', NULL, NULL, 'Fully vaccinated', NULL, 'Rosa Reyes', '09156667788', 'Active', 1, '2026-02-17 00:09:44', '2026-02-17 00:09:44'),
(10, 'STU-2024-020', 'RECTO RAMOIN', 'IT 3RD YEAR', 'BA20', NULL, NULL, '2003-05-15', 'A+', 'NONE', NULL, NULL, NULL, 'NONE', NULL, NULL, 'NONE', NULL, 'WATZILEI', '09123456789', 'Active', 1, '2026-02-17 15:29:17', '2026-02-17 15:29:17'),
(11, 'STU-2024-021', 'REINA HENS', 'IT 3RD YEAR', 'BA25', NULL, NULL, '2003-05-23', 'O-', 'NONE', NULL, NULL, NULL, 'NONE', NULL, NULL, 'NONE', NULL, 'WATZILEI', '09123456789', 'Active', 1, '2026-02-18 08:10:41', '2026-02-18 08:10:41'),
(12, 'STU-2024-023', 'MARISSA', 'IT 3RD YEAR', 'BA28', NULL, NULL, '2002-05-05', 'O+', 'CAT', NULL, NULL, NULL, 'MENTAL STRESS', NULL, NULL, 'YES', NULL, 'WATZILEI', '09123456789', 'Active', 1, '2026-02-18 08:20:13', '2026-02-18 08:20:13'),
(13, 'STU-2024-024', 'PANESA DELA CRUZ', 'IT 4TH YEAR', 'SECTION Q', NULL, NULL, '2010-01-18', 'O+', 'SAD', '[ None ]', '[ None ]', '[ None ]', '[ None ]\\n\\nConditions: Asthma, Chickenpox', '[ None ]', '', 'Hep B', '[ None ]', 'GARY', '09876543212', 'Active', 1, '2026-02-18 09:15:22', '2026-02-26 09:43:51'),
(14, 'STU-2024-025', 'KIEL JHON', 'IT 4TH YEAR', 'CA 211', NULL, NULL, NULL, 'O+', '', NULL, NULL, NULL, '', NULL, NULL, '', NULL, 'SEIN EGNACIO', '09123456785', 'Active', 1, '2026-02-21 10:09:37', '2026-02-21 10:09:37'),
(15, 'STU-2024-026', 'KUPAL', 'IT 4TH YEAR', 'DA 211', NULL, NULL, NULL, 'B+', 'Drug: IUJUY | Food/Environmental: GFB | Maintenance: FGHFG', NULL, NULL, NULL, 'GHG\\n\\nConditions: Heart Condition', NULL, NULL, 'COVID-19 (Fully Vaxxed)', NULL, 'SEIN EGNACIO', '09123456785', 'Active', 1, '2026-02-21 10:11:08', '2026-02-21 10:11:08'),
(16, 'STU-2024-027', 'MARIEL', 'IT 4TH YEAR', 'VA 211', NULL, NULL, NULL, 'O+', 'Drug: NONE | Food/Environmental: NONE | Maintenance: NONE', NULL, NULL, NULL, 'NONE\\n\\nConditions: Heart Condition', NULL, NULL, 'COVID-19 (Fully Vaxxed)', NULL, 'SEIN EGNACIO', '09123456785', 'Active', 1, '2026-02-21 10:19:55', '2026-02-21 10:19:55');

-- --------------------------------------------------------

--
-- Table structure for table `medicines`
--

CREATE TABLE `medicines` (
  `id` int(11) NOT NULL,
  `medicine_name` varchar(100) NOT NULL,
  `generic_name` varchar(100) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `unit` varchar(50) DEFAULT NULL,
  `expiration_date` date DEFAULT NULL,
  `low_stock_threshold` int(11) DEFAULT 10,
  `supplier` varchar(100) DEFAULT NULL,
  `cost_per_unit` decimal(10,2) DEFAULT NULL,
  `status` enum('Active','Inactive','Expired') DEFAULT 'Active',
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `medicines`
--

INSERT INTO `medicines` (`id`, `medicine_name`, `generic_name`, `quantity`, `unit`, `expiration_date`, `low_stock_threshold`, `supplier`, `cost_per_unit`, `status`, `created_by`, `created_at`, `updated_at`) VALUES
(6, 'Paracetamol', 'Acetaminophen 500mg', 30, 'tablets', '2026-12-31', 20, 'PharmaCorp', 2.50, 'Active', 4, '2026-02-17 00:09:44', '2026-02-18 09:17:19'),
(7, 'Amoxicillin', 'Amoxicillin 250mg', 85, 'capsules', '2026-10-15', 30, 'MediSupply', 5.00, 'Active', 4, '2026-02-17 00:09:44', '2026-02-17 04:09:52'),
(8, 'Salbutamol Inhaler', 'Albuterol', 5, 'units', '2025-08-30', 5, 'Respiratory Care Inc', 45.00, 'Active', 4, '2026-02-17 00:09:44', '2026-02-18 10:39:27'),
(9, 'Antihistamine', 'Cetirizine 10mg', 200, 'tablets', '2027-06-30', 50, 'AllergyFree', 1.50, 'Active', 4, '2026-02-17 00:09:44', '2026-02-17 00:09:44'),
(10, 'Ibuprofen', 'Ibuprofen 400mg', 100, 'tablets', '2026-09-30', 25, 'PainRelief Ltd', 3.00, 'Active', 4, '2026-02-17 00:09:44', '2026-02-18 12:16:28'),
(11, 'Ibuprofen', 'Ibuprofen 400mg', 130, 'tablets', '2026-12-31', 20, 'Pharma Solutions Inc.', 2.50, 'Active', 1, '2026-02-17 03:07:49', '2026-02-18 10:28:57'),
(12, 'Paracetamol', 'Acetaminophen 500mg', 100, 'tablets', '2027-06-30', 25, 'Generic Pharma Co.', 1.80, 'Active', 1, '2026-02-17 03:07:49', '2026-02-18 12:19:47'),
(13, 'Aspirin', 'Acetylsalicylic Acid 500mg', 120, 'tablets', '2026-09-15', 15, 'Pharma Solutions Inc.', 3.00, 'Active', 1, '2026-02-17 03:07:49', '2026-02-17 03:07:49'),
(14, 'Amoxicillin', 'Amoxicillin Trihydrate 500mg', 80, 'capsules', '2026-08-20', 30, 'Antibiotic Pharma Ltd.', 5.50, 'Active', 1, '2026-02-17 03:07:49', '2026-02-17 03:07:49'),
(15, 'Loratadine', 'Loratadine 10mg', 12, 'tablets', '2026-10-05', 25, 'Allergy Care Pharma', 2.20, 'Active', 1, '2026-02-17 03:07:49', '2026-02-17 03:07:49'),
(16, 'Metformin', 'Metformin HCl 500mg', 180, 'tablets', '2027-03-12', 50, 'Diabetes Care Inc.', 1.50, 'Active', 1, '2026-02-17 03:07:49', '2026-02-18 09:52:05'),
(17, 'Omeprazole', 'Omeprazole 20mg', 90, 'capsules', '2026-11-20', 20, 'GI Health Pharma', 4.75, 'Active', 1, '2026-02-17 03:07:49', '2026-02-17 03:07:49'),
(18, 'Cetirizine', 'Cetirizine HCl 10mg', 150, 'tablets', '2027-01-15', 20, 'Allergy Care Pharma', 1.90, 'Active', 1, '2026-02-17 03:07:49', '2026-02-17 03:07:49'),
(19, 'Atorvastatin', 'Atorvastatin Calcium 10mg', 100, 'tablets', '2026-07-22', 30, 'Cardio Pharma Ltd.', 6.00, 'Active', 1, '2026-02-17 03:07:49', '2026-02-17 03:07:49'),
(20, 'Azithromycin', 'Azithromycin 500mg', 25, 'tablets', '2026-05-30', 20, 'Antibiotic Pharma Ltd.', 8.50, 'Active', 1, '2026-02-17 03:07:49', '2026-02-18 10:25:45'),
(21, 'Naproxen', 'Naproxen Sodium 550mg', 75, 'tablets', '2026-09-10', 15, 'Pain Relief Pharma', 3.50, 'Active', 1, '2026-02-17 03:07:49', '2026-02-17 03:07:49'),
(22, 'Diphenhydramine', 'Diphenhydramine HCl 25mg', 5, 'capsules', '2026-04-15', 30, 'Sleep & Allergy Pharma', 2.00, 'Active', 1, '2026-02-17 03:07:49', '2026-02-17 03:07:49'),
(23, 'Lisinopril', 'Lisinopril 10mg', 110, 'tablets', '2027-02-28', 25, 'Blood Pressure Care', 2.75, 'Active', 1, '2026-02-17 03:07:49', '2026-02-17 03:07:49'),
(24, 'Test Medicine', 'test 100mg', 50, 'Capsules', NULL, 10, 'nome', 5.00, 'Active', 1, '2026-02-17 03:52:13', '2026-02-17 03:52:13'),
(25, 'Test Medicine', 'test 100mg', 50, 'Capsules', '2026-02-28', 10, 'nome', 5.00, 'Active', 1, '2026-02-17 03:55:36', '2026-02-17 03:55:36'),
(26, 'YAKAPSULE', 'YAKAP 50mg', 10, 'Tablets', '2026-02-09', 10, 'kin', 5.66, 'Active', 1, '2026-02-17 03:58:36', '2026-02-17 03:58:36'),
(27, 'koksilon', 'miyocook 100', 50, 'Tablets', '2026-02-09', 10, 'ewan', 20.00, 'Active', 1, '2026-02-17 04:04:34', '2026-02-17 04:04:34'),
(28, 'hj', 'sds 100', 50, 'Capsules', '2026-02-09', 10, 'ewan', 20.00, 'Active', 1, '2026-02-17 04:07:20', '2026-02-17 04:07:20');

-- --------------------------------------------------------

--
-- Table structure for table `medicine_dispensing_log`
--

CREATE TABLE `medicine_dispensing_log` (
  `id` int(11) NOT NULL,
  `medicine_id` int(11) NOT NULL,
  `student_id` varchar(50) NOT NULL,
  `consultation_id` int(11) DEFAULT NULL,
  `quantity_dispensed` int(11) NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `dispensed_by` int(11) DEFAULT NULL,
  `dispensed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `medicine_dispensing_log`
--

INSERT INTO `medicine_dispensing_log` (`id`, `medicine_id`, `student_id`, `consultation_id`, `quantity_dispensed`, `reason`, `dispensed_by`, `dispensed_at`) VALUES
(4, 8, 'STU-2024-001', 4, 1, 'For asthma attack during consultation', 1, '2026-02-17 00:10:19'),
(5, 9, 'STU-2024-002', 5, 2, 'For allergic reaction symptom relief', 1, '2026-02-17 00:10:19'),
(6, 6, 'STU-2024-003', 6, 2, 'Preventive fever management', 1, '2026-02-17 00:10:19');

-- --------------------------------------------------------

--
-- Table structure for table `restock`
--

CREATE TABLE `restock` (
  `id` int(11) NOT NULL,
  `medicine_id` int(11) NOT NULL,
  `quantity_requested` int(11) NOT NULL,
  `quantity_received` int(11) DEFAULT 0,
  `supplier` varchar(255) DEFAULT NULL,
  `request_date` datetime DEFAULT current_timestamp(),
  `delivery_date` datetime DEFAULT NULL,
  `total_cost` decimal(10,2) DEFAULT NULL,
  `status` enum('Pending','Ordered','Delivered','Cancelled') DEFAULT 'Pending',
  `notes` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `restock`
--

INSERT INTO `restock` (`id`, `medicine_id`, `quantity_requested`, `quantity_received`, `supplier`, `request_date`, `delivery_date`, `total_cost`, `status`, `notes`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 22, 52, 0, 'Sleep & Allergy Pharma', '2026-02-17 12:13:43', '2026-02-24 00:00:00', 104.00, 'Ordered', 'Standard restock order for Diphenhydramine', 1, '2026-02-17 12:13:43', '2026-02-17 12:13:43'),
(2, 26, 68, 0, 'kin', '2026-02-17 12:13:43', '2026-02-24 00:00:00', 384.88, 'Ordered', 'Standard restock order for YAKAPSULE', 1, '2026-02-17 12:13:43', '2026-02-17 12:13:43'),
(3, 15, 74, 0, 'Allergy Care Pharma', '2026-02-17 12:13:43', '2026-02-24 00:00:00', 162.80, 'Ordered', 'Standard restock order for Loratadine', 1, '2026-02-17 12:13:43', '2026-02-17 12:13:43');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `student_id` varchar(50) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `course` varchar(100) DEFAULT NULL,
  `enrollment_year` int(11) DEFAULT NULL,
  `status` enum('Enrolled','Dropped','Graduated','Inactive') DEFAULT 'Enrolled',
  `date_of_birth` date DEFAULT NULL,
  `blood_type` varchar(5) DEFAULT NULL,
  `allergies` text DEFAULT NULL,
  `emergency_contact` varchar(100) DEFAULT NULL,
  `emergency_phone` varchar(15) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `student_id`, `full_name`, `course`, `enrollment_year`, `status`, `date_of_birth`, `blood_type`, `allergies`, `emergency_contact`, `emergency_phone`, `created_at`, `updated_at`) VALUES
(1, 'STU-2024-001', 'Juan Dela Cruz', 'BS Computer Science', 2024, 'Enrolled', '2008-05-15', 'O+', 'Penicillin', 'Maria Dela Cruz', '09123456789', '2026-02-17 04:53:01', '2026-02-17 04:53:01'),
(2, 'STU-2024-002', 'Maria Santos', 'Bachelor of Science in Nursing', 2024, 'Enrolled', '2007-08-22', 'A+', 'Shellfish, Dairy', 'Jose Santos', '09198765432', '2026-02-17 04:53:01', '2026-02-17 04:53:01'),
(3, 'STU-2024-003', 'Carlos Reyes', 'BS Business Administration', 2024, 'Enrolled', '2008-12-10', 'B-', 'None', 'Rosa Reyes', '09156667788', '2026-02-17 04:53:01', '2026-02-17 04:53:01'),
(4, 'STU-2024-004', 'Angela Flores', 'BS Engineering', 2024, 'Enrolled', '2007-03-18', 'AB+', 'Latex', 'Roberto Flores', '09167778889', '2026-02-17 04:53:01', '2026-02-17 04:53:01'),
(5, 'STU-2024-005', 'Luis Martinez', 'BS Medicine', 2024, 'Enrolled', '2006-11-22', 'O-', 'None', 'Elena Martinez', '09145556666', '2026-02-17 04:53:01', '2026-02-17 04:53:01'),
(6, 'STU-2024-006', 'Sofia Garcia', 'BS Psychology', 2024, 'Enrolled', '2008-06-30', 'A-', 'Aspirin', 'Diego Garcia', '09134445555', '2026-02-17 04:53:01', '2026-02-17 04:53:01'),
(7, 'STU-2024-007', 'Marco Torres', 'BS Law', 2024, 'Enrolled', '2007-09-14', 'B+', 'None', 'Isabella Torres', '09123334444', '2026-02-17 04:53:01', '2026-02-17 04:53:01'),
(8, 'STU-2024-008', 'Isabella Reyes', 'BA Education', 2024, 'Enrolled', '2008-01-25', 'O+', 'None', 'Manuel Reyes', '09156778899', '2026-02-17 04:53:01', '2026-02-17 04:53:01'),
(9, 'STU-2024-021', 'REINA HENS', 'IT 3RD YEAR', 2026, 'Enrolled', NULL, NULL, NULL, NULL, NULL, '2026-02-18 08:10:41', '2026-02-18 08:10:41'),
(10, 'STU-2024-023', 'MARISSA', 'IT 3RD YEAR', 2026, 'Enrolled', NULL, NULL, NULL, NULL, NULL, '2026-02-18 08:20:13', '2026-02-18 08:20:13'),
(11, 'STU-2024-024', 'PANESA DELA CRUZ', 'IT 4TH YEAR', 2026, 'Enrolled', NULL, NULL, NULL, NULL, NULL, '2026-02-18 09:15:21', '2026-02-18 09:15:21'),
(12, 'STU-2024-025', 'KIEL JHON', 'IT 4TH YEAR', 2026, 'Enrolled', NULL, NULL, NULL, NULL, NULL, '2026-02-21 10:05:44', '2026-02-21 10:05:44'),
(13, 'STU-2024-026', 'KUPAL', 'IT 4TH YEAR', 2026, 'Enrolled', NULL, NULL, NULL, NULL, NULL, '2026-02-21 10:11:08', '2026-02-21 10:11:08'),
(14, 'STU-2024-027', 'MARIEL', 'IT 4TH YEAR', 2026, 'Enrolled', NULL, NULL, NULL, NULL, NULL, '2026-02-21 10:19:55', '2026-02-21 10:19:55'),
(15, 'STU-2024-028', 'wwerfwef', 'sdew', 2026, 'Enrolled', NULL, NULL, NULL, NULL, NULL, '2026-02-21 10:25:39', '2026-02-21 10:25:39'),
(16, 'STU-2024-029', 'aDSad', 'aDDA', 2026, 'Enrolled', NULL, NULL, NULL, NULL, NULL, '2026-02-21 10:41:56', '2026-02-21 10:41:56'),
(17, 'STU-2024-030', 'sfsdcsd', 'dwefdew', 2026, 'Enrolled', NULL, NULL, NULL, NULL, NULL, '2026-02-21 11:16:12', '2026-02-21 11:16:12'),
(18, 'STU-2024-031', 'fdsd', 'fdsfsd', 2026, 'Enrolled', NULL, NULL, NULL, NULL, NULL, '2026-02-21 11:27:49', '2026-02-21 11:27:49'),
(19, 'STU-2024-032', 'erwewet', 'trtert', 2026, 'Enrolled', NULL, NULL, NULL, NULL, NULL, '2026-02-21 11:29:27', '2026-02-21 11:29:27'),
(20, 'STU-2024-033', 'sadsaxsad', 'Dsada', 2026, 'Enrolled', NULL, NULL, NULL, NULL, NULL, '2026-02-21 11:40:55', '2026-02-21 11:40:55'),
(21, 'STU-2024-034', 'RTERG', 'RGTERG', 2026, 'Enrolled', NULL, NULL, NULL, NULL, NULL, '2026-02-21 11:46:41', '2026-02-21 11:46:41'),
(22, 'STU-2024-035', 'dasfs', 'sfdsfd', 2026, 'Enrolled', NULL, NULL, NULL, NULL, NULL, '2026-02-21 12:07:05', '2026-02-21 12:07:05');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `role` enum('Nurse','Doctor','Administrator','Supply_Officer') NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `full_name`, `role`, `email`, `phone`, `status`, `created_at`, `updated_at`) VALUES
(1, 'nurse1', '$2y$10$T0JVSp8LYyuhPRpYYPsp7.RTuPur9.9wD/A.2Teiu8owISVc7laKO', 'Angelica Delacruz', 'Nurse', 'angelicadelacruz@educ.com', '09123456789', 'Active', '2026-02-16 23:51:20', '2026-02-22 06:38:41'),
(2, 'doctor1', '$2y$10$T0JVSp8LYyuhPRpYYPsp7.RTuPur9.9wD/A.2Teiu8owISVc7laKO', 'Dr. Juan Dela Cruz', 'Doctor', 'doctor1@clinic.local', '09198765432', 'Active', '2026-02-16 23:51:20', '2026-02-16 23:57:23'),
(3, 'admin1', '$2y$10$T0JVSp8LYyuhPRpYYPsp7.RTuPur9.9wD/A.2Teiu8owISVc7laKO', 'Admin User', 'Administrator', 'admin1@clinic.local', '09112233445', 'Active', '2026-02-16 23:51:20', '2026-02-16 23:57:23'),
(4, 'supply1', '$2y$10$T0JVSp8LYyuhPRpYYPsp7.RTuPur9.9wD/A.2Teiu8owISVc7laKO', 'Carlos Reyes', 'Supply_Officer', 'supply1@clinic.local', '09156667788', 'Active', '2026-02-16 23:51:20', '2026-02-16 23:57:23');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `action` (`action`),
  ADD KEY `created_at` (`created_at`);

--
-- Indexes for table `consultations`
--
ALTER TABLE `consultations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviewed_by` (`reviewed_by`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `visit_date` (`visit_date`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `dispensing`
--
ALTER TABLE `dispensing`
  ADD PRIMARY KEY (`id`),
  ADD KEY `medicine_id` (`medicine_id`),
  ADD KEY `dispensed_by` (`dispensed_by`);

--
-- Indexes for table `document_uploads`
--
ALTER TABLE `document_uploads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `uploaded_by` (`uploaded_by`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `record_type` (`record_type`),
  ADD KEY `uploaded_at` (`uploaded_at`);

--
-- Indexes for table `incident_reports`
--
ALTER TABLE `incident_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `filed_by` (`filed_by`),
  ADD KEY `date_of_incident` (`date_of_incident`),
  ADD KEY `student_name` (`student_name`);

--
-- Indexes for table `medical_clearance`
--
ALTER TABLE `medical_clearance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `control_number` (`control_number`),
  ADD KEY `requested_by` (`requested_by`),
  ADD KEY `approved_by` (`approved_by`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `clearance_status` (`clearance_status`),
  ADD KEY `control_number_2` (`control_number`),
  ADD KEY `issued_date` (`issued_date`);

--
-- Indexes for table `medical_clearances`
--
ALTER TABLE `medical_clearances`
  ADD PRIMARY KEY (`id`),
  ADD KEY `issued_by` (`issued_by`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `issued_at` (`issued_at`);

--
-- Indexes for table `medical_records`
--
ALTER TABLE `medical_records`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_id` (`student_id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `student_id_2` (`student_id`),
  ADD KEY `full_name` (`full_name`),
  ADD KEY `status` (`status`);
ALTER TABLE `medical_records` ADD FULLTEXT KEY `full_name_2` (`full_name`,`student_id`);

--
-- Indexes for table `medicines`
--
ALTER TABLE `medicines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `medicine_name` (`medicine_name`),
  ADD KEY `expiration_date` (`expiration_date`),
  ADD KEY `status` (`status`);
ALTER TABLE `medicines` ADD FULLTEXT KEY `medicine_name_2` (`medicine_name`,`generic_name`);

--
-- Indexes for table `medicine_dispensing_log`
--
ALTER TABLE `medicine_dispensing_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `consultation_id` (`consultation_id`),
  ADD KEY `dispensed_by` (`dispensed_by`),
  ADD KEY `medicine_id` (`medicine_id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `dispensed_at` (`dispensed_at`);

--
-- Indexes for table `restock`
--
ALTER TABLE `restock`
  ADD PRIMARY KEY (`id`),
  ADD KEY `medicine_id` (`medicine_id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_id` (`student_id`),
  ADD KEY `student_id_2` (`student_id`),
  ADD KEY `full_name` (`full_name`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `role` (`role`),
  ADD KEY `status` (`status`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=160;

--
-- AUTO_INCREMENT for table `consultations`
--
ALTER TABLE `consultations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `dispensing`
--
ALTER TABLE `dispensing`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `document_uploads`
--
ALTER TABLE `document_uploads`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `incident_reports`
--
ALTER TABLE `incident_reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `medical_clearance`
--
ALTER TABLE `medical_clearance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `medical_clearances`
--
ALTER TABLE `medical_clearances`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `medical_records`
--
ALTER TABLE `medical_records`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `medicines`
--
ALTER TABLE `medicines`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `medicine_dispensing_log`
--
ALTER TABLE `medicine_dispensing_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `restock`
--
ALTER TABLE `restock`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `consultations`
--
ALTER TABLE `consultations`
  ADD CONSTRAINT `consultations_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `medical_records` (`student_id`),
  ADD CONSTRAINT `consultations_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `consultations_ibfk_3` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `dispensing`
--
ALTER TABLE `dispensing`
  ADD CONSTRAINT `dispensing_ibfk_1` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `dispensing_ibfk_2` FOREIGN KEY (`dispensed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `document_uploads`
--
ALTER TABLE `document_uploads`
  ADD CONSTRAINT `document_uploads_ibfk_1` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `incident_reports`
--
ALTER TABLE `incident_reports`
  ADD CONSTRAINT `incident_reports_ibfk_1` FOREIGN KEY (`filed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `medical_clearance`
--
ALTER TABLE `medical_clearance`
  ADD CONSTRAINT `medical_clearance_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `medical_records` (`student_id`),
  ADD CONSTRAINT `medical_clearance_ibfk_2` FOREIGN KEY (`requested_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `medical_clearance_ibfk_3` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `medical_clearances`
--
ALTER TABLE `medical_clearances`
  ADD CONSTRAINT `medical_clearances_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `medical_clearances_ibfk_2` FOREIGN KEY (`issued_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `medical_records`
--
ALTER TABLE `medical_records`
  ADD CONSTRAINT `medical_records_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `medicines`
--
ALTER TABLE `medicines`
  ADD CONSTRAINT `medicines_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `medicine_dispensing_log`
--
ALTER TABLE `medicine_dispensing_log`
  ADD CONSTRAINT `medicine_dispensing_log_ibfk_1` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`id`),
  ADD CONSTRAINT `medicine_dispensing_log_ibfk_2` FOREIGN KEY (`student_id`) REFERENCES `medical_records` (`student_id`),
  ADD CONSTRAINT `medicine_dispensing_log_ibfk_3` FOREIGN KEY (`consultation_id`) REFERENCES `consultations` (`id`),
  ADD CONSTRAINT `medicine_dispensing_log_ibfk_4` FOREIGN KEY (`dispensed_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `restock`
--
ALTER TABLE `restock`
  ADD CONSTRAINT `restock_ibfk_1` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `restock_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
