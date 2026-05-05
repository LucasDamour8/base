-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 05, 2026 at 03:20 PM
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
-- Database: `blood_donation`
--

-- --------------------------------------------------------

--
-- Table structure for table `achievements`
--

CREATE TABLE `achievements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `required_donations` int(11) NOT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `achievement_user`
--

CREATE TABLE `achievement_user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `achievement_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`id`, `title`, `content`, `category`, `created_at`, `updated_at`) VALUES
(1, 'tuzatanga amaraso I nyamagabe', 'tuzaba turikumwe nabandi bose', 'Donation', '2026-04-14 13:27:46', '2026-04-14 13:27:46'),
(2, 'Gushimira abantu bagize uruhare mu itangwa ry\'amaraso', 'Byimazeyo turabashim,ira mwese ko mwafashishe mu igikorwa twakoze mucyumweru gishize cyo gutanga amaraso  cyarokoye ubuzima bwabantu benshi', 'Kumenyesha', '2026-04-14 14:22:27', '2026-04-14 14:22:27');

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `location_id` bigint(20) UNSIGNED NOT NULL,
  `tracking_id` varchar(50) NOT NULL,
  `appointment_date` datetime NOT NULL,
  `appointment_time` time(6) NOT NULL,
  `donation_type` varchar(50) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'scheduled',
  `hours` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `user_id`, `location_id`, `tracking_id`, `appointment_date`, `appointment_time`, `donation_type`, `status`, `hours`, `created_at`, `updated_at`) VALUES
(26, 10, 14, 'TUYC8C9', '2026-04-25 00:00:00', '09:00:00.000000', 'whole_blood', 'scheduled', NULL, '2026-04-22 14:20:40', '2026-04-22 14:20:40'),
(28, 13, 1, 'UWI3723', '2026-04-26 00:00:00', '09:00:00.000000', 'whole_blood', 'scheduled', NULL, '2026-04-26 05:48:52', '2026-04-26 05:48:52'),
(29, 13, 15, 'UWI51E9', '2026-04-26 00:00:00', '09:00:00.000000', 'whole_blood', 'scheduled', NULL, '2026-04-26 05:57:21', '2026-04-26 05:57:21'),
(30, 13, 1, 'UWIAEE9', '2026-04-29 00:00:00', '15:00:00.000000', 'whole_blood', 'scheduled', NULL, '2026-04-26 13:12:47', '2026-04-26 13:12:47');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `center_capacities`
--

CREATE TABLE `center_capacities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `location_id` bigint(20) UNSIGNED NOT NULL,
  `date` date NOT NULL,
  `max_donors` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `center_capacities`
--

INSERT INTO `center_capacities` (`id`, `location_id`, `date`, `max_donors`, `created_at`, `updated_at`) VALUES
(7, 1, '2026-04-24', 100, '2026-04-10 12:27:34', '2026-04-10 12:27:34'),
(8, 1, '2026-04-25', 100, '2026-04-10 12:27:34', '2026-04-10 12:27:34'),
(9, 1, '2026-04-26', 100, '2026-04-10 12:27:34', '2026-04-10 12:27:34'),
(10, 1, '2026-04-27', 100, '2026-04-10 12:27:34', '2026-04-10 12:27:34'),
(11, 1, '2026-04-28', 100, '2026-04-10 12:27:34', '2026-04-10 12:27:34'),
(12, 1, '2026-04-29', 100, '2026-04-10 12:27:34', '2026-04-10 12:27:34'),
(13, 1, '2026-04-30', 100, '2026-04-10 12:27:34', '2026-04-10 12:27:34'),
(41, 13, '2026-04-24', 50, '2026-04-22 14:10:35', '2026-04-22 14:10:35'),
(42, 14, '2026-04-24', 50, '2026-04-22 14:19:47', '2026-04-22 14:19:47'),
(43, 14, '2026-04-25', 50, '2026-04-22 14:19:47', '2026-04-22 14:19:47'),
(44, 15, '2026-04-26', 50, '2026-04-26 05:40:09', '2026-04-26 05:40:09'),
(45, 16, '2026-05-02', 50, '2026-05-01 14:08:13', '2026-05-01 14:08:13'),
(46, 16, '2026-05-03', 50, '2026-05-01 14:08:13', '2026-05-01 14:08:13'),
(47, 16, '2026-05-04', 50, '2026-05-01 14:08:13', '2026-05-01 14:08:13'),
(48, 16, '2026-05-05', 50, '2026-05-01 14:08:13', '2026-05-01 14:08:13'),
(49, 16, '2026-05-06', 50, '2026-05-01 14:08:13', '2026-05-01 14:08:13'),
(50, 16, '2026-05-07', 50, '2026-05-01 14:08:13', '2026-05-01 14:08:13');

-- --------------------------------------------------------

--
-- Table structure for table `donations`
--

CREATE TABLE `donations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `appointment_id` bigint(20) UNSIGNED NOT NULL,
  `location_id` bigint(20) UNSIGNED NOT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `blood_type` varchar(10) NOT NULL,
  `age` int(11) NOT NULL,
  `weight` decimal(5,2) NOT NULL,
  `blood_pressure` varchar(20) NOT NULL,
  `pulse_rate` int(11) NOT NULL,
  `temperature` decimal(4,2) NOT NULL,
  `hemoglobin` decimal(4,2) NOT NULL,
  `hiv_test` varchar(20) DEFAULT 'negative',
  `hep_b` varchar(20) DEFAULT 'negative',
  `hep_c` varchar(20) DEFAULT 'negative',
  `syphilis` varchar(20) DEFAULT 'negative',
  `general_health` text DEFAULT NULL,
  `conclusion` text DEFAULT NULL,
  `status` enum('pending_collection','completed','deferred','cancelled') DEFAULT 'pending_collection',
  `approved_by_firstname` varchar(255) DEFAULT NULL,
  `approved_by_lastname` varchar(255) DEFAULT NULL,
  `donation_date` timestamp(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `feedbacks`
--

CREATE TABLE `feedbacks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `admin_reply` text DEFAULT NULL,
  `status` enum('pending','replied','closed') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `locations`
--

CREATE TABLE `locations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `doctor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `city` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `hours` varchar(255) NOT NULL DEFAULT '08:00 - 17:00',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `active_from` date DEFAULT NULL,
  `active_until` date DEFAULT NULL,
  `max_donors` int(11) DEFAULT 1,
  `availability` varchar(255) NOT NULL DEFAULT 'high',
  `walk_ins` tinyint(1) NOT NULL DEFAULT 1,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `locations`
--

INSERT INTO `locations` (`id`, `doctor_id`, `name`, `address`, `city`, `phone`, `hours`, `is_active`, `active_from`, `active_until`, `max_donors`, `availability`, `walk_ins`, `latitude`, `longitude`, `created_at`, `updated_at`) VALUES
(1, 7, 'CHUB BUTARE', 'HUYE-BUTARE', 'KIGALI-RWANDA', '+250783722606', 'from 8:00 to 5:00', 1, NULL, NULL, 1, 'medium', 1, NULL, NULL, '2026-04-10 10:59:47', '2026-04-10 12:27:34'),
(13, NULL, 'REMERA HC', 'GASABO', 'KIGALI-RWANDA', '+2507869874878', '8:00 TO 11:00', 1, '2026-04-24', '2026-04-24', 50, 'high', 1, NULL, NULL, '2026-04-22 14:10:35', '2026-04-22 14:10:35'),
(14, NULL, 'FAISAL', 'GASABO', 'KIGALI-RWANDA', '+2507869874878', '8:00 - 11:00', 1, '2026-04-24', '2026-04-25', 50, 'high', 1, NULL, NULL, '2026-04-22 14:19:47', '2026-04-22 14:19:47'),
(15, NULL, 'RUNDA HC', 'KAMONYI', 'KOMONYI-RWANDA', '+2507875545678', 'from 8:00 to 5:00', 1, '2026-04-26', '2026-04-26', 50, 'high', 1, NULL, NULL, '2026-04-26 05:40:09', '2026-04-26 05:40:09'),
(16, NULL, 'RUKOMA', 'KAMONYI', 'KOMONYI-RWANDA', '+2507875545678', 'from 8:00 to 5:00', 1, '2026-05-02', '2026-05-07', 50, 'high', 1, NULL, NULL, '2026-05-01 14:08:13', '2026-05-01 14:08:13');

-- --------------------------------------------------------

--
-- Table structure for table `location_user`
--

CREATE TABLE `location_user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `location_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `location_user`
--

INSERT INTO `location_user` (`id`, `location_id`, `user_id`, `created_at`, `updated_at`) VALUES
(7, 14, 9, '2026-04-22 14:19:47', '2026-04-22 14:19:47'),
(8, 15, 9, '2026-04-26 05:40:09', '2026-04-26 05:40:09'),
(9, 16, 9, '2026-05-01 14:08:13', '2026-05-01 14:08:13');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_04_06_102356_create_permission_tables', 1),
(5, '2026_04_06_112755_create_locations_table', 1),
(6, '2026_04_08_093441_add_role_to_users_table', 1),
(7, '2026_04_08_104548_create_appointments_table', 1),
(8, '2026_04_08_104726_create_donations_table', 1),
(9, '2026_04_08_104727_create_achievements_table', 1),
(10, '2026_04_09_073946_add_new_fields_to_users_table', 1),
(11, '2026_04_09_074233_add_tracking_id_to_appointments_table', 1),
(12, '2026_04_09_100210_add_profile_fields_to_users_table', 1),
(13, '2026_04_09_101332_add_custom_id_to_users_table', 1),
(14, '2026_04_09_125735_add_extra_fields_to_locations_table', 1),
(15, '2026_04_10_080811_create_contacts_table', 1),
(16, '2026_04_10_082054_create_feedback_table', 1),
(17, '2026_04_10_113646_add_status_to_appointments_table', 2),
(18, '2026_04_10_122244_create_center_capacities_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
('nzimanadamour@gmail.com', '$2y$12$35Hhq.cQ966/5aUCNTT9uOEdpWzKbT4PdUlMkLQhyh.7abvOCsxRy', '2026-04-14 10:11:10');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `userfeedbacks`
--

CREATE TABLE `userfeedbacks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `userfeedbacks`
--

INSERT INTO `userfeedbacks` (`id`, `name`, `email`, `message`, `created_at`, `updated_at`) VALUES
(1, 'hello', 'adelemukarukundo@gmail.com', 'eeee', '2026-04-14 12:06:48', '2026-04-14 12:06:48');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `custom_id` varchar(255) DEFAULT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `blood_type` varchar(30) DEFAULT NULL,
  `profile_photo` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `locale` varchar(10) NOT NULL DEFAULT 'en',
  `role` enum('donor','admin','doctor') NOT NULL DEFAULT 'donor',
  `national_id` varchar(255) DEFAULT NULL,
  `district` varchar(255) DEFAULT NULL,
  `sector` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 0,
  `social_id` varchar(255) DEFAULT NULL,
  `social_provider` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `custom_id`, `first_name`, `last_name`, `email`, `phone`, `date_of_birth`, `gender`, `blood_type`, `profile_photo`, `password`, `locale`, `role`, `national_id`, `district`, `sector`, `is_active`, `social_id`, `social_provider`, `email_verified_at`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'LUCT1F', 'Lucas Vascez', 'D\'amour', 'nzidamour@gmail.com', 'nzidamour@gmail.com', '2000-04-17', 'male', 'A+', 'profile-photos/8qeEg3CGYa8yUHWQqGcMDxBIM5DzanuHSqWlAUk3.png', '$2y$12$gVtBb/l9AtQxI5yuTHfIseOAPCUJu2dDu3q.6wX9yCQn4K47/RZqm', 'en', 'admin', '1200457888888888', 'NYAMAGABE', 'Cyanika', 1, NULL, NULL, NULL, NULL, '2026-04-10 10:58:21', '2026-04-10 10:58:21'),
(4, 'D\'A8N3', 'D\'amour', 'Jean', 'damour@gmail.com', '0794361909', '2000-04-03', 'male', NULL, 'profile-photos/vrqiO7mpzrZis8QsebPkVMYOHk8Nl9GmJdoafi9U.jpg', '$2y$12$3caz1VFDzchooHVPDg78zeLS2ug114RA0WA3zncRpLJxm0hpj6fSK', 'en', 'admin', '1200555444444444', 'Nyarugenge', 'Muhima', 0, NULL, NULL, NULL, NULL, '2026-04-11 10:23:24', '2026-05-04 07:23:59'),
(5, 'BERHZ5', 'Bertin', 'Rukundo', 'bertin@gmail.com', '07859875555', '2005-04-01', 'male', 'O-', 'profile-photos/3xgQjXhFeMQXpTgJaisjxynwQ3nd60XKcNdGA5Vz.png', '$2y$12$k.rP28aPBOLxyJRHbnV.Seuyk5RIwkXTa2RndAjIPCxHX7NJMFWJW', 'en', 'donor', '1200555555555555', 'Muhanga', 'Nyamabuye', 1, NULL, NULL, NULL, NULL, '2026-04-11 10:50:13', '2026-04-26 05:50:13'),
(7, 'TUYJSP', 'TUYISENGE', 'Janviere', 'janvieretuyisenge30@gmail.com', '0794361909', NULL, NULL, 'A-', 'profile-photos/lMHsOOgSLQrJqKPSZzINYgBrwS4wHI779P5Cdyzw.jpg', '$2y$12$/PYmYx2QtLMohuQkyHsSRuOu49YFoPzJbAS9bphQ31RrAGQkrq8b6', 'en', 'doctor', NULL, 'NYARUGURU', NULL, 1, NULL, NULL, NULL, NULL, '2026-04-12 12:45:33', '2026-04-14 12:23:53'),
(9, 'MUKP7V', 'UWASE', 'ALLIANCE', 'adelemukarukundo@gmail.com', '0787707265', '2000-04-01', 'female', NULL, 'profile-photos/u7FlbD8ZxXcI8NeoJLlTwSbla4C8j2xISj46fr28.png', '$2y$12$WLCXas74lyreMZRMa8WTve05ns8hR/gC53xfURcSJC6dfD14eMyY6', 'en', 'doctor', '1200555555550000', 'Nyamagabe', 'Gasaka', 1, NULL, NULL, NULL, NULL, '2026-04-12 13:06:08', '2026-05-04 07:48:49'),
(10, 'TUYT3Q', 'TUYISENGE', 'Janviere', 'janvieretuyise55nge30@gmail.com', '0794361909', NULL, NULL, 'AB-', NULL, '$2y$12$SFLJ84wzR.rO7OZDKfhnCuWf2hQ/E4GuLRg3FnKthNofLcJERGrLC', 'en', 'donor', NULL, 'NYARUGURU', NULL, 1, NULL, NULL, NULL, NULL, '2026-04-12 14:23:34', '2026-04-22 14:13:16'),
(12, 'RUKPUC', 'Rukundo', 'Denis', 'rukundo@gmail.com', '0782415678', NULL, NULL, 'A+', NULL, '$2y$12$s8C.W4ADQrD7rN2Nzne5XeMxR17f98/rRI1zzMlNaUqtbnJ6mHb4C', 'en', 'doctor', NULL, 'Gasabo', NULL, 0, NULL, NULL, NULL, NULL, '2026-04-14 10:31:59', '2026-04-14 10:55:36'),
(13, 'UWIYWR', 'Uwimana', 'Clarrise', 'cla@gmail.com', '0785227854', '2000-04-01', 'female', 'A+', 'profile-photos/IcU55Y5MnXeSG0jFi7axY6S4TClVsdOfg2ikN9nx.jpg', '$2y$12$0ZYaNe1CSE7HgteRSIvbf.pvsp5jp9Kx0X.Dah3BvbXXlP6v1Ce3y', 'en', 'donor', '1200007865478745', 'Nyamagabe', 'Nyamabuye', 1, NULL, NULL, NULL, NULL, '2026-04-14 12:18:45', '2026-04-26 05:47:05'),
(15, 'UWISX9', 'UWIMANA', 'CLARISSE', 'clara@gmail.com', '0789558787', NULL, NULL, 'A+', NULL, '$2y$12$K0pAp1WZaBDEwZ43UOovfukTLpWDMZ8t1FO2HdVK8yhtaDUTrbsc6', 'en', 'donor', NULL, 'HUYE', NULL, 1, NULL, NULL, NULL, NULL, '2026-05-01 14:07:02', '2026-05-01 14:07:02'),
(16, 'TUYOJ9', 'TUYISENGE', 'Janviere', 'test30@gmail.com', '0794361909', '2000-05-05', 'female', 'A+', NULL, '$2y$12$2Xqg/y2ARH6TZbgs3Vbh0uZgidG4Fh6KZAKsn2RAHKnADLADY.Ify', 'en', 'donor', '1200470114345678', 'Nyarugenge', 'Cyanika', 1, NULL, NULL, NULL, NULL, '2026-05-03 07:34:25', '2026-05-03 07:34:25');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `achievements`
--
ALTER TABLE `achievements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `achievement_user`
--
ALTER TABLE `achievement_user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `achievement_user_user_id_foreign` (`user_id`),
  ADD KEY `achievement_user_achievement_id_foreign` (`achievement_id`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tracking_id` (`tracking_id`),
  ADD KEY `appointments_user_id_foreign` (`user_id`),
  ADD KEY `appointments_location_id_foreign` (`location_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `center_capacities`
--
ALTER TABLE `center_capacities`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `center_capacities_location_id_date_unique` (`location_id`,`date`);

--
-- Indexes for table `donations`
--
ALTER TABLE `donations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `appointment_id` (`appointment_id`),
  ADD KEY `location_id` (`location_id`),
  ADD KEY `doctor_id` (`doctor_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `feedbacks`
--
ALTER TABLE `feedbacks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `feedbacks_user_id_foreign` (`user_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `locations`
--
ALTER TABLE `locations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_location_doctor` (`doctor_id`);

--
-- Indexes for table `location_user`
--
ALTER TABLE `location_user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `location_id` (`location_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `userfeedbacks`
--
ALTER TABLE `userfeedbacks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_national_id_unique` (`national_id`),
  ADD UNIQUE KEY `users_custom_id_unique` (`custom_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `achievements`
--
ALTER TABLE `achievements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `achievement_user`
--
ALTER TABLE `achievement_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `center_capacities`
--
ALTER TABLE `center_capacities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `donations`
--
ALTER TABLE `donations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `feedbacks`
--
ALTER TABLE `feedbacks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `locations`
--
ALTER TABLE `locations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `location_user`
--
ALTER TABLE `location_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `userfeedbacks`
--
ALTER TABLE `userfeedbacks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `achievement_user`
--
ALTER TABLE `achievement_user`
  ADD CONSTRAINT `achievement_user_achievement_id_foreign` FOREIGN KEY (`achievement_id`) REFERENCES `achievements` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `achievement_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_location_id_foreign` FOREIGN KEY (`location_id`) REFERENCES `locations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `appointments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `center_capacities`
--
ALTER TABLE `center_capacities`
  ADD CONSTRAINT `center_capacities_location_id_foreign` FOREIGN KEY (`location_id`) REFERENCES `locations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `donations`
--
ALTER TABLE `donations`
  ADD CONSTRAINT `donations_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `donations_ibfk_2` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `donations_ibfk_3` FOREIGN KEY (`location_id`) REFERENCES `locations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `donations_ibfk_4` FOREIGN KEY (`doctor_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `feedbacks`
--
ALTER TABLE `feedbacks`
  ADD CONSTRAINT `feedbacks_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `locations`
--
ALTER TABLE `locations`
  ADD CONSTRAINT `fk_location_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `location_user`
--
ALTER TABLE `location_user`
  ADD CONSTRAINT `location_user_ibfk_1` FOREIGN KEY (`location_id`) REFERENCES `locations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `location_user_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
