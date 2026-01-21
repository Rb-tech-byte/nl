-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Jan 17, 2026 at 11:07 PM
-- Server version: 8.4.7
-- PHP Version: 8.4.15

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `nlrc`
--

-- --------------------------------------------------------

--
-- Table structure for table `accept_estimates`
--

DROP TABLE IF EXISTS `accept_estimates`;
CREATE TABLE IF NOT EXISTS `accept_estimates` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `estimate_id` int UNSIGNED NOT NULL,
  `full_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `signature` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `accept_estimates_company_id_foreign` (`company_id`),
  KEY `accept_estimates_estimate_id_foreign` (`estimate_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `application_sources`
--

DROP TABLE IF EXISTS `application_sources`;
CREATE TABLE IF NOT EXISTS `application_sources` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `application_source` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_predefined` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `application_sources_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `application_sources`
--

INSERT INTO `application_sources` (`id`, `company_id`, `application_source`, `created_at`, `updated_at`, `is_predefined`) VALUES
(1, 1, 'LinkedIn', NULL, NULL, 1),
(2, 1, 'Facebook', NULL, NULL, 1),
(3, 1, 'Instagram', NULL, NULL, 1),
(4, 1, 'Twitter', NULL, NULL, 1),
(5, 1, 'Other', NULL, NULL, 1),
(6, 1, 'LinkedIn', NULL, NULL, 1),
(7, 1, 'Facebook', NULL, NULL, 1),
(8, 1, 'Instagram', NULL, NULL, 1),
(9, 1, 'Twitter', NULL, NULL, 1),
(10, 1, 'Other', NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `appreciations`
--

DROP TABLE IF EXISTS `appreciations`;
CREATE TABLE IF NOT EXISTS `appreciations` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `award_id` bigint UNSIGNED NOT NULL,
  `award_to` int UNSIGNED NOT NULL,
  `award_date` date NOT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `summary` text COLLATE utf8mb4_unicode_ci,
  `added_by` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `appreciations_company_id_foreign` (`company_id`),
  KEY `appreciations_award_id_foreign` (`award_id`),
  KEY `appreciations_award_to_foreign` (`award_to`),
  KEY `appreciations_added_by_foreign` (`added_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `assets`
--

DROP TABLE IF EXISTS `assets`;
CREATE TABLE IF NOT EXISTS `assets` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `asset_type_id` bigint UNSIGNED DEFAULT NULL,
  `serial_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `status` enum('lent','available','non-functional','lost','damaged','under-maintenance') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'available',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `value` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `assets_asset_type_id_foreign` (`asset_type_id`),
  KEY `assets_serial_number_index` (`serial_number`),
  KEY `assets_added_by_foreign` (`added_by`),
  KEY `assets_last_updated_by_foreign` (`last_updated_by`),
  KEY `assets_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `asset_lending_history`
--

DROP TABLE IF EXISTS `asset_lending_history`;
CREATE TABLE IF NOT EXISTS `asset_lending_history` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `asset_id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `lender_id` int UNSIGNED NOT NULL,
  `returner_id` int UNSIGNED DEFAULT NULL,
  `date_given` datetime NOT NULL,
  `return_date` datetime DEFAULT NULL,
  `date_of_return` datetime DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `asset_lending_history_asset_id_foreign` (`asset_id`),
  KEY `asset_lending_history_user_id_foreign` (`user_id`),
  KEY `asset_lending_history_lender_id_foreign` (`lender_id`),
  KEY `asset_lending_history_returner_id_foreign` (`returner_id`),
  KEY `asset_lending_history_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `asset_settings`
--

DROP TABLE IF EXISTS `asset_settings`;
CREATE TABLE IF NOT EXISTS `asset_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `purchase_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supported_until` timestamp NULL DEFAULT NULL,
  `purchased_on` timestamp NULL DEFAULT NULL,
  `license_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notify_update` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `asset_settings`
--

INSERT INTO `asset_settings` (`id`, `purchase_code`, `supported_until`, `purchased_on`, `license_type`, `notify_update`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, NULL, NULL, 1, '2026-01-14 06:05:52', '2026-01-14 06:05:52');

-- --------------------------------------------------------

--
-- Table structure for table `asset_types`
--

DROP TABLE IF EXISTS `asset_types`;
CREATE TABLE IF NOT EXISTS `asset_types` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `asset_types_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attendances`
--

DROP TABLE IF EXISTS `attendances`;
CREATE TABLE IF NOT EXISTS `attendances` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `location_id` bigint UNSIGNED DEFAULT NULL,
  `clock_in_time` datetime NOT NULL,
  `clock_out_time` datetime DEFAULT NULL,
  `clock_in_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `clock_out_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auto_clock_out` tinyint(1) NOT NULL DEFAULT '0',
  `clock_in_ip` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `clock_out_ip` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `working_from` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT 'office',
  `late` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `half_day` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL,
  `half_day_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `shift_start_time` datetime DEFAULT NULL,
  `shift_end_time` datetime DEFAULT NULL,
  `employee_shift_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `work_from_type` enum('home','office','other') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'other',
  `overwrite_attendance` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `clock_out_time_work_from_type` enum('home','office','other') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `clock_out_time_location_id` bigint UNSIGNED DEFAULT NULL,
  `clock_out_time_working_from` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `attendances_company_id_foreign` (`company_id`),
  KEY `attendances_user_id_foreign` (`user_id`),
  KEY `attendances_location_id_foreign` (`location_id`),
  KEY `attendances_clock_in_time_index` (`clock_in_time`),
  KEY `attendances_clock_out_time_index` (`clock_out_time`),
  KEY `attendances_added_by_foreign` (`added_by`),
  KEY `attendances_last_updated_by_foreign` (`last_updated_by`),
  KEY `attendances_employee_shift_id_foreign` (`employee_shift_id`),
  KEY `attendances_clock_out_time_location_id_foreign` (`clock_out_time_location_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendances`
--

INSERT INTO `attendances` (`id`, `company_id`, `user_id`, `location_id`, `clock_in_time`, `clock_out_time`, `clock_in_type`, `clock_out_type`, `auto_clock_out`, `clock_in_ip`, `clock_out_ip`, `working_from`, `late`, `half_day`, `half_day_type`, `added_by`, `last_updated_by`, `latitude`, `longitude`, `shift_start_time`, `shift_end_time`, `employee_shift_id`, `created_at`, `updated_at`, `work_from_type`, `overwrite_attendance`, `clock_out_time_work_from_type`, `clock_out_time_location_id`, `clock_out_time_working_from`) VALUES
(1, 1, 1, 1, '2026-01-14 09:54:01', NULL, NULL, NULL, 0, '::1', NULL, 'office', 'yes', 'no', NULL, 1, 1, NULL, NULL, '2026-01-14 09:00:00', '2026-01-14 18:00:00', 2, '2026-01-14 06:54:01', '2026-01-14 06:54:01', 'office', 'no', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `attendance_settings`
--

DROP TABLE IF EXISTS `attendance_settings`;
CREATE TABLE IF NOT EXISTS `attendance_settings` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `auto_clock_in` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `auto_clock_in_location` enum('office','home') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'office',
  `office_start_time` time NOT NULL,
  `office_end_time` time NOT NULL,
  `halfday_mark_time` time DEFAULT NULL,
  `late_mark_duration` tinyint NOT NULL,
  `clockin_in_day` int NOT NULL DEFAULT '1',
  `employee_clock_in_out` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `office_open_days` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '[1,2,3,4,5]',
  `ip_address` text COLLATE utf8mb4_unicode_ci,
  `radius` int DEFAULT NULL,
  `radius_check` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `ip_check` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `alert_after` int DEFAULT NULL,
  `alert_after_status` tinyint(1) NOT NULL DEFAULT '1',
  `save_current_location` tinyint(1) NOT NULL DEFAULT '0',
  `default_employee_shift` bigint UNSIGNED DEFAULT '1',
  `week_start_from` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `allow_shift_change` tinyint(1) NOT NULL DEFAULT '1',
  `show_clock_in_button` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `monthly_report` tinyint(1) NOT NULL DEFAULT '0',
  `monthly_report_roles` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qr_enable` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `attendance_settings_company_id_foreign` (`company_id`),
  KEY `attendance_settings_default_employee_shift_foreign` (`default_employee_shift`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendance_settings`
--

INSERT INTO `attendance_settings` (`id`, `company_id`, `auto_clock_in`, `auto_clock_in_location`, `office_start_time`, `office_end_time`, `halfday_mark_time`, `late_mark_duration`, `clockin_in_day`, `employee_clock_in_out`, `office_open_days`, `ip_address`, `radius`, `radius_check`, `ip_check`, `alert_after`, `alert_after_status`, `save_current_location`, `default_employee_shift`, `week_start_from`, `allow_shift_change`, `show_clock_in_button`, `created_at`, `updated_at`, `monthly_report`, `monthly_report_roles`, `qr_enable`) VALUES
(1, 1, 'no', 'office', '09:00:00', '18:00:00', '13:00:00', 20, 1, 'yes', '[1,2,3,4,5]', NULL, NULL, 'no', 'no', NULL, 0, 0, 2, '1', 1, 'no', '2026-01-13 19:47:02', '2026-01-13 19:47:02', 0, NULL, '1');

-- --------------------------------------------------------

--
-- Table structure for table `automate_shifts`
--

DROP TABLE IF EXISTS `automate_shifts`;
CREATE TABLE IF NOT EXISTS `automate_shifts` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `employee_shift_rotation_id` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `automate_shifts_employee_shift_rotation_id_foreign` (`employee_shift_rotation_id`),
  KEY `employee_shift_schedules_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `awards`
--

DROP TABLE IF EXISTS `awards`;
CREATE TABLE IF NOT EXISTS `awards` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `award_icon_id` bigint UNSIGNED DEFAULT NULL,
  `summary` text COLLATE utf8mb4_unicode_ci,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `color_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `awards_company_id_foreign` (`company_id`),
  KEY `awards_award_icon_id_foreign` (`award_icon_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `award_icons`
--

DROP TABLE IF EXISTS `award_icons`;
CREATE TABLE IF NOT EXISTS `award_icons` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `award_icons`
--

INSERT INTO `award_icons` (`id`, `title`, `icon`, `created_at`, `updated_at`) VALUES
(1, 'Trophy', 'trophy', '2026-01-13 19:46:49', '2026-01-13 19:46:49'),
(2, 'Thumbs Up', 'hand-thumbs-up', '2026-01-13 19:46:49', '2026-01-13 19:46:49'),
(3, 'Award', 'award', '2026-01-13 19:46:49', '2026-01-13 19:46:49'),
(4, 'Book', 'book', '2026-01-13 19:46:49', '2026-01-13 19:46:49'),
(5, 'Gift', 'gift', '2026-01-13 19:46:49', '2026-01-13 19:46:49'),
(6, 'Watch', 'watch', '2026-01-13 19:46:49', '2026-01-13 19:46:49'),
(7, 'Cup', 'cup-hot', '2026-01-13 19:46:49', '2026-01-13 19:46:49'),
(8, 'Puzzle', 'puzzle', '2026-01-13 19:46:49', '2026-01-13 19:46:49'),
(9, 'Plane', 'airplane', '2026-01-13 19:46:49', '2026-01-13 19:46:49'),
(10, 'Money', 'piggy-bank', '2026-01-13 19:46:49', '2026-01-13 19:46:49');

-- --------------------------------------------------------

--
-- Table structure for table `bank_accounts`
--

DROP TABLE IF EXISTS `bank_accounts`;
CREATE TABLE IF NOT EXISTS `bank_accounts` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `contact_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `opening_balance` double(15,2) DEFAULT NULL,
  `bank_logo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `bank_balance` double(16,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bank_accounts_company_id_foreign` (`company_id`),
  KEY `bank_accounts_currency_id_foreign` (`currency_id`),
  KEY `bank_accounts_added_by_foreign` (`added_by`),
  KEY `bank_accounts_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bank_transactions`
--

DROP TABLE IF EXISTS `bank_transactions`;
CREATE TABLE IF NOT EXISTS `bank_transactions` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `bank_account_id` int UNSIGNED DEFAULT NULL,
  `payment_id` int UNSIGNED DEFAULT NULL,
  `invoice_id` int UNSIGNED DEFAULT NULL,
  `expense_id` int UNSIGNED DEFAULT NULL,
  `amount` double(15,2) DEFAULT NULL,
  `type` enum('Cr','Dr') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Cr',
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `memo` text COLLATE utf8mb4_unicode_ci,
  `transaction_relation` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transaction_related_to` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` text COLLATE utf8mb4_unicode_ci,
  `transaction_date` date DEFAULT NULL,
  `bank_balance` double(16,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `purchase_payment_id` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bank_transactions_company_id_foreign` (`company_id`),
  KEY `bank_transactions_bank_account_id_foreign` (`bank_account_id`),
  KEY `bank_transactions_payment_id_foreign` (`payment_id`),
  KEY `bank_transactions_invoice_id_foreign` (`invoice_id`),
  KEY `bank_transactions_expense_id_foreign` (`expense_id`),
  KEY `bank_transactions_added_by_foreign` (`added_by`),
  KEY `bank_transactions_last_updated_by_foreign` (`last_updated_by`),
  KEY `bank_transactions_purchase_payment_id_foreign` (`purchase_payment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blacklist_emails`
--

DROP TABLE IF EXISTS `blacklist_emails`;
CREATE TABLE IF NOT EXISTS `blacklist_emails` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blacklist_ips`
--

DROP TABLE IF EXISTS `blacklist_ips`;
CREATE TABLE IF NOT EXISTS `blacklist_ips` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `ip_address` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client_categories`
--

DROP TABLE IF EXISTS `client_categories`;
CREATE TABLE IF NOT EXISTS `client_categories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `category_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `client_categories_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client_contacts`
--

DROP TABLE IF EXISTS `client_contacts`;
CREATE TABLE IF NOT EXISTS `client_contacts` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `contact_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `client_id` int UNSIGNED DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `client_contacts_company_id_foreign` (`company_id`),
  KEY `client_contacts_user_id_foreign` (`user_id`),
  KEY `client_contacts_added_by_foreign` (`added_by`),
  KEY `client_contacts_last_updated_by_foreign` (`last_updated_by`),
  KEY `client_contacts_client_id_index` (`client_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client_details`
--

DROP TABLE IF EXISTS `client_details`;
CREATE TABLE IF NOT EXISTS `client_details` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `company_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `shipping_address` text COLLATE utf8mb4_unicode_ci,
  `postal_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `office` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `website` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `linkedin` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `facebook` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `twitter` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `skype` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tax_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gst_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_id` bigint UNSIGNED DEFAULT NULL,
  `sub_category_id` bigint UNSIGNED DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `company_logo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `quickbooks_client_id` int DEFAULT NULL,
  `electronic_address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `electronic_address_scheme` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `client_details_company_id_foreign` (`company_id`),
  KEY `client_details_user_id_foreign` (`user_id`),
  KEY `client_details_category_id_foreign` (`category_id`),
  KEY `client_details_sub_category_id_foreign` (`sub_category_id`),
  KEY `client_details_added_by_foreign` (`added_by`),
  KEY `client_details_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `client_details`
--

INSERT INTO `client_details` (`id`, `company_id`, `user_id`, `company_name`, `address`, `shipping_address`, `postal_code`, `state`, `city`, `office`, `website`, `note`, `linkedin`, `facebook`, `twitter`, `skype`, `tax_name`, `gst_number`, `category_id`, `sub_category_id`, `added_by`, `last_updated_by`, `company_logo`, `created_at`, `updated_at`, `quickbooks_client_id`, `electronic_address`, `electronic_address_scheme`) VALUES
(1, 1, 2, 'NL', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-01-14 09:15:41', '2026-01-14 09:15:41', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `client_docs`
--

DROP TABLE IF EXISTS `client_docs`;
CREATE TABLE IF NOT EXISTS `client_docs` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `filename` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hashname` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `size` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `client_docs_company_id_foreign` (`company_id`),
  KEY `client_docs_user_id_foreign` (`user_id`),
  KEY `client_docs_added_by_foreign` (`added_by`),
  KEY `client_docs_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client_notes`
--

DROP TABLE IF EXISTS `client_notes`;
CREATE TABLE IF NOT EXISTS `client_notes` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `client_id` int UNSIGNED DEFAULT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` tinyint(1) NOT NULL DEFAULT '0',
  `member_id` int UNSIGNED DEFAULT NULL,
  `is_client_show` tinyint(1) NOT NULL DEFAULT '0',
  `ask_password` tinyint(1) NOT NULL DEFAULT '0',
  `details` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `client_notes_company_id_foreign` (`company_id`),
  KEY `client_notes_client_id_foreign` (`client_id`),
  KEY `client_notes_member_id_foreign` (`member_id`),
  KEY `client_notes_added_by_foreign` (`added_by`),
  KEY `client_notes_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client_sub_categories`
--

DROP TABLE IF EXISTS `client_sub_categories`;
CREATE TABLE IF NOT EXISTS `client_sub_categories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `category_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `client_sub_categories_company_id_foreign` (`company_id`),
  KEY `client_sub_categories_category_id_foreign` (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client_user_notes`
--

DROP TABLE IF EXISTS `client_user_notes`;
CREATE TABLE IF NOT EXISTS `client_user_notes` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `client_note_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `client_user_notes_company_id_foreign` (`company_id`),
  KEY `client_user_notes_user_id_foreign` (`user_id`),
  KEY `client_user_notes_client_note_id_foreign` (`client_note_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `companies`
--

DROP TABLE IF EXISTS `companies`;
CREATE TABLE IF NOT EXISTS `companies` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `app_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `company_phone` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `light_logo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `favicon` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auth_theme` enum('dark','light') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'light',
  `auth_theme_text` enum('dark','light') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'dark',
  `sidebar_logo_style` enum('square','full') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'square',
  `login_background` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `website` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `timezone` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Asia/Kolkata',
  `date_format` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'd-m-Y',
  `date_picker_format` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'dd-mm-yyyy',
  `year_starts_from` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `moment_format` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DD-MM-YYYY',
  `time_format` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'h:i a',
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en',
  `latitude` decimal(10,8) NOT NULL DEFAULT '26.91243360',
  `longitude` decimal(11,8) NOT NULL DEFAULT '75.78727090',
  `leaves_start_from` enum('joining_date','year_start') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'joining_date',
  `active_theme` enum('default','custom') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default',
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `google_map_key` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `task_self` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `rounded_theme` tinyint(1) NOT NULL DEFAULT '1',
  `logo_background_color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#ffffff',
  `header_color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#1D82F5',
  `before_days` int NOT NULL,
  `after_days` int NOT NULL,
  `on_deadline` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `default_task_status` int UNSIGNED DEFAULT NULL,
  `dashboard_clock` tinyint(1) NOT NULL DEFAULT '1',
  `ticket_form_google_captcha` tinyint(1) NOT NULL DEFAULT '0',
  `lead_form_google_captcha` tinyint(1) NOT NULL DEFAULT '0',
  `taskboard_length` int NOT NULL DEFAULT '10',
  `datatable_row_limit` int NOT NULL DEFAULT '10',
  `allow_client_signup` tinyint(1) NOT NULL,
  `admin_client_signup_approval` tinyint(1) NOT NULL,
  `google_calendar_status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'inactive',
  `google_client_id` text COLLATE utf8mb4_unicode_ci,
  `google_client_secret` text COLLATE utf8mb4_unicode_ci,
  `google_calendar_verification_status` enum('verified','non_verified') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'non_verified',
  `google_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `token` text COLLATE utf8mb4_unicode_ci,
  `hash` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  `rtl` tinyint(1) NOT NULL DEFAULT '0',
  `show_new_webhook_alert` tinyint(1) NOT NULL DEFAULT '0',
  `pm_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pm_last_four` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `employee_can_export_data` tinyint(1) NOT NULL DEFAULT '1',
  `headers` text COLLATE utf8mb4_unicode_ci,
  `register_ip` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location_details` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `companies_currency_id_foreign` (`currency_id`),
  KEY `companies_last_updated_by_foreign` (`last_updated_by`),
  KEY `companies_default_task_status_foreign` (`default_task_status`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `companies`
--

INSERT INTO `companies` (`id`, `company_name`, `app_name`, `company_email`, `company_phone`, `logo`, `light_logo`, `favicon`, `auth_theme`, `auth_theme_text`, `sidebar_logo_style`, `login_background`, `address`, `website`, `currency_id`, `timezone`, `date_format`, `date_picker_format`, `year_starts_from`, `moment_format`, `time_format`, `locale`, `latitude`, `longitude`, `leaves_start_from`, `active_theme`, `status`, `last_updated_by`, `google_map_key`, `task_self`, `rounded_theme`, `logo_background_color`, `header_color`, `before_days`, `after_days`, `on_deadline`, `default_task_status`, `dashboard_clock`, `ticket_form_google_captcha`, `lead_form_google_captcha`, `taskboard_length`, `datatable_row_limit`, `allow_client_signup`, `admin_client_signup_approval`, `google_calendar_status`, `google_client_id`, `google_client_secret`, `google_calendar_verification_status`, `google_id`, `name`, `token`, `hash`, `created_at`, `updated_at`, `last_login`, `rtl`, `show_new_webhook_alert`, `pm_type`, `pm_last_four`, `employee_can_export_data`, `headers`, `register_ip`, `location_details`) VALUES
(1, 'NL', 'NLC', 'info@wolinet.com', '+255747003357', 'c3b5e36b3c5ed3bd6a9dc4888c6caba1.png', 'dede4d69da2a5b37bf89dd954872bae1.png', 'd762dab140e3e38c376565eb8238e3fa.png', 'light', 'dark', 'full', '25de5dacc5f104f4c00a1ec2bfa9f305.png', 'Your Company address here', 'https://nlconsultants.co.tz/', 1, 'Africa/Dar_es_Salaam', 'd-m-Y', 'dd-mm-yyyy', '1', 'DD-MM-YYYY', 'h:i a', 'en', 26.91243360, 75.78727090, 'year_start', 'default', 'active', 1, NULL, 'yes', 1, '#2763B0', '#1D82F5', 0, 0, 'yes', 1, 0, 0, 0, 10, 10, 1, 0, 'inactive', NULL, NULL, 'non_verified', NULL, NULL, NULL, '394e7e14e48027db2d5d9355452f10fe', '2026-01-13 19:47:01', '2026-01-14 12:24:24', NULL, 0, 0, NULL, NULL, 1, '{\n    \"userAgent\": \"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36\",\n    \"isMobile\": false,\n    \"isTablet\": false,\n    \"isDesktop\": true,\n    \"isBot\": false,\n    \"isChrome\": true,\n    \"isFirefox\": false,\n    \"isOpera\": false,\n    \"isSafari\": false,\n    \"isEdge\": false,\n    \"isInApp\": false,\n    \"isIE\": false,\n    \"browserName\": \"Chrome 143\",\n    \"browserFamily\": \"Chrome\",\n    \"browserVersion\": \"143\",\n    \"browserVersionMajor\": 143,\n    \"browserVersionMinor\": 0,\n    \"browserVersionPatch\": 0,\n    \"browserEngine\": \"Blink\",\n    \"platformName\": \"Windows 10\",\n    \"platformFamily\": \"Windows\",\n    \"platformVersion\": \"10\",\n    \"platformVersionMajor\": 10,\n    \"platformVersionMinor\": 0,\n    \"platformVersionPatch\": 0,\n    \"isWindows\": true,\n    \"isLinux\": false,\n    \"isMac\": false,\n    \"isAndroid\": false,\n    \"deviceFamily\": \"Unknown\",\n    \"deviceModel\": \"\"\n}', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `company_addresses`
--

DROP TABLE IF EXISTS `company_addresses`;
CREATE TABLE IF NOT EXISTS `company_addresses` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `country_id` int UNSIGNED DEFAULT NULL,
  `address` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_default` tinyint(1) NOT NULL,
  `tax_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tax_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `company_addresses_company_id_foreign` (`company_id`),
  KEY `company_addresses_country_id_foreign` (`country_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `company_addresses`
--

INSERT INTO `company_addresses` (`id`, `company_id`, `country_id`, `address`, `is_default`, `tax_number`, `tax_name`, `location`, `created_at`, `updated_at`, `latitude`, `longitude`) VALUES
(1, 1, NULL, 'Your Company address here', 1, NULL, NULL, 'Worksuite', '2026-01-13 19:47:01', '2026-01-13 19:47:01', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `contracts`
--

DROP TABLE IF EXISTS `contracts`;
CREATE TABLE IF NOT EXISTS `contracts` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `contract_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `original_contract_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_id` int UNSIGNED DEFAULT NULL,
  `client_id` int UNSIGNED NOT NULL,
  `project_id` int UNSIGNED DEFAULT NULL,
  `subject` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `original_amount` decimal(15,2) NOT NULL,
  `contract_type_id` bigint UNSIGNED DEFAULT NULL,
  `start_date` date NOT NULL,
  `original_start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `original_end_date` date DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `contract_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alternate_address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contract_note` text COLLATE utf8mb4_unicode_ci,
  `cell` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `office` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `postal_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contract_detail` longtext COLLATE utf8mb4_unicode_ci,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `hash` text COLLATE utf8mb4_unicode_ci,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `event_id` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `company_sign` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sign_date` datetime DEFAULT NULL,
  `sign_by` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `contracts_company_id_foreign` (`company_id`),
  KEY `contracts_client_id_foreign` (`client_id`),
  KEY `contracts_contract_type_id_foreign` (`contract_type_id`),
  KEY `contracts_added_by_foreign` (`added_by`),
  KEY `contracts_last_updated_by_foreign` (`last_updated_by`),
  KEY `contracts_currency_id_foreign` (`currency_id`),
  KEY `contracts_project_id_foreign` (`project_id`),
  KEY `contracts_sign_by_foreign` (`sign_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contract_discussions`
--

DROP TABLE IF EXISTS `contract_discussions`;
CREATE TABLE IF NOT EXISTS `contract_discussions` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `contract_id` bigint UNSIGNED NOT NULL,
  `from` int UNSIGNED NOT NULL,
  `message` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `contract_discussions_company_id_foreign` (`company_id`),
  KEY `contract_discussions_contract_id_foreign` (`contract_id`),
  KEY `contract_discussions_from_foreign` (`from`),
  KEY `contract_discussions_added_by_foreign` (`added_by`),
  KEY `contract_discussions_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contract_files`
--

DROP TABLE IF EXISTS `contract_files`;
CREATE TABLE IF NOT EXISTS `contract_files` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `contract_id` bigint UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `google_url` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dropbox_link` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `external_link_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `external_link` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `contract_files_company_id_foreign` (`company_id`),
  KEY `contract_files_user_id_foreign` (`user_id`),
  KEY `contract_files_contract_id_foreign` (`contract_id`),
  KEY `contract_files_added_by_foreign` (`added_by`),
  KEY `contract_files_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contract_renews`
--

DROP TABLE IF EXISTS `contract_renews`;
CREATE TABLE IF NOT EXISTS `contract_renews` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `renewed_by` int UNSIGNED NOT NULL,
  `contract_id` bigint UNSIGNED NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `contract_renews_company_id_foreign` (`company_id`),
  KEY `contract_renews_renewed_by_foreign` (`renewed_by`),
  KEY `contract_renews_contract_id_foreign` (`contract_id`),
  KEY `contract_renews_added_by_foreign` (`added_by`),
  KEY `contract_renews_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contract_signs`
--

DROP TABLE IF EXISTS `contract_signs`;
CREATE TABLE IF NOT EXISTS `contract_signs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `contract_id` bigint UNSIGNED NOT NULL,
  `full_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `signature` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `place` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `contract_signs_contract_id_foreign` (`contract_id`),
  KEY `contract_signs_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contract_templates`
--

DROP TABLE IF EXISTS `contract_templates`;
CREATE TABLE IF NOT EXISTS `contract_templates` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `contract_template_number` bigint DEFAULT NULL,
  `company_id` int UNSIGNED DEFAULT NULL,
  `subject` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `amount` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contract_type_id` bigint UNSIGNED NOT NULL,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `contract_detail` longtext COLLATE utf8mb4_unicode_ci,
  `added_by` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `contract_templates_company_id_foreign` (`company_id`),
  KEY `contract_templates_contract_type_id_foreign` (`contract_type_id`),
  KEY `contract_templates_currency_id_foreign` (`currency_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contract_types`
--

DROP TABLE IF EXISTS `contract_types`;
CREATE TABLE IF NOT EXISTS `contract_types` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `contract_types_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `conversation`
--

DROP TABLE IF EXISTS `conversation`;
CREATE TABLE IF NOT EXISTS `conversation` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_one` int UNSIGNED NOT NULL,
  `user_two` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `conversation_company_id_foreign` (`company_id`),
  KEY `conversation_user_one_foreign` (`user_one`),
  KEY `conversation_user_two_foreign` (`user_two`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `conversation_reply`
--

DROP TABLE IF EXISTS `conversation_reply`;
CREATE TABLE IF NOT EXISTS `conversation_reply` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `conversation_id` int UNSIGNED NOT NULL,
  `reply` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `conversation_reply_company_id_foreign` (`company_id`),
  KEY `conversation_reply_conversation_id_foreign` (`conversation_id`),
  KEY `conversation_reply_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

DROP TABLE IF EXISTS `countries`;
CREATE TABLE IF NOT EXISTS `countries` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `iso` char(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nicename` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `iso3` char(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `numcode` smallint DEFAULT NULL,
  `phonecode` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=254 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `countries`
--

INSERT INTO `countries` (`id`, `iso`, `name`, `nicename`, `iso3`, `numcode`, `phonecode`) VALUES
(1, 'AF', 'AFGHANISTAN', 'Afghanistan', 'AFG', 4, 93),
(2, 'AL', 'ALBANIA', 'Albania', 'ALB', 8, 355),
(3, 'DZ', 'ALGERIA', 'Algeria', 'DZA', 12, 213),
(4, 'AS', 'AMERICAN SAMOA', 'American Samoa', 'ASM', 16, 1684),
(5, 'AD', 'ANDORRA', 'Andorra', 'AND', 20, 376),
(6, 'AO', 'ANGOLA', 'Angola', 'AGO', 24, 244),
(7, 'AI', 'ANGUILLA', 'Anguilla', 'AIA', 660, 1264),
(8, 'AQ', 'ANTARCTICA', 'Antarctica', NULL, NULL, 0),
(9, 'AG', 'ANTIGUA AND BARBUDA', 'Antigua and Barbuda', 'ATG', 28, 1268),
(10, 'AR', 'ARGENTINA', 'Argentina', 'ARG', 32, 54),
(11, 'AM', 'ARMENIA', 'Armenia', 'ARM', 51, 374),
(12, 'AW', 'ARUBA', 'Aruba', 'ABW', 533, 297),
(13, 'AU', 'AUSTRALIA', 'Australia', 'AUS', 36, 61),
(14, 'AT', 'AUSTRIA', 'Austria', 'AUT', 40, 43),
(15, 'AZ', 'AZERBAIJAN', 'Azerbaijan', 'AZE', 31, 994),
(16, 'BS', 'BAHAMAS', 'Bahamas', 'BHS', 44, 1242),
(17, 'BH', 'BAHRAIN', 'Bahrain', 'BHR', 48, 973),
(18, 'BD', 'BANGLADESH', 'Bangladesh', 'BGD', 50, 880),
(19, 'BB', 'BARBADOS', 'Barbados', 'BRB', 52, 1246),
(20, 'BY', 'BELARUS', 'Belarus', 'BLR', 112, 375),
(21, 'BE', 'BELGIUM', 'Belgium', 'BEL', 56, 32),
(22, 'BZ', 'BELIZE', 'Belize', 'BLZ', 84, 501),
(23, 'BJ', 'BENIN', 'Benin', 'BEN', 204, 229),
(24, 'BM', 'BERMUDA', 'Bermuda', 'BMU', 60, 1441),
(25, 'BT', 'BHUTAN', 'Bhutan', 'BTN', 64, 975),
(26, 'BO', 'BOLIVIA', 'Bolivia', 'BOL', 68, 591),
(27, 'BA', 'BOSNIA AND HERZEGOVINA', 'Bosnia and Herzegovina', 'BIH', 70, 387),
(28, 'BW', 'BOTSWANA', 'Botswana', 'BWA', 72, 267),
(29, 'BV', 'BOUVET ISLAND', 'Bouvet Island', NULL, NULL, 0),
(30, 'BR', 'BRAZIL', 'Brazil', 'BRA', 76, 55),
(31, 'IO', 'BRITISH INDIAN OCEAN TERRITORY', 'British Indian Ocean Territory', NULL, NULL, 246),
(32, 'BN', 'BRUNEI DARUSSALAM', 'Brunei Darussalam', 'BRN', 96, 673),
(33, 'BG', 'BULGARIA', 'Bulgaria', 'BGR', 100, 359),
(34, 'BF', 'BURKINA FASO', 'Burkina Faso', 'BFA', 854, 226),
(35, 'BI', 'BURUNDI', 'Burundi', 'BDI', 108, 257),
(36, 'KH', 'CAMBODIA', 'Cambodia', 'KHM', 116, 855),
(37, 'CM', 'CAMEROON', 'Cameroon', 'CMR', 120, 237),
(38, 'CA', 'CANADA', 'Canada', 'CAN', 124, 1),
(39, 'CV', 'CAPE VERDE', 'Cape Verde', 'CPV', 132, 238),
(40, 'KY', 'CAYMAN ISLANDS', 'Cayman Islands', 'CYM', 136, 1345),
(41, 'CF', 'CENTRAL AFRICAN REPUBLIC', 'Central African Republic', 'CAF', 140, 236),
(42, 'TD', 'CHAD', 'Chad', 'TCD', 148, 235),
(43, 'CL', 'CHILE', 'Chile', 'CHL', 152, 56),
(44, 'CN', 'CHINA', 'China', 'CHN', 156, 86),
(45, 'CX', 'CHRISTMAS ISLAND', 'Christmas Island', NULL, NULL, 61),
(46, 'CC', 'COCOS (KEELING) ISLANDS', 'Cocos (Keeling) Islands', NULL, NULL, 672),
(47, 'CO', 'COLOMBIA', 'Colombia', 'COL', 170, 57),
(48, 'KM', 'COMOROS', 'Comoros', 'COM', 174, 269),
(49, 'CG', 'CONGO', 'Congo', 'COG', 178, 242),
(50, 'CD', 'CONGO, THE DEMOCRATIC REPUBLIC OF THE', 'Congo, the Democratic Republic of the', 'COD', 180, 242),
(51, 'CK', 'COOK ISLANDS', 'Cook Islands', 'COK', 184, 682),
(52, 'CR', 'COSTA RICA', 'Costa Rica', 'CRI', 188, 506),
(53, 'CI', 'COTE D\'IVOIRE', 'Cote D\'Ivoire', 'CIV', 384, 225),
(54, 'HR', 'CROATIA', 'Croatia', 'HRV', 191, 385),
(55, 'CU', 'CUBA', 'Cuba', 'CUB', 192, 53),
(56, 'CY', 'CYPRUS', 'Cyprus', 'CYP', 196, 357),
(57, 'CZ', 'CZECH REPUBLIC', 'Czech Republic', 'CZE', 203, 420),
(58, 'DK', 'DENMARK', 'Denmark', 'DNK', 208, 45),
(59, 'DJ', 'DJIBOUTI', 'Djibouti', 'DJI', 262, 253),
(60, 'DM', 'DOMINICA', 'Dominica', 'DMA', 212, 1767),
(61, 'DO', 'DOMINICAN REPUBLIC', 'Dominican Republic', 'DOM', 214, 1809),
(62, 'EC', 'ECUADOR', 'Ecuador', 'ECU', 218, 593),
(63, 'EG', 'EGYPT', 'Egypt', 'EGY', 818, 20),
(64, 'SV', 'EL SALVADOR', 'El Salvador', 'SLV', 222, 503),
(65, 'GQ', 'EQUATORIAL GUINEA', 'Equatorial Guinea', 'GNQ', 226, 240),
(66, 'ER', 'ERITREA', 'Eritrea', 'ERI', 232, 291),
(67, 'EE', 'ESTONIA', 'Estonia', 'EST', 233, 372),
(68, 'ET', 'ETHIOPIA', 'Ethiopia', 'ETH', 231, 251),
(69, 'FK', 'FALKLAND ISLANDS (MALVINAS)', 'Falkland Islands (Malvinas)', 'FLK', 238, 500),
(70, 'FO', 'FAROE ISLANDS', 'Faroe Islands', 'FRO', 234, 298),
(71, 'FJ', 'FIJI', 'Fiji', 'FJI', 242, 679),
(72, 'FI', 'FINLAND', 'Finland', 'FIN', 246, 358),
(73, 'FR', 'FRANCE', 'France', 'FRA', 250, 33),
(74, 'GF', 'FRENCH GUIANA', 'French Guiana', 'GUF', 254, 594),
(75, 'PF', 'FRENCH POLYNESIA', 'French Polynesia', 'PYF', 258, 689),
(76, 'TF', 'FRENCH SOUTHERN TERRITORIES', 'French Southern Territories', NULL, NULL, 0),
(77, 'GA', 'GABON', 'Gabon', 'GAB', 266, 241),
(78, 'GM', 'GAMBIA', 'Gambia', 'GMB', 270, 220),
(79, 'GE', 'GEORGIA', 'Georgia', 'GEO', 268, 995),
(80, 'DE', 'GERMANY', 'Germany', 'DEU', 276, 49),
(81, 'GH', 'GHANA', 'Ghana', 'GHA', 288, 233),
(82, 'GI', 'GIBRALTAR', 'Gibraltar', 'GIB', 292, 350),
(83, 'GR', 'GREECE', 'Greece', 'GRC', 300, 30),
(84, 'GL', 'GREENLAND', 'Greenland', 'GRL', 304, 299),
(85, 'GD', 'GRENADA', 'Grenada', 'GRD', 308, 1473),
(86, 'GP', 'GUADELOUPE', 'Guadeloupe', 'GLP', 312, 590),
(87, 'GU', 'GUAM', 'Guam', 'GUM', 316, 1671),
(88, 'GT', 'GUATEMALA', 'Guatemala', 'GTM', 320, 502),
(89, 'GN', 'GUINEA', 'Guinea', 'GIN', 324, 224),
(90, 'GW', 'GUINEA-BISSAU', 'Guinea-Bissau', 'GNB', 624, 245),
(91, 'GY', 'GUYANA', 'Guyana', 'GUY', 328, 592),
(92, 'HT', 'HAITI', 'Haiti', 'HTI', 332, 509),
(93, 'HM', 'HEARD ISLAND AND MCDONALD ISLANDS', 'Heard Island and Mcdonald Islands', NULL, NULL, 0),
(94, 'VA', 'HOLY SEE (VATICAN CITY STATE)', 'Holy See (Vatican City State)', 'VAT', 336, 39),
(95, 'HN', 'HONDURAS', 'Honduras', 'HND', 340, 504),
(96, 'HK', 'HONG KONG', 'Hong Kong', 'HKG', 344, 852),
(97, 'HU', 'HUNGARY', 'Hungary', 'HUN', 348, 36),
(98, 'IS', 'ICELAND', 'Iceland', 'ISL', 352, 354),
(99, 'IN', 'INDIA', 'India', 'IND', 356, 91),
(100, 'ID', 'INDONESIA', 'Indonesia', 'IDN', 360, 62),
(101, 'IR', 'IRAN, ISLAMIC REPUBLIC OF', 'Iran, Islamic Republic of', 'IRN', 364, 98),
(102, 'IQ', 'IRAQ', 'Iraq', 'IRQ', 368, 964),
(103, 'IE', 'IRELAND', 'Ireland', 'IRL', 372, 353),
(104, 'IL', 'ISRAEL', 'Israel', 'ISR', 376, 972),
(105, 'IT', 'ITALY', 'Italy', 'ITA', 380, 39),
(106, 'JM', 'JAMAICA', 'Jamaica', 'JAM', 388, 1876),
(107, 'JP', 'JAPAN', 'Japan', 'JPN', 392, 81),
(108, 'JO', 'JORDAN', 'Jordan', 'JOR', 400, 962),
(109, 'KZ', 'KAZAKHSTAN', 'Kazakhstan', 'KAZ', 398, 7),
(110, 'KE', 'KENYA', 'Kenya', 'KEN', 404, 254),
(111, 'KI', 'KIRIBATI', 'Kiribati', 'KIR', 296, 686),
(112, 'KP', 'KOREA, DEMOCRATIC PEOPLE\'S REPUBLIC OF', 'Korea, Democratic People\'s Republic of', 'PRK', 408, 850),
(113, 'KR', 'KOREA, REPUBLIC OF', 'Korea, Republic of', 'KOR', 410, 82),
(114, 'KW', 'KUWAIT', 'Kuwait', 'KWT', 414, 965),
(115, 'KG', 'KYRGYZSTAN', 'Kyrgyzstan', 'KGZ', 417, 996),
(116, 'LA', 'LAO PEOPLE\'S DEMOCRATIC REPUBLIC', 'Lao People\'s Democratic Republic', 'LAO', 418, 856),
(117, 'LV', 'LATVIA', 'Latvia', 'LVA', 428, 371),
(118, 'LB', 'LEBANON', 'Lebanon', 'LBN', 422, 961),
(119, 'LS', 'LESOTHO', 'Lesotho', 'LSO', 426, 266),
(120, 'LR', 'LIBERIA', 'Liberia', 'LBR', 430, 231),
(121, 'LY', 'LIBYAN ARAB JAMAHIRIYA', 'Libyan Arab Jamahiriya', 'LBY', 434, 218),
(122, 'LI', 'LIECHTENSTEIN', 'Liechtenstein', 'LIE', 438, 423),
(123, 'LT', 'LITHUANIA', 'Lithuania', 'LTU', 440, 370),
(124, 'LU', 'LUXEMBOURG', 'Luxembourg', 'LUX', 442, 352),
(125, 'MO', 'MACAO', 'Macao', 'MAC', 446, 853),
(126, 'MK', 'MACEDONIA, THE FORMER YUGOSLAV REPUBLIC OF', 'Macedonia, the Former Yugoslav Republic of', 'MKD', 807, 389),
(127, 'MG', 'MADAGASCAR', 'Madagascar', 'MDG', 450, 261),
(128, 'MW', 'MALAWI', 'Malawi', 'MWI', 454, 265),
(129, 'MY', 'MALAYSIA', 'Malaysia', 'MYS', 458, 60),
(130, 'MV', 'MALDIVES', 'Maldives', 'MDV', 462, 960),
(131, 'ML', 'MALI', 'Mali', 'MLI', 466, 223),
(132, 'MT', 'MALTA', 'Malta', 'MLT', 470, 356),
(133, 'MH', 'MARSHALL ISLANDS', 'Marshall Islands', 'MHL', 584, 692),
(134, 'MQ', 'MARTINIQUE', 'Martinique', 'MTQ', 474, 596),
(135, 'MR', 'MAURITANIA', 'Mauritania', 'MRT', 478, 222),
(136, 'MU', 'MAURITIUS', 'Mauritius', 'MUS', 480, 230),
(137, 'YT', 'MAYOTTE', 'Mayotte', NULL, NULL, 269),
(138, 'MX', 'MEXICO', 'Mexico', 'MEX', 484, 52),
(139, 'FM', 'MICRONESIA, FEDERATED STATES OF', 'Micronesia, Federated States of', 'FSM', 583, 691),
(140, 'MD', 'MOLDOVA, REPUBLIC OF', 'Moldova, Republic of', 'MDA', 498, 373),
(141, 'MC', 'MONACO', 'Monaco', 'MCO', 492, 377),
(142, 'MN', 'MONGOLIA', 'Mongolia', 'MNG', 496, 976),
(143, 'MS', 'MONTSERRAT', 'Montserrat', 'MSR', 500, 1664),
(144, 'MA', 'MOROCCO', 'Morocco', 'MAR', 504, 212),
(145, 'MZ', 'MOZAMBIQUE', 'Mozambique', 'MOZ', 508, 258),
(146, 'MM', 'MYANMAR', 'Myanmar', 'MMR', 104, 95),
(147, 'NA', 'NAMIBIA', 'Namibia', 'NAM', 516, 264),
(148, 'NR', 'NAURU', 'Nauru', 'NRU', 520, 674),
(149, 'NP', 'NEPAL', 'Nepal', 'NPL', 524, 977),
(150, 'NL', 'NETHERLANDS', 'Netherlands', 'NLD', 528, 31),
(151, 'AN', 'NETHERLANDS ANTILLES', 'Netherlands Antilles', 'ANT', 530, 599),
(152, 'NC', 'NEW CALEDONIA', 'New Caledonia', 'NCL', 540, 687),
(153, 'NZ', 'NEW ZEALAND', 'New Zealand', 'NZL', 554, 64),
(154, 'NI', 'NICARAGUA', 'Nicaragua', 'NIC', 558, 505),
(155, 'NE', 'NIGER', 'Niger', 'NER', 562, 227),
(156, 'NG', 'NIGERIA', 'Nigeria', 'NGA', 566, 234),
(157, 'NU', 'NIUE', 'Niue', 'NIU', 570, 683),
(158, 'NF', 'NORFOLK ISLAND', 'Norfolk Island', 'NFK', 574, 672),
(159, 'MP', 'NORTHERN MARIANA ISLANDS', 'Northern Mariana Islands', 'MNP', 580, 1670),
(160, 'NO', 'NORWAY', 'Norway', 'NOR', 578, 47),
(161, 'OM', 'OMAN', 'Oman', 'OMN', 512, 968),
(162, 'PK', 'PAKISTAN', 'Pakistan', 'PAK', 586, 92),
(163, 'PW', 'PALAU', 'Palau', 'PLW', 585, 680),
(164, 'PS', 'PALESTINIAN TERRITORY, OCCUPIED', 'Palestinian Territory, Occupied', NULL, NULL, 970),
(165, 'PA', 'PANAMA', 'Panama', 'PAN', 591, 507),
(166, 'PG', 'PAPUA NEW GUINEA', 'Papua New Guinea', 'PNG', 598, 675),
(167, 'PY', 'PARAGUAY', 'Paraguay', 'PRY', 600, 595),
(168, 'PE', 'PERU', 'Peru', 'PER', 604, 51),
(169, 'PH', 'PHILIPPINES', 'Philippines', 'PHL', 608, 63),
(170, 'PN', 'PITCAIRN', 'Pitcairn', 'PCN', 612, 0),
(171, 'PL', 'POLAND', 'Poland', 'POL', 616, 48),
(172, 'PT', 'PORTUGAL', 'Portugal', 'PRT', 620, 351),
(173, 'PR', 'PUERTO RICO', 'Puerto Rico', 'PRI', 630, 1787),
(174, 'QA', 'QATAR', 'Qatar', 'QAT', 634, 974),
(175, 'RE', 'REUNION', 'Reunion', 'REU', 638, 262),
(176, 'RO', 'ROMANIA', 'Romania', 'ROM', 642, 40),
(177, 'RU', 'RUSSIAN FEDERATION', 'Russian Federation', 'RUS', 643, 7),
(178, 'RW', 'RWANDA', 'Rwanda', 'RWA', 646, 250),
(179, 'SH', 'SAINT HELENA', 'Saint Helena', 'SHN', 654, 290),
(180, 'KN', 'SAINT KITTS AND NEVIS', 'Saint Kitts and Nevis', 'KNA', 659, 1869),
(181, 'LC', 'SAINT LUCIA', 'Saint Lucia', 'LCA', 662, 1758),
(182, 'PM', 'SAINT PIERRE AND MIQUELON', 'Saint Pierre and Miquelon', 'SPM', 666, 508),
(183, 'VC', 'SAINT VINCENT AND THE GRENADINES', 'Saint Vincent and the Grenadines', 'VCT', 670, 1784),
(184, 'WS', 'SAMOA', 'Samoa', 'WSM', 882, 684),
(185, 'SM', 'SAN MARINO', 'San Marino', 'SMR', 674, 378),
(186, 'ST', 'SAO TOME AND PRINCIPE', 'Sao Tome and Principe', 'STP', 678, 239),
(187, 'SA', 'SAUDI ARABIA', 'Saudi Arabia', 'SAU', 682, 966),
(188, 'SN', 'SENEGAL', 'Senegal', 'SEN', 686, 221),
(189, 'CS', 'SERBIA AND MONTENEGRO', 'Serbia and Montenegro', NULL, NULL, 381),
(190, 'SC', 'SEYCHELLES', 'Seychelles', 'SYC', 690, 248),
(191, 'SL', 'SIERRA LEONE', 'Sierra Leone', 'SLE', 694, 232),
(192, 'SG', 'SINGAPORE', 'Singapore', 'SGP', 702, 65),
(193, 'SK', 'SLOVAKIA', 'Slovakia', 'SVK', 703, 421),
(194, 'SI', 'SLOVENIA', 'Slovenia', 'SVN', 705, 386),
(195, 'SB', 'SOLOMON ISLANDS', 'Solomon Islands', 'SLB', 90, 677),
(196, 'SO', 'SOMALIA', 'Somalia', 'SOM', 706, 252),
(197, 'ZA', 'SOUTH AFRICA', 'South Africa', 'ZAF', 710, 27),
(198, 'GS', 'SOUTH GEORGIA AND THE SOUTH SANDWICH ISLANDS', 'South Georgia and the South Sandwich Islands', NULL, NULL, 0),
(199, 'ES', 'SPAIN', 'Spain', 'ESP', 724, 34),
(200, 'LK', 'SRI LANKA', 'Sri Lanka', 'LKA', 144, 94),
(201, 'SD', 'SUDAN', 'Sudan', 'SDN', 736, 249),
(202, 'SR', 'SURINAME', 'Suriname', 'SUR', 740, 597),
(203, 'SJ', 'SVALBARD AND JAN MAYEN', 'Svalbard and Jan Mayen', 'SJM', 744, 47),
(204, 'SZ', 'SWAZILAND', 'Swaziland', 'SWZ', 748, 268),
(205, 'SE', 'SWEDEN', 'Sweden', 'SWE', 752, 46),
(206, 'CH', 'SWITZERLAND', 'Switzerland', 'CHE', 756, 41),
(207, 'SY', 'SYRIAN ARAB REPUBLIC', 'Syrian Arab Republic', 'SYR', 760, 963),
(208, 'TW', 'TAIWAN, PROVINCE OF CHINA', 'Taiwan, Province of China', 'TWN', 158, 886),
(209, 'TJ', 'TAJIKISTAN', 'Tajikistan', 'TJK', 762, 992),
(210, 'TZ', 'TANZANIA, UNITED REPUBLIC OF', 'Tanzania, United Republic of', 'TZA', 834, 255),
(211, 'TH', 'THAILAND', 'Thailand', 'THA', 764, 66),
(212, 'TL', 'TIMOR-LESTE', 'Timor-Leste', NULL, NULL, 670),
(213, 'TG', 'TOGO', 'Togo', 'TGO', 768, 228),
(214, 'TK', 'TOKELAU', 'Tokelau', 'TKL', 772, 690),
(215, 'TO', 'TONGA', 'Tonga', 'TON', 776, 676),
(216, 'TT', 'TRINIDAD AND TOBAGO', 'Trinidad and Tobago', 'TTO', 780, 1868),
(217, 'TN', 'TUNISIA', 'Tunisia', 'TUN', 788, 216),
(218, 'TR', 'TURKEY', 'Turkey', 'TUR', 792, 90),
(219, 'TM', 'TURKMENISTAN', 'Turkmenistan', 'TKM', 795, 7370),
(220, 'TC', 'TURKS AND CAICOS ISLANDS', 'Turks and Caicos Islands', 'TCA', 796, 1649),
(221, 'TV', 'TUVALU', 'Tuvalu', 'TUV', 798, 688),
(222, 'UG', 'UGANDA', 'Uganda', 'UGA', 800, 256),
(223, 'UA', 'UKRAINE', 'Ukraine', 'UKR', 804, 380),
(224, 'AE', 'UNITED ARAB EMIRATES', 'United Arab Emirates', 'ARE', 784, 971),
(225, 'GB', 'UNITED KINGDOM', 'United Kingdom', 'GBR', 826, 44),
(226, 'US', 'UNITED STATES', 'United States', 'USA', 840, 1),
(227, 'UM', 'UNITED STATES MINOR OUTLYING ISLANDS', 'United States Minor Outlying Islands', NULL, NULL, 1),
(228, 'UY', 'URUGUAY', 'Uruguay', 'URY', 858, 598),
(229, 'UZ', 'UZBEKISTAN', 'Uzbekistan', 'UZB', 860, 998),
(230, 'VU', 'VANUATU', 'Vanuatu', 'VUT', 548, 678),
(231, 'VE', 'VENEZUELA', 'Venezuela', 'VEN', 862, 58),
(232, 'VN', 'VIET NAM', 'Viet Nam', 'VNM', 704, 84),
(233, 'VG', 'VIRGIN ISLANDS, BRITISH', 'Virgin Islands, British', 'VGB', 92, 1284),
(234, 'VI', 'VIRGIN ISLANDS, U.S.', 'Virgin Islands, U.s.', 'VIR', 850, 1340),
(235, 'WF', 'WALLIS AND FUTUNA', 'Wallis and Futuna', 'WLF', 876, 681),
(236, 'EH', 'WESTERN SAHARA', 'Western Sahara', 'ESH', 732, 212),
(237, 'YE', 'YEMEN', 'Yemen', 'YEM', 887, 967),
(238, 'ZM', 'ZAMBIA', 'Zambia', 'ZMB', 894, 260),
(239, 'ZW', 'ZIMBABWE', 'Zimbabwe', 'ZWE', 716, 263),
(240, 'RS', 'SERBIA', 'Serbia', 'SRB', 688, 381),
(241, 'AP', 'ASIA PACIFIC REGION', 'Asia / Pacific Region', '0', 0, 0),
(242, 'ME', 'MONTENEGRO', 'Montenegro', 'MNE', 499, 382),
(243, 'AX', 'ALAND ISLANDS', 'Aland Islands', 'ALA', 248, 358),
(244, 'BQ', 'BONAIRE, SINT EUSTATIUS AND SABA', 'Bonaire, Sint Eustatius and Saba', 'BES', 535, 599),
(245, 'CW', 'CURACAO', 'Curacao', 'CUW', 531, 599),
(246, 'GG', 'GUERNSEY', 'Guernsey', 'GGY', 831, 44),
(247, 'IM', 'ISLE OF MAN', 'Isle of Man', 'IMN', 833, 44),
(248, 'JE', 'JERSEY', 'Jersey', 'JEY', 832, 44),
(249, 'XK', 'KOSOVO', 'Kosovo', '---', 0, 381),
(250, 'BL', 'SAINT BARTHELEMY', 'Saint Barthelemy', 'BLM', 652, 590),
(251, 'MF', 'SAINT MARTIN', 'Saint Martin', 'MAF', 663, 590),
(252, 'SX', 'SINT MAARTEN', 'Sint Maarten', 'SXM', 534, 1),
(253, 'SS', 'SOUTH SUDAN', 'South Sudan', 'SSD', 728, 211);

-- --------------------------------------------------------

--
-- Table structure for table `credit_notes`
--

DROP TABLE IF EXISTS `credit_notes`;
CREATE TABLE IF NOT EXISTS `credit_notes` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `project_id` int UNSIGNED DEFAULT NULL,
  `client_id` int UNSIGNED DEFAULT NULL,
  `cn_number` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `original_credit_note_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `invoice_id` int UNSIGNED DEFAULT NULL,
  `issue_date` date NOT NULL,
  `due_date` date NOT NULL,
  `discount` double NOT NULL DEFAULT '0',
  `discount_type` enum('percent','fixed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'percent',
  `sub_total` double(15,2) NOT NULL,
  `total` double(15,2) NOT NULL,
  `adjustment_amount` double(8,2) DEFAULT NULL,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `status` enum('closed','open') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `recurring` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `billing_frequency` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `billing_interval` int DEFAULT NULL,
  `billing_cycle` int DEFAULT NULL,
  `file` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_original_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `calculate_tax` enum('after_discount','before_discount') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'after_discount',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `credit_notes_company_id_foreign` (`company_id`),
  KEY `credit_notes_project_id_foreign` (`project_id`),
  KEY `credit_notes_client_id_foreign` (`client_id`),
  KEY `credit_notes_currency_id_foreign` (`currency_id`),
  KEY `credit_notes_added_by_foreign` (`added_by`),
  KEY `credit_notes_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `credit_note_items`
--

DROP TABLE IF EXISTS `credit_note_items`;
CREATE TABLE IF NOT EXISTS `credit_note_items` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `credit_note_id` int UNSIGNED NOT NULL,
  `item_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('item','discount','tax') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'item',
  `quantity` int NOT NULL,
  `unit_price` double(8,2) NOT NULL,
  `amount` double(8,2) NOT NULL,
  `taxes` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hsn_sac_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item_summary` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `unit_id` bigint UNSIGNED DEFAULT NULL,
  `product_id` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `credit_note_items_credit_note_id_foreign` (`credit_note_id`),
  KEY `credit_note_items_unit_id_foreign` (`unit_id`),
  KEY `credit_note_items_product_id_foreign` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `credit_note_item_images`
--

DROP TABLE IF EXISTS `credit_note_item_images`;
CREATE TABLE IF NOT EXISTS `credit_note_item_images` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `credit_note_item_id` int UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `credit_note_item_images_credit_note_item_id_foreign` (`credit_note_item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `currencies`
--

DROP TABLE IF EXISTS `currencies`;
CREATE TABLE IF NOT EXISTS `currencies` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `currency_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency_symbol` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `currency_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `exchange_rate` double DEFAULT NULL,
  `is_cryptocurrency` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `usd_price` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_position` enum('left','right','left_with_space','right_with_space') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'left',
  `no_of_decimal` int UNSIGNED NOT NULL,
  `thousand_separator` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `decimal_separator` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `currencies_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `currencies`
--

INSERT INTO `currencies` (`id`, `company_id`, `currency_name`, `currency_symbol`, `currency_code`, `exchange_rate`, `is_cryptocurrency`, `usd_price`, `created_at`, `updated_at`, `currency_position`, `no_of_decimal`, `thousand_separator`, `decimal_separator`) VALUES
(1, 1, 'Dollars', '$', 'USD', 1, 'no', NULL, '2026-01-13 19:47:01', '2026-01-13 19:47:01', 'left', 2, ',', '.'),
(2, 1, 'Pounds', '£', 'GBP', 1, 'no', NULL, '2026-01-13 19:47:01', '2026-01-13 19:47:01', 'left', 2, ',', '.'),
(3, 1, 'Euros', '€', 'EUR', 1, 'no', NULL, '2026-01-13 19:47:01', '2026-01-13 19:47:01', 'left', 2, ',', '.'),
(4, 1, 'Rupee', '₹', 'INR', 1, 'no', NULL, '2026-01-13 19:47:01', '2026-01-13 19:47:01', 'left', 2, ',', '.');

-- --------------------------------------------------------

--
-- Table structure for table `currency_format_settings`
--

DROP TABLE IF EXISTS `currency_format_settings`;
CREATE TABLE IF NOT EXISTS `currency_format_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `currency_position` enum('left','right','left_with_space','right_with_space') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'left',
  `no_of_decimal` int UNSIGNED NOT NULL,
  `thousand_separator` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `decimal_separator` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `currency_format_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `custom_fields`
--

DROP TABLE IF EXISTS `custom_fields`;
CREATE TABLE IF NOT EXISTS `custom_fields` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `custom_field_group_id` int UNSIGNED DEFAULT NULL,
  `label` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `required` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `values` varchar(5000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `export` tinyint(1) DEFAULT '0',
  `visible` enum('true','false') COLLATE utf8mb4_unicode_ci DEFAULT 'false',
  PRIMARY KEY (`id`),
  KEY `custom_fields_company_id_foreign` (`company_id`),
  KEY `custom_fields_custom_field_group_id_foreign` (`custom_field_group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `custom_fields_data`
--

DROP TABLE IF EXISTS `custom_fields_data`;
CREATE TABLE IF NOT EXISTS `custom_fields_data` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `custom_field_id` int UNSIGNED NOT NULL,
  `model_id` int UNSIGNED NOT NULL,
  `model` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` varchar(10000) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `custom_fields_data_custom_field_id_foreign` (`custom_field_id`),
  KEY `custom_fields_data_model_index` (`model`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `custom_field_groups`
--

DROP TABLE IF EXISTS `custom_field_groups`;
CREATE TABLE IF NOT EXISTS `custom_field_groups` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `custom_field_groups_company_id_foreign` (`company_id`),
  KEY `custom_field_groups_model_index` (`model`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `custom_field_groups`
--

INSERT INTO `custom_field_groups` (`id`, `company_id`, `name`, `model`) VALUES
(1, 1, 'Client', 'App\\Models\\ClientDetails'),
(2, 1, 'Employee', 'App\\Models\\EmployeeDetails'),
(3, 1, 'Project', 'App\\Models\\Project'),
(4, 1, 'Invoice', 'App\\Models\\Invoice'),
(5, 1, 'Estimate', 'App\\Models\\Estimate'),
(6, 1, 'Task', 'App\\Models\\Task'),
(7, 1, 'Expense', 'App\\Models\\Expense'),
(8, 1, 'Lead', 'App\\Models\\Lead'),
(9, 1, 'Deal', 'App\\Models\\Deal'),
(10, 1, 'Product', 'App\\Models\\Product'),
(11, 1, 'Order', 'App\\Models\\Order'),
(12, 1, 'Event', 'App\\Models\\Event'),
(13, 1, 'Ticket', 'App\\Models\\Ticket'),
(14, 1, 'Time Log', 'App\\Models\\ProjectTimeLog'),
(15, 1, 'Contract', 'App\\Models\\Contract');

-- --------------------------------------------------------

--
-- Table structure for table `custom_link_settings`
--

DROP TABLE IF EXISTS `custom_link_settings`;
CREATE TABLE IF NOT EXISTS `custom_link_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `link_title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `can_be_viewed_by` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `custom_link_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `custom_link_settings`
--

INSERT INTO `custom_link_settings` (`id`, `company_id`, `link_title`, `url`, `can_be_viewed_by`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'wolinet link', 'https://wolinet.com', '[\"2\",\"3\",\"4\"]', 'active', '2026-01-14 20:11:12', '2026-01-14 20:11:12');

-- --------------------------------------------------------

--
-- Table structure for table `cyber_securities`
--

DROP TABLE IF EXISTS `cyber_securities`;
CREATE TABLE IF NOT EXISTS `cyber_securities` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `max_retries` int NOT NULL DEFAULT '3',
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lockout_time` int NOT NULL DEFAULT '2',
  `max_lockouts` int NOT NULL DEFAULT '3',
  `extended_lockout_time` int NOT NULL DEFAULT '1',
  `reset_retries` int NOT NULL DEFAULT '24',
  `alert_after_lockouts` int NOT NULL DEFAULT '2',
  `user_timeout` int NOT NULL DEFAULT '10',
  `ip_check` tinyint(1) NOT NULL DEFAULT '0',
  `ip` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unique_session` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cyber_securities`
--

INSERT INTO `cyber_securities` (`id`, `max_retries`, `email`, `lockout_time`, `max_lockouts`, `extended_lockout_time`, `reset_retries`, `alert_after_lockouts`, `user_timeout`, `ip_check`, `ip`, `unique_session`, `created_at`, `updated_at`) VALUES
(1, 3, NULL, 2, 3, 1, 24, 2, 10, 0, NULL, 0, '2026-01-14 14:22:07', '2026-01-14 14:22:07');

-- --------------------------------------------------------

--
-- Table structure for table `cyber_security_settings`
--

DROP TABLE IF EXISTS `cyber_security_settings`;
CREATE TABLE IF NOT EXISTS `cyber_security_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `purchase_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supported_until` timestamp NULL DEFAULT NULL,
  `purchased_on` timestamp NULL DEFAULT NULL,
  `notify_update` tinyint(1) NOT NULL DEFAULT '1',
  `license_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cyber_security_settings`
--

INSERT INTO `cyber_security_settings` (`id`, `purchase_code`, `supported_until`, `purchased_on`, `notify_update`, `license_type`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, NULL, 1, NULL, '2026-01-14 14:22:06', '2026-01-14 14:22:06');

-- --------------------------------------------------------

--
-- Table structure for table `dashboard_widgets`
--

DROP TABLE IF EXISTS `dashboard_widgets`;
CREATE TABLE IF NOT EXISTS `dashboard_widgets` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `widget_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `dashboard_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `dashboard_widgets_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=86 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dashboard_widgets`
--

INSERT INTO `dashboard_widgets` (`id`, `company_id`, `widget_name`, `status`, `dashboard_type`, `created_at`, `updated_at`) VALUES
(1, 1, 'total_clients', 1, 'admin-dashboard', NULL, NULL),
(2, 1, 'total_employees', 1, 'admin-dashboard', NULL, NULL),
(3, 1, 'total_projects', 1, 'admin-dashboard', NULL, NULL),
(4, 1, 'total_unpaid_invoices', 1, 'admin-dashboard', NULL, NULL),
(5, 1, 'total_hours_logged', 1, 'admin-dashboard', NULL, NULL),
(6, 1, 'total_pending_tasks', 1, 'admin-dashboard', NULL, NULL),
(7, 1, 'total_today_attendance', 1, 'admin-dashboard', NULL, NULL),
(8, 1, 'total_unresolved_tickets', 1, 'admin-dashboard', NULL, NULL),
(9, 1, 'recent_earnings', 1, 'admin-dashboard', NULL, NULL),
(10, 1, 'settings_leaves', 1, 'admin-dashboard', NULL, NULL),
(11, 1, 'new_tickets', 1, 'admin-dashboard', NULL, NULL),
(12, 1, 'overdue_tasks', 1, 'admin-dashboard', NULL, NULL),
(13, 1, 'pending_follow_up', 1, 'admin-dashboard', NULL, NULL),
(14, 1, 'project_activity_timeline', 1, 'admin-dashboard', NULL, NULL),
(15, 1, 'user_activity_timeline', 1, 'admin-dashboard', NULL, NULL),
(16, 1, 'timelogs', 1, 'admin-dashboard', NULL, NULL),
(17, 1, 'total_clients', 1, 'admin-client-dashboard', NULL, NULL),
(18, 1, 'total_leads', 1, 'admin-client-dashboard', NULL, NULL),
(19, 1, 'total_lead_conversions', 1, 'admin-client-dashboard', NULL, NULL),
(20, 1, 'total_contracts_generated', 1, 'admin-client-dashboard', NULL, NULL),
(21, 1, 'total_contracts_signed', 1, 'admin-client-dashboard', NULL, NULL),
(22, 1, 'client_wise_earnings', 1, 'admin-client-dashboard', NULL, NULL),
(23, 1, 'client_wise_timelogs', 1, 'admin-client-dashboard', NULL, NULL),
(24, 1, 'lead_vs_status', 1, 'admin-client-dashboard', NULL, NULL),
(25, 1, 'lead_vs_source', 1, 'admin-client-dashboard', NULL, NULL),
(26, 1, 'latest_client', 1, 'admin-client-dashboard', NULL, NULL),
(27, 1, 'recent_login_activities', 1, 'admin-client-dashboard', NULL, NULL),
(28, 1, 'total_deals', 1, 'admin-client-dashboard', NULL, NULL),
(29, 1, 'total_paid_invoices', 1, 'admin-finance-dashboard', NULL, NULL),
(30, 1, 'total_expenses', 1, 'admin-finance-dashboard', NULL, NULL),
(31, 1, 'total_earnings', 1, 'admin-finance-dashboard', NULL, NULL),
(32, 1, 'total_pending_amount', 1, 'admin-finance-dashboard', NULL, NULL),
(33, 1, 'invoice_overview', 1, 'admin-finance-dashboard', NULL, NULL),
(34, 1, 'estimate_overview', 1, 'admin-finance-dashboard', NULL, NULL),
(35, 1, 'proposal_overview', 1, 'admin-finance-dashboard', NULL, NULL),
(36, 1, 'earnings_by_client', 1, 'admin-finance-dashboard', NULL, NULL),
(37, 1, 'earnings_by_projects', 1, 'admin-finance-dashboard', NULL, NULL),
(38, 1, 'total_unpaid_invoices', 1, 'admin-finance-dashboard', NULL, NULL),
(39, 1, 'total_leaves_approved', 1, 'admin-hr-dashboard', NULL, NULL),
(40, 1, 'total_new_employee', 1, 'admin-hr-dashboard', NULL, NULL),
(41, 1, 'total_employee_exits', 1, 'admin-hr-dashboard', NULL, NULL),
(42, 1, 'average_attendance', 1, 'admin-hr-dashboard', NULL, NULL),
(43, 1, 'department_wise_employee', 1, 'admin-hr-dashboard', NULL, NULL),
(44, 1, 'designation_wise_employee', 1, 'admin-hr-dashboard', NULL, NULL),
(45, 1, 'gender_wise_employee', 1, 'admin-hr-dashboard', NULL, NULL),
(46, 1, 'role_wise_employee', 1, 'admin-hr-dashboard', NULL, NULL),
(47, 1, 'leaves_taken', 1, 'admin-hr-dashboard', NULL, NULL),
(48, 1, 'late_attendance_mark', 1, 'admin-hr-dashboard', NULL, NULL),
(49, 1, 'headcount', 1, 'admin-hr-dashboard', NULL, NULL),
(50, 1, 'joining_vs_attrition', 1, 'admin-hr-dashboard', NULL, NULL),
(51, 1, 'birthday', 1, 'admin-hr-dashboard', NULL, NULL),
(52, 1, 'total_today_attendance', 1, 'admin-hr-dashboard', NULL, NULL),
(53, 1, 'total_project', 1, 'admin-project-dashboard', NULL, NULL),
(54, 1, 'total_hours_logged', 1, 'admin-project-dashboard', NULL, NULL),
(55, 1, 'total_overdue_project', 1, 'admin-project-dashboard', NULL, NULL),
(56, 1, 'status_wise_project', 1, 'admin-project-dashboard', NULL, NULL),
(57, 1, 'pending_milestone', 1, 'admin-project-dashboard', NULL, NULL),
(58, 1, 'total_tickets', 1, 'admin-ticket-dashboard', NULL, NULL),
(59, 1, 'total_unassigned_ticket', 1, 'admin-ticket-dashboard', NULL, NULL),
(60, 1, 'type_wise_ticket', 1, 'admin-ticket-dashboard', NULL, NULL),
(61, 1, 'status_wise_ticket', 1, 'admin-ticket-dashboard', NULL, NULL),
(62, 1, 'channel_wise_ticket', 1, 'admin-ticket-dashboard', NULL, NULL),
(63, 1, 'new_tickets', 1, 'admin-ticket-dashboard', NULL, NULL),
(64, 1, 'profile', 1, 'private-dashboard', NULL, NULL),
(65, 1, 'shift_schedule', 1, 'private-dashboard', NULL, NULL),
(66, 1, 'birthday', 1, 'private-dashboard', NULL, NULL),
(67, 1, 'notices', 1, 'private-dashboard', NULL, NULL),
(68, 1, 'tasks', 1, 'private-dashboard', NULL, NULL),
(69, 1, 'projects', 1, 'private-dashboard', NULL, NULL),
(70, 1, 'my_task', 1, 'private-dashboard', NULL, NULL),
(71, 1, 'my_calender', 1, 'private-dashboard', NULL, NULL),
(72, 1, 'week_timelog', 1, 'private-dashboard', NULL, NULL),
(73, 1, 'leave', 1, 'private-dashboard', NULL, NULL),
(74, 1, 'lead', 1, 'private-dashboard', NULL, NULL),
(75, 1, 'work_from_home', 1, 'private-dashboard', NULL, NULL),
(76, 1, 'appreciation', 1, 'private-dashboard', NULL, NULL),
(77, 1, 'work_anniversary', 1, 'private-dashboard', NULL, NULL),
(78, 1, 'ticket', 1, 'private-dashboard', NULL, NULL),
(79, 1, 'notice_period_duration', 1, 'private-dashboard', NULL, NULL),
(80, 1, 'probation_date', 1, 'private-dashboard', NULL, NULL),
(81, 1, 'contract_date', 1, 'private-dashboard', NULL, NULL),
(82, 1, 'internship_date', 1, 'private-dashboard', NULL, NULL),
(83, 1, 'follow_ups', 1, 'private-dashboard', NULL, NULL),
(84, 1, 'documents', 1, 'private-dashboard', '2026-01-13 21:35:36', '2026-01-13 21:35:36'),
(85, 1, 'documents', 1, 'admin-dashboard', '2026-01-13 21:35:36', '2026-01-13 21:35:36');

-- --------------------------------------------------------

--
-- Table structure for table `database_backups`
--

DROP TABLE IF EXISTS `database_backups`;
CREATE TABLE IF NOT EXISTS `database_backups` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `database_backup_cron_settings`
--

DROP TABLE IF EXISTS `database_backup_cron_settings`;
CREATE TABLE IF NOT EXISTS `database_backup_cron_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'inactive',
  `hour_of_day` time DEFAULT NULL,
  `backup_after_days` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `delete_backup_after_days` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `database_backup_cron_settings`
--

INSERT INTO `database_backup_cron_settings` (`id`, `status`, `hour_of_day`, `backup_after_days`, `delete_backup_after_days`) VALUES
(1, 'active', '00:00:00', '2', '2');

-- --------------------------------------------------------

--
-- Table structure for table `deals`
--

DROP TABLE IF EXISTS `deals`;
CREATE TABLE IF NOT EXISTS `deals` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `column_priority` int NOT NULL DEFAULT '0',
  `lead_pipeline_id` bigint UNSIGNED DEFAULT NULL,
  `pipeline_stage_id` int UNSIGNED DEFAULT NULL,
  `lead_id` int UNSIGNED DEFAULT NULL,
  `close_date` date DEFAULT NULL,
  `agent_id` bigint UNSIGNED DEFAULT NULL,
  `category_id` int UNSIGNED DEFAULT NULL,
  `next_follow_up` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `value` double(30,2) DEFAULT '0.00',
  `note` longtext COLLATE utf8mb4_unicode_ci,
  `hash` text COLLATE utf8mb4_unicode_ci,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deal_watcher` int DEFAULT NULL,
  `create_client` enum('0','1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `deals_company_id_foreign` (`company_id`),
  KEY `deals_lead_pipeline_id_foreign` (`lead_pipeline_id`),
  KEY `deals_pipeline_stage_id_foreign` (`pipeline_stage_id`),
  KEY `deals_lead_id_foreign` (`lead_id`),
  KEY `deals_added_by_foreign` (`added_by`),
  KEY `deals_last_updated_by_foreign` (`last_updated_by`),
  KEY `leads_agent_id_foreign` (`agent_id`),
  KEY `leads_currency_id_foreign` (`currency_id`),
  KEY `deals_category_id_foreign` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `deals`
--

INSERT INTO `deals` (`id`, `company_id`, `name`, `column_priority`, `lead_pipeline_id`, `pipeline_stage_id`, `lead_id`, `close_date`, `agent_id`, `category_id`, `next_follow_up`, `value`, `note`, `hash`, `currency_id`, `added_by`, `last_updated_by`, `created_at`, `updated_at`, `deal_watcher`, `create_client`) VALUES
(1, 1, 'Renatus gidion', 0, 1, 4, 1, '2026-02-17', NULL, NULL, 'yes', 2000.00, NULL, '9fde9b066d6f2f75f1b49a30b9ce1348', 1, 1, 1, '2026-01-17 18:57:41', '2026-01-17 18:57:41', 1, '1');

-- --------------------------------------------------------

--
-- Table structure for table `deal_files`
--

DROP TABLE IF EXISTS `deal_files`;
CREATE TABLE IF NOT EXISTS `deal_files` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `deal_id` bigint UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `filename` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hashname` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `size` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `google_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dropbox_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lead_files_user_id_foreign` (`user_id`),
  KEY `lead_files_added_by_foreign` (`added_by`),
  KEY `lead_files_last_updated_by_foreign` (`last_updated_by`),
  KEY `deal_files_deal_id_foreign` (`deal_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `deal_histories`
--

DROP TABLE IF EXISTS `deal_histories`;
CREATE TABLE IF NOT EXISTS `deal_histories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `deal_id` bigint UNSIGNED NOT NULL,
  `event_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` int UNSIGNED DEFAULT NULL,
  `deal_stage_from_id` bigint UNSIGNED DEFAULT NULL,
  `file_id` bigint UNSIGNED DEFAULT NULL,
  `task_id` bigint UNSIGNED DEFAULT NULL,
  `follow_up_id` bigint UNSIGNED DEFAULT NULL,
  `note_id` bigint UNSIGNED DEFAULT NULL,
  `proposal_id` bigint UNSIGNED DEFAULT NULL,
  `agent_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deal_stage_to_id` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `deal_histories_deal_id_foreign` (`deal_id`),
  KEY `deal_histories_created_by_foreign` (`created_by`),
  KEY `deal_histories_deal_stage_to_id_foreign` (`deal_stage_to_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `deal_notes`
--

DROP TABLE IF EXISTS `deal_notes`;
CREATE TABLE IF NOT EXISTS `deal_notes` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `details` longtext COLLATE utf8mb4_unicode_ci,
  `deal_id` bigint UNSIGNED DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `deal_notes_last_updated_by_foreign` (`last_updated_by`),
  KEY `deal_notes_added_by_foreign` (`added_by`),
  KEY `deal_notes_deal_id_foreign` (`deal_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `designations`
--

DROP TABLE IF EXISTS `designations`;
CREATE TABLE IF NOT EXISTS `designations` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` int UNSIGNED DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `designations_company_id_foreign` (`company_id`),
  KEY `designations_added_by_foreign` (`added_by`),
  KEY `designations_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `designations`
--

INSERT INTO `designations` (`id`, `company_id`, `name`, `parent_id`, `added_by`, `last_updated_by`, `created_at`, `updated_at`) VALUES
(1, 1, 'IT', NULL, NULL, NULL, '2026-01-14 13:23:17', '2026-01-14 13:23:17');

-- --------------------------------------------------------

--
-- Table structure for table `devices`
--

DROP TABLE IF EXISTS `devices`;
CREATE TABLE IF NOT EXISTS `devices` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `device_id` bigint UNSIGNED NOT NULL,
  `registration_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `details` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `devices_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `device_user`
--

DROP TABLE IF EXISTS `device_user`;
CREATE TABLE IF NOT EXISTS `device_user` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `device_id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `reported_as_rogue_at` timestamp NULL DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `admin_note` text COLLATE utf8mb4_unicode_ci,
  `data` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `device_user_user_id_device_id_index` (`user_id`,`device_id`),
  KEY `device_user_user_id_index` (`user_id`),
  KEY `device_user_device_id_index` (`device_id`),
  KEY `device_user_reported_as_rogue_at_index` (`reported_as_rogue_at`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `device_user`
--

INSERT INTO `device_user` (`id`, `user_id`, `device_id`, `name`, `verified_at`, `reported_as_rogue_at`, `note`, `admin_note`, `data`, `created_at`, `updated_at`) VALUES
(1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2026-01-13 19:48:46', '2026-01-13 19:48:46'),
(2, 1, 2, NULL, NULL, NULL, NULL, NULL, NULL, '2026-01-13 21:36:12', '2026-01-13 21:36:12'),
(3, 2, 2, NULL, NULL, NULL, NULL, NULL, NULL, '2026-01-14 09:15:46', '2026-01-14 09:15:46');

-- --------------------------------------------------------

--
-- Table structure for table `discussions`
--

DROP TABLE IF EXISTS `discussions`;
CREATE TABLE IF NOT EXISTS `discussions` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `discussion_category_id` int UNSIGNED DEFAULT '1',
  `project_id` int UNSIGNED DEFAULT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `color` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT '#232629',
  `user_id` int UNSIGNED NOT NULL,
  `pinned` tinyint(1) NOT NULL DEFAULT '0',
  `closed` tinyint(1) NOT NULL DEFAULT '0',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `last_reply_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `best_answer_id` int UNSIGNED DEFAULT NULL,
  `last_reply_by_id` int UNSIGNED DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `discussions_discussion_category_id_foreign` (`discussion_category_id`),
  KEY `discussions_project_id_foreign` (`project_id`),
  KEY `discussions_user_id_foreign` (`user_id`),
  KEY `discussions_best_answer_id_foreign` (`best_answer_id`),
  KEY `discussions_last_reply_by_id_foreign` (`last_reply_by_id`),
  KEY `discussions_added_by_foreign` (`added_by`),
  KEY `discussions_last_updated_by_foreign` (`last_updated_by`),
  KEY `discussions_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `discussion_categories`
--

DROP TABLE IF EXISTS `discussion_categories`;
CREATE TABLE IF NOT EXISTS `discussion_categories` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `order` int NOT NULL DEFAULT '1',
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `color` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `discussion_categories_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `discussion_categories`
--

INSERT INTO `discussion_categories` (`id`, `company_id`, `order`, `name`, `color`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'General', '#3498DB', '2026-01-13 19:47:02', '2026-01-13 19:47:02');

-- --------------------------------------------------------

--
-- Table structure for table `discussion_files`
--

DROP TABLE IF EXISTS `discussion_files`;
CREATE TABLE IF NOT EXISTS `discussion_files` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `discussion_id` int UNSIGNED DEFAULT NULL,
  `discussion_reply_id` int UNSIGNED DEFAULT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `google_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dropbox_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `discussion_files_company_id_foreign` (`company_id`),
  KEY `discussion_files_user_id_foreign` (`user_id`),
  KEY `discussion_files_discussion_id_foreign` (`discussion_id`),
  KEY `discussion_files_discussion_reply_id_foreign` (`discussion_reply_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `discussion_replies`
--

DROP TABLE IF EXISTS `discussion_replies`;
CREATE TABLE IF NOT EXISTS `discussion_replies` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `discussion_id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `body` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `discussion_replies_discussion_id_foreign` (`discussion_id`),
  KEY `discussion_replies_user_id_foreign` (`user_id`),
  KEY `discussion_replies_company_id_foreign` (`company_id`),
  KEY `discussion_replies_added_by_foreign` (`added_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `email_notification_settings`
--

DROP TABLE IF EXISTS `email_notification_settings`;
CREATE TABLE IF NOT EXISTS `email_notification_settings` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `setting_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `send_email` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `send_slack` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `send_push` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `send_twilio` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  PRIMARY KEY (`id`),
  KEY `email_notification_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `email_notification_settings`
--

INSERT INTO `email_notification_settings` (`id`, `company_id`, `slug`, `setting_name`, `send_email`, `send_slack`, `send_push`, `created_at`, `updated_at`, `send_twilio`) VALUES
(1, 1, 'new-expenseadded-by-admin', 'New Expense/Added by Admin', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(2, 1, 'new-expenseadded-by-member', 'New Expense/Added by Member', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(3, 1, 'expense-status-changed', 'Expense Status Changed', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(4, 1, 'new-support-ticket-request', 'New Support Ticket Request', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(5, 1, 'new-leave-application', 'New Leave Application', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(6, 1, 'task-completed', 'Task Completed', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(7, 1, 'task-status-updated', 'Task Status Changed', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(8, 1, 'invoice-createupdate-notification', 'Invoice Create/Update Notification', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(9, 1, 'discussion-reply', 'Discussion Reply', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(10, 1, 'new-product-purchase-request', 'New Product Purchase Request', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(11, 1, 'lead-notification', 'Lead notification', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(12, 1, 'order-createupdate-notification', 'Order Create/Update Notification', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(13, 1, 'user-join-via-invitation', 'User Join via Invitation', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(14, 1, 'follow-up-reminder', 'Follow Up Reminder', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(15, 1, 'user-registrationadded-by-admin', 'User Registration/Added by Admin', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(16, 1, 'employee-assign-to-project', 'Employee Assign to Project', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(17, 1, 'new-notice-published', 'New Notice Published', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(18, 1, 'user-assign-to-task', 'User Assign to Task', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(19, 1, 'birthday-notification', 'Birthday notification', 'yes', 'yes', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(20, 1, 'payment-notification', 'Payment Notification', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(21, 1, 'appreciation-notification', 'Employee Appreciation', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(22, 1, 'holiday-notification', 'Holiday Notification', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(23, 1, 'estimate-notification', 'Estimate Notification', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(24, 1, 'event-notification', 'Event Notification', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(25, 1, 'message-notification', 'Message Notification', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(26, 1, 'project-mention-notification', 'Project Mention Notification', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(27, 1, 'task-mention-notification', 'Task Mention', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(28, 1, 'shift-assign-notification', 'Shift Assign Notification', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no'),
(29, 1, 'daily-schedule-notification', 'Daily Schedule Notification', 'yes', 'no', 'no', NULL, '2026-01-13 20:27:11', 'no');

-- --------------------------------------------------------

--
-- Table structure for table `emergency_contacts`
--

DROP TABLE IF EXISTS `emergency_contacts`;
CREATE TABLE IF NOT EXISTS `emergency_contacts` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `relation` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `emergency_contacts_company_id_foreign` (`company_id`),
  KEY `emergency_contacts_user_id_foreign` (`user_id`),
  KEY `emergency_contacts_added_by_foreign` (`added_by`),
  KEY `emergency_contacts_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_activity`
--

DROP TABLE IF EXISTS `employee_activity`;
CREATE TABLE IF NOT EXISTS `employee_activity` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `emp_id` bigint UNSIGNED NOT NULL,
  `employee_activity` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `leave_id` bigint UNSIGNED DEFAULT NULL,
  `task_id` bigint UNSIGNED DEFAULT NULL,
  `proj_id` bigint UNSIGNED DEFAULT NULL,
  `invoice_id` bigint UNSIGNED DEFAULT NULL,
  `ticket_id` bigint UNSIGNED DEFAULT NULL,
  `proposal_id` bigint UNSIGNED DEFAULT NULL,
  `estimate_id` bigint UNSIGNED DEFAULT NULL,
  `deal_id` bigint UNSIGNED DEFAULT NULL,
  `deal_followup_id` bigint UNSIGNED DEFAULT NULL,
  `client_id` bigint UNSIGNED DEFAULT NULL,
  `expenses_id` bigint UNSIGNED DEFAULT NULL,
  `timelog_id` bigint UNSIGNED DEFAULT NULL,
  `event_id` bigint UNSIGNED DEFAULT NULL,
  `product_id` bigint UNSIGNED DEFAULT NULL,
  `credit_note_id` bigint UNSIGNED DEFAULT NULL,
  `payment_id` bigint UNSIGNED DEFAULT NULL,
  `order_id` bigint UNSIGNED DEFAULT NULL,
  `contract_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `employee_activity_deal_id_foreign` (`deal_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employee_activity`
--

INSERT INTO `employee_activity` (`id`, `emp_id`, `employee_activity`, `leave_id`, `task_id`, `proj_id`, `invoice_id`, `ticket_id`, `proposal_id`, `estimate_id`, `deal_id`, `deal_followup_id`, `client_id`, `expenses_id`, `timelog_id`, `event_id`, `product_id`, `credit_note_id`, `payment_id`, `order_id`, `contract_id`, `created_at`, `updated_at`) VALUES
(1, 2, 'order-created', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-15 09:02:03', '2026-01-15 09:02:03'),
(2, 2, 'order-created', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, NULL, '2026-01-15 09:20:44', '2026-01-15 09:20:44'),
(3, 1, 'project-created', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-01-17 09:41:37', '2026-01-17 09:41:37'),
(4, 1, 'deal-created', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-01-17 18:57:41', '2026-01-17 18:57:41');

-- --------------------------------------------------------

--
-- Table structure for table `employee_details`
--

DROP TABLE IF EXISTS `employee_details`;
CREATE TABLE IF NOT EXISTS `employee_details` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `employee_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `hourly_rate` double DEFAULT NULL,
  `slack_username` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `department_id` int UNSIGNED DEFAULT NULL,
  `designation_id` bigint UNSIGNED DEFAULT NULL,
  `joining_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `last_date` date DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `attendance_reminder` date DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `calendar_view` text COLLATE utf8mb4_unicode_ci,
  `about_me` text COLLATE utf8mb4_unicode_ci,
  `reporting_to` int UNSIGNED DEFAULT NULL,
  `contract_end_date` date DEFAULT NULL,
  `internship_end_date` date DEFAULT NULL,
  `employment_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `marriage_anniversary_date` date DEFAULT NULL,
  `marital_status` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT 'single',
  `notice_period_end_date` date DEFAULT NULL,
  `notice_period_start_date` date DEFAULT NULL,
  `probation_end_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `company_address_id` bigint UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `employee_details_employee_id_company_id_unique` (`employee_id`,`company_id`),
  UNIQUE KEY `employee_details_slack_username_company_id_unique` (`slack_username`,`company_id`),
  KEY `employee_details_company_id_foreign` (`company_id`),
  KEY `employee_details_user_id_foreign` (`user_id`),
  KEY `employee_details_department_id_foreign` (`department_id`),
  KEY `employee_details_designation_id_foreign` (`designation_id`),
  KEY `employee_details_added_by_foreign` (`added_by`),
  KEY `employee_details_last_updated_by_foreign` (`last_updated_by`),
  KEY `employee_details_reporting_to_foreign` (`reporting_to`),
  KEY `employee_details_company_address_id_foreign` (`company_address_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employee_details`
--

INSERT INTO `employee_details` (`id`, `company_id`, `user_id`, `employee_id`, `address`, `hourly_rate`, `slack_username`, `department_id`, `designation_id`, `joining_date`, `last_date`, `added_by`, `last_updated_by`, `attendance_reminder`, `date_of_birth`, `calendar_view`, `about_me`, `reporting_to`, `contract_end_date`, `internship_end_date`, `employment_type`, `marriage_anniversary_date`, `marital_status`, `notice_period_end_date`, `notice_period_start_date`, `probation_end_date`, `created_at`, `updated_at`, `company_address_id`) VALUES
(1, 1, 1, '1', NULL, NULL, NULL, NULL, NULL, '2026-01-13 22:48:37', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'single', NULL, NULL, NULL, '2026-01-13 19:48:37', '2026-01-13 19:48:37', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `employee_docs`
--

DROP TABLE IF EXISTS `employee_docs`;
CREATE TABLE IF NOT EXISTS `employee_docs` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `filename` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hashname` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `size` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `employee_docs_company_id_foreign` (`company_id`),
  KEY `employee_docs_user_id_foreign` (`user_id`),
  KEY `employee_docs_added_by_foreign` (`added_by`),
  KEY `employee_docs_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_document_expiries`
--

DROP TABLE IF EXISTS `employee_document_expiries`;
CREATE TABLE IF NOT EXISTS `employee_document_expiries` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `document_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `document_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `issue_date` date NOT NULL,
  `expiry_date` date NOT NULL,
  `alert_before_days` int NOT NULL DEFAULT '30',
  `alert_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `employee_document_expiries_company_id_foreign` (`company_id`),
  KEY `employee_document_expiries_user_id_foreign` (`user_id`),
  KEY `employee_document_expiries_added_by_foreign` (`added_by`),
  KEY `employee_document_expiries_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_leave_quotas`
--

DROP TABLE IF EXISTS `employee_leave_quotas`;
CREATE TABLE IF NOT EXISTS `employee_leave_quotas` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `leave_type_id` int UNSIGNED NOT NULL,
  `no_of_leaves` double NOT NULL,
  `leaves_used` double NOT NULL DEFAULT '0',
  `leaves_remaining` double NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `carry_forward_status` text COLLATE utf8mb4_unicode_ci,
  `leave_type_impact` tinyint(1) NOT NULL DEFAULT '0',
  `overutilised_leaves` double NOT NULL DEFAULT '0',
  `unused_leaves` double NOT NULL DEFAULT '0',
  `carry_forward_leaves` double NOT NULL DEFAULT '0',
  `carry_forward_applied` double NOT NULL DEFAULT '0',
  `leaves_to_reimburse` int NOT NULL DEFAULT '0',
  `leaves_actually_reimbursed` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `employee_leave_quotas_user_id_foreign` (`user_id`),
  KEY `employee_leave_quotas_leave_type_id_foreign` (`leave_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employee_leave_quotas`
--

INSERT INTO `employee_leave_quotas` (`id`, `user_id`, `leave_type_id`, `no_of_leaves`, `leaves_used`, `leaves_remaining`, `created_at`, `updated_at`, `carry_forward_status`, `leave_type_impact`, `overutilised_leaves`, `unused_leaves`, `carry_forward_leaves`, `carry_forward_applied`, `leaves_to_reimburse`, `leaves_actually_reimbursed`) VALUES
(1, 1, 1, 5, 0, 5, '2026-01-13 19:48:38', '2026-01-14 13:23:18', NULL, 0, 0, 0, 0, 0, 0, 0),
(2, 1, 2, 5, 0, 5, '2026-01-13 19:48:38', '2026-01-14 13:23:18', NULL, 0, 0, 0, 0, 0, 0, 0),
(3, 1, 3, 5, 0, 5, '2026-01-13 19:48:38', '2026-01-14 13:23:18', NULL, 0, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `employee_leave_quota_histories`
--

DROP TABLE IF EXISTS `employee_leave_quota_histories`;
CREATE TABLE IF NOT EXISTS `employee_leave_quota_histories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `leave_type_id` int UNSIGNED NOT NULL,
  `no_of_leaves` double NOT NULL,
  `leaves_used` double NOT NULL DEFAULT '0',
  `leaves_remaining` double NOT NULL DEFAULT '0',
  `for_month` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `overutilised_leaves` double NOT NULL DEFAULT '0',
  `unused_leaves` double NOT NULL DEFAULT '0',
  `carry_forward_leaves` double NOT NULL DEFAULT '0',
  `carry_forward_applied` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `employee_leave_quotas_user_id_foreign` (`user_id`),
  KEY `employee_leave_quotas_leave_type_id_foreign` (`leave_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_monthly_salaries`
--

DROP TABLE IF EXISTS `employee_monthly_salaries`;
CREATE TABLE IF NOT EXISTS `employee_monthly_salaries` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `annual_salary` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `basic_salary` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fixed_allowance` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `basic_value_type` enum('fixed','ctc_percent') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` enum('initial','increment','decrement') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'initial',
  `date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `allow_generate_payroll` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `effective_annual_salary` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `effective_monthly_salary` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `employee_monthly_salaries_user_id_foreign` (`user_id`),
  KEY `employee_monthly_salaries_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_payroll_cycles`
--

DROP TABLE IF EXISTS `employee_payroll_cycles`;
CREATE TABLE IF NOT EXISTS `employee_payroll_cycles` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `payroll_cycle_id` bigint UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `employee_payroll_cycles_payroll_cycle_id_foreign` (`payroll_cycle_id`),
  KEY `employee_payroll_cycles_user_id_foreign` (`user_id`),
  KEY `employee_payroll_cycles_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employee_payroll_cycles`
--

INSERT INTO `employee_payroll_cycles` (`id`, `company_id`, `payroll_cycle_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, '2026-01-14 06:02:05', '2026-01-14 06:02:05');

-- --------------------------------------------------------

--
-- Table structure for table `employee_salary_groups`
--

DROP TABLE IF EXISTS `employee_salary_groups`;
CREATE TABLE IF NOT EXISTS `employee_salary_groups` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `salary_group_id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `employee_salary_groups_salary_group_id_foreign` (`salary_group_id`),
  KEY `employee_salary_groups_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_shifts`
--

DROP TABLE IF EXISTS `employee_shifts`;
CREATE TABLE IF NOT EXISTS `employee_shifts` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `shift_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shift_short_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shift_type` enum('strict','flexible') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'strict',
  `flexible_total_hours` double DEFAULT NULL,
  `flexible_auto_clockout` double DEFAULT NULL,
  `flexible_half_day_hours` double DEFAULT NULL,
  `color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `office_start_time` time NOT NULL,
  `office_end_time` time NOT NULL,
  `auto_clock_out_time` int NOT NULL DEFAULT '1',
  `halfday_mark_time` time DEFAULT NULL,
  `late_mark_duration` tinyint NOT NULL,
  `clockin_in_day` tinyint NOT NULL,
  `office_open_days` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `early_clock_in` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `employee_shifts_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employee_shifts`
--

INSERT INTO `employee_shifts` (`id`, `company_id`, `shift_name`, `shift_short_code`, `shift_type`, `flexible_total_hours`, `flexible_auto_clockout`, `flexible_half_day_hours`, `color`, `office_start_time`, `office_end_time`, `auto_clock_out_time`, `halfday_mark_time`, `late_mark_duration`, `clockin_in_day`, `office_open_days`, `created_at`, `updated_at`, `early_clock_in`) VALUES
(1, 1, 'Day Off', 'DO', 'strict', NULL, NULL, NULL, '#E8EEF3', '00:00:00', '00:00:00', 1, '00:00:00', 0, 0, '', '2026-01-13 19:47:02', '2026-01-13 19:47:02', NULL),
(2, 1, 'General Shift', 'GS', 'strict', NULL, NULL, NULL, '#99C7F1', '09:00:00', '18:00:00', 1, '13:00:00', 20, 2, '[\"1\",\"2\",\"3\",\"4\",\"5\"]', '2026-01-13 19:47:02', '2026-01-13 19:47:02', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `employee_shift_change_requests`
--

DROP TABLE IF EXISTS `employee_shift_change_requests`;
CREATE TABLE IF NOT EXISTS `employee_shift_change_requests` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `shift_schedule_id` bigint UNSIGNED NOT NULL,
  `employee_shift_id` bigint UNSIGNED NOT NULL,
  `status` enum('waiting','accepted','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'waiting',
  `reason` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `employee_shift_change_requests_company_id_foreign` (`company_id`),
  KEY `employee_shift_change_requests_shift_schedule_id_foreign` (`shift_schedule_id`),
  KEY `employee_shift_change_requests_employee_shift_id_foreign` (`employee_shift_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_shift_rotations`
--

DROP TABLE IF EXISTS `employee_shift_rotations`;
CREATE TABLE IF NOT EXISTS `employee_shift_rotations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `rotation_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rotation_frequency` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `schedule_on` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rotation_date` int DEFAULT NULL,
  `color_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `override_shift` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `send_mail` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  PRIMARY KEY (`id`),
  KEY `employee_shift_rotations_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_shift_schedules`
--

DROP TABLE IF EXISTS `employee_shift_schedules`;
CREATE TABLE IF NOT EXISTS `employee_shift_schedules` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `company_id` int UNSIGNED DEFAULT NULL,
  `date` date NOT NULL,
  `employee_shift_id` bigint UNSIGNED NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `shift_start_time` datetime DEFAULT NULL,
  `shift_end_time` datetime DEFAULT NULL,
  `remarks` text COLLATE utf8mb4_unicode_ci,
  `file` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `employee_shift_schedules_user_id_foreign` (`user_id`),
  KEY `employee_shift_schedules_date_index` (`date`),
  KEY `employee_shift_schedules_employee_shift_id_foreign` (`employee_shift_id`),
  KEY `employee_shift_schedules_added_by_foreign` (`added_by`),
  KEY `employee_shift_schedules_last_updated_by_foreign` (`last_updated_by`),
  KEY `employee_shift_schedules_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_skills`
--

DROP TABLE IF EXISTS `employee_skills`;
CREATE TABLE IF NOT EXISTS `employee_skills` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `skill_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `employee_skills_company_id_foreign` (`company_id`),
  KEY `employee_skills_user_id_foreign` (`user_id`),
  KEY `employee_skills_skill_id_foreign` (`skill_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_teams`
--

DROP TABLE IF EXISTS `employee_teams`;
CREATE TABLE IF NOT EXISTS `employee_teams` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `team_id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `employee_teams_company_id_foreign` (`company_id`),
  KEY `employee_teams_team_id_foreign` (`team_id`),
  KEY `employee_teams_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_variable_salaries`
--

DROP TABLE IF EXISTS `employee_variable_salaries`;
CREATE TABLE IF NOT EXISTS `employee_variable_salaries` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `monthly_salary_id` bigint UNSIGNED NOT NULL,
  `variable_component_id` bigint UNSIGNED NOT NULL,
  `variable_value` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `employee_variable_salaries_monthly_salary_id_foreign` (`monthly_salary_id`),
  KEY `employee_variable_salaries_variable_component_id_foreign` (`variable_component_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `estimates`
--

DROP TABLE IF EXISTS `estimates`;
CREATE TABLE IF NOT EXISTS `estimates` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `client_id` int UNSIGNED NOT NULL,
  `estimate_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `original_estimate_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `valid_till` date NOT NULL,
  `sub_total` double(16,2) NOT NULL,
  `discount` double NOT NULL DEFAULT '0',
  `discount_type` enum('percent','fixed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'percent',
  `total` double(16,2) NOT NULL,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `status` enum('declined','accepted','waiting','sent','draft','canceled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'waiting',
  `note` mediumtext COLLATE utf8mb4_unicode_ci,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `send_status` tinyint(1) NOT NULL DEFAULT '1',
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `hash` text COLLATE utf8mb4_unicode_ci,
  `calculate_tax` enum('after_discount','before_discount') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'after_discount',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `last_viewed` timestamp NULL DEFAULT NULL,
  `ip_address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estimate_request_id` bigint UNSIGNED DEFAULT NULL,
  `project_id` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `estimates_estimate_number_company_id_unique` (`estimate_number`,`company_id`),
  KEY `estimates_company_id_foreign` (`company_id`),
  KEY `estimates_client_id_foreign` (`client_id`),
  KEY `estimates_currency_id_foreign` (`currency_id`),
  KEY `estimates_added_by_foreign` (`added_by`),
  KEY `estimates_last_updated_by_foreign` (`last_updated_by`),
  KEY `estimates_estimate_request_id_foreign` (`estimate_request_id`),
  KEY `estimates_project_id_foreign` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `estimate_items`
--

DROP TABLE IF EXISTS `estimate_items`;
CREATE TABLE IF NOT EXISTS `estimate_items` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `estimate_id` int UNSIGNED NOT NULL,
  `item_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item_summary` text COLLATE utf8mb4_unicode_ci,
  `type` enum('item','discount','tax') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'item',
  `quantity` double(16,2) NOT NULL,
  `unit_price` double(16,2) NOT NULL,
  `amount` double(16,2) NOT NULL,
  `taxes` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hsn_sac_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `unit_id` bigint UNSIGNED DEFAULT NULL,
  `product_id` int UNSIGNED DEFAULT NULL,
  `field_order` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `estimate_items_estimate_id_foreign` (`estimate_id`),
  KEY `estimate_items_unit_id_foreign` (`unit_id`),
  KEY `estimate_items_product_id_foreign` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `estimate_item_images`
--

DROP TABLE IF EXISTS `estimate_item_images`;
CREATE TABLE IF NOT EXISTS `estimate_item_images` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `estimate_item_id` int UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `estimate_item_images_estimate_item_id_foreign` (`estimate_item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `estimate_requests`
--

DROP TABLE IF EXISTS `estimate_requests`;
CREATE TABLE IF NOT EXISTS `estimate_requests` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `original_request_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estimate_request_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `client_id` int UNSIGNED NOT NULL,
  `company_id` int UNSIGNED DEFAULT NULL,
  `estimate_id` int UNSIGNED DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `estimated_budget` double(16,2) NOT NULL,
  `project_id` int UNSIGNED DEFAULT NULL,
  `early_requirement` text COLLATE utf8mb4_unicode_ci,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `status` enum('pending','rejected','accepted','in process') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `reason` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `estimate_requests_client_id_foreign` (`client_id`),
  KEY `estimate_requests_company_id_foreign` (`company_id`),
  KEY `estimate_requests_estimate_id_foreign` (`estimate_id`),
  KEY `estimate_requests_project_id_foreign` (`project_id`),
  KEY `estimate_requests_currency_id_foreign` (`currency_id`),
  KEY `estimate_requests_added_by_foreign` (`added_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `estimate_templates`
--

DROP TABLE IF EXISTS `estimate_templates`;
CREATE TABLE IF NOT EXISTS `estimate_templates` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sub_total` double NOT NULL,
  `total` double NOT NULL,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `discount_type` enum('percent','fixed') COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount` double NOT NULL,
  `invoice_convert` tinyint(1) NOT NULL DEFAULT '0',
  `status` enum('declined','accepted','waiting') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'waiting',
  `note` mediumtext COLLATE utf8mb4_unicode_ci,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `calculate_tax` enum('after_discount','before_discount') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'after_discount',
  `client_comment` text COLLATE utf8mb4_unicode_ci,
  `signature_approval` tinyint(1) NOT NULL DEFAULT '1',
  `hash` text COLLATE utf8mb4_unicode_ci,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `estimate_templates_company_id_foreign` (`company_id`),
  KEY `estimate_templates_currency_id_foreign` (`currency_id`),
  KEY `estimate_templates_added_by_foreign` (`added_by`),
  KEY `estimate_templates_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `estimate_template_items`
--

DROP TABLE IF EXISTS `estimate_template_items`;
CREATE TABLE IF NOT EXISTS `estimate_template_items` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `estimate_template_id` bigint UNSIGNED NOT NULL,
  `hsn_sac_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('item','discount','tax') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'item',
  `quantity` double NOT NULL,
  `unit_price` double NOT NULL,
  `amount` double NOT NULL,
  `item_summary` text COLLATE utf8mb4_unicode_ci,
  `taxes` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `unit_id` bigint UNSIGNED DEFAULT NULL,
  `product_id` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `estimate_template_items_company_id_foreign` (`company_id`),
  KEY `estimate_template_items_estimate_template_id_foreign` (`estimate_template_id`),
  KEY `estimate_template_items_unit_id_foreign` (`unit_id`),
  KEY `estimate_template_items_product_id_foreign` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `estimate_template_item_images`
--

DROP TABLE IF EXISTS `estimate_template_item_images`;
CREATE TABLE IF NOT EXISTS `estimate_template_item_images` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `estimate_template_item_id` int UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `estimate_template_item_images_company_id_foreign` (`company_id`),
  KEY `estimate_template_item_images_estimate_template_item_id_foreign` (`estimate_template_item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

DROP TABLE IF EXISTS `events`;
CREATE TABLE IF NOT EXISTS `events` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `parent_id` int UNSIGNED DEFAULT NULL,
  `company_id` int UNSIGNED DEFAULT NULL,
  `event_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label_color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `where` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date_time` datetime NOT NULL,
  `end_date_time` datetime NOT NULL,
  `host` int UNSIGNED DEFAULT NULL,
  `status` enum('pending','completed','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `note` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `repeat` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `repeat_every` int DEFAULT NULL,
  `repeat_cycles` int DEFAULT NULL,
  `repeat_type` enum('day','week','month','year') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'day',
  `send_reminder` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `remind_time` int DEFAULT NULL,
  `remind_type` enum('day','hour','minute') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'day',
  `event_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `event_id` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `departments` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `events_company_id_foreign` (`company_id`),
  KEY `events_added_by_foreign` (`added_by`),
  KEY `events_last_updated_by_foreign` (`last_updated_by`),
  KEY `events_parent_id_foreign` (`parent_id`),
  KEY `events_host_foreign` (`host`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `event_attendees`
--

DROP TABLE IF EXISTS `event_attendees`;
CREATE TABLE IF NOT EXISTS `event_attendees` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `event_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `event_attendees_company_id_foreign` (`company_id`),
  KEY `event_attendees_user_id_foreign` (`user_id`),
  KEY `event_attendees_event_id_foreign` (`event_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `event_files`
--

DROP TABLE IF EXISTS `event_files`;
CREATE TABLE IF NOT EXISTS `event_files` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `event_id` int UNSIGNED NOT NULL,
  `filename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hashname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `event_files_company_id_foreign` (`company_id`),
  KEY `event_files_event_id_foreign` (`event_id`),
  KEY `event_files_added_by_foreign` (`added_by`),
  KEY `event_files_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

DROP TABLE IF EXISTS `expenses`;
CREATE TABLE IF NOT EXISTS `expenses` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `item_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `purchase_date` date NOT NULL,
  `purchase_from` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` double DEFAULT NULL,
  `currency_id` int UNSIGNED NOT NULL,
  `default_currency_id` int UNSIGNED DEFAULT NULL,
  `exchange_rate` double DEFAULT NULL,
  `project_id` int UNSIGNED DEFAULT NULL,
  `bill` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `status` enum('pending','approved','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `can_claim` tinyint(1) NOT NULL DEFAULT '1',
  `category_id` bigint UNSIGNED DEFAULT NULL,
  `expenses_recurring_id` bigint UNSIGNED DEFAULT NULL,
  `created_by` int UNSIGNED DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `approver_id` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `bank_account_id` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `expenses_company_id_foreign` (`company_id`),
  KEY `expenses_currency_id_foreign` (`currency_id`),
  KEY `expenses_user_id_foreign` (`user_id`),
  KEY `expenses_category_id_foreign` (`category_id`),
  KEY `expenses_expenses_recurring_id_foreign` (`expenses_recurring_id`),
  KEY `expenses_created_by_foreign` (`created_by`),
  KEY `expenses_added_by_foreign` (`added_by`),
  KEY `expenses_last_updated_by_foreign` (`last_updated_by`),
  KEY `expenses_approver_id_foreign` (`approver_id`),
  KEY `expenses_bank_account_id_foreign` (`bank_account_id`),
  KEY `expenses_default_currency_id_foreign` (`default_currency_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expenses_category`
--

DROP TABLE IF EXISTS `expenses_category`;
CREATE TABLE IF NOT EXISTS `expenses_category` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `category_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `expenses_category_company_id_foreign` (`company_id`),
  KEY `expenses_category_added_by_foreign` (`added_by`),
  KEY `expenses_category_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expenses_category_roles`
--

DROP TABLE IF EXISTS `expenses_category_roles`;
CREATE TABLE IF NOT EXISTS `expenses_category_roles` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `expenses_category_id` bigint UNSIGNED DEFAULT NULL,
  `role_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `expenses_category_roles_company_id_foreign` (`company_id`),
  KEY `expenses_category_roles_expenses_category_id_foreign` (`expenses_category_id`),
  KEY `expenses_category_roles_role_id_foreign` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expenses_recurring`
--

DROP TABLE IF EXISTS `expenses_recurring`;
CREATE TABLE IF NOT EXISTS `expenses_recurring` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `category_id` bigint UNSIGNED DEFAULT NULL,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `project_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `created_by` int UNSIGNED DEFAULT NULL,
  `item_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `day_of_month` int DEFAULT '1',
  `day_of_week` int DEFAULT '1',
  `payment_method` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rotation` enum('monthly','weekly','bi-weekly','quarterly','half-yearly','annually','daily') COLLATE utf8mb4_unicode_ci NOT NULL,
  `billing_cycle` int DEFAULT NULL,
  `issue_date` date NOT NULL,
  `next_expense_date` date DEFAULT NULL,
  `unlimited_recurring` tinyint(1) NOT NULL DEFAULT '0',
  `price` double NOT NULL,
  `bill` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `description` text COLLATE utf8mb4_unicode_ci,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `purchase_from` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `immediate_expense` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `bank_account_id` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `expenses_recurring_company_id_foreign` (`company_id`),
  KEY `expenses_recurring_category_id_foreign` (`category_id`),
  KEY `expenses_recurring_currency_id_foreign` (`currency_id`),
  KEY `expenses_recurring_project_id_foreign` (`project_id`),
  KEY `expenses_recurring_user_id_foreign` (`user_id`),
  KEY `expenses_recurring_created_by_foreign` (`created_by`),
  KEY `expenses_recurring_added_by_foreign` (`added_by`),
  KEY `expenses_recurring_last_updated_by_foreign` (`last_updated_by`),
  KEY `expenses_recurring_bank_account_id_foreign` (`bank_account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `e_invoice_company_settings`
--

DROP TABLE IF EXISTS `e_invoice_company_settings`;
CREATE TABLE IF NOT EXISTS `e_invoice_company_settings` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `electronic_address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `electronic_address_scheme` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `e_invoice_company_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `e_invoice_company_id_scheme` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `e_invoice_company_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `e_invoice_company_settings`
--

INSERT INTO `e_invoice_company_settings` (`id`, `company_id`, `electronic_address`, `electronic_address_scheme`, `e_invoice_company_id`, `e_invoice_company_id_scheme`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, NULL, NULL, NULL, '2026-01-13 20:42:35', '2026-01-13 20:42:35');

-- --------------------------------------------------------

--
-- Table structure for table `e_invoice_settings`
--

DROP TABLE IF EXISTS `e_invoice_settings`;
CREATE TABLE IF NOT EXISTS `e_invoice_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `purchase_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supported_until` timestamp NULL DEFAULT NULL,
  `purchased_on` timestamp NULL DEFAULT NULL,
  `license_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notify_update` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `e_invoice_settings`
--

INSERT INTO `e_invoice_settings` (`id`, `purchase_code`, `supported_until`, `purchased_on`, `license_type`, `notify_update`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, NULL, NULL, 1, '2026-01-13 20:42:35', '2026-01-13 20:42:35');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `file_storage`
--

DROP TABLE IF EXISTS `file_storage`;
CREATE TABLE IF NOT EXISTS `file_storage` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `path` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` int UNSIGNED NOT NULL,
  `storage_location` enum('local','aws_s3','digitalocean','wasabi','minio') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'local',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `file_storage_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `file_storage`
--

INSERT INTO `file_storage` (`id`, `company_id`, `path`, `filename`, `type`, `size`, `storage_location`, `created_at`, `updated_at`) VALUES
(4, 1, 'favicon', '390ebba127687a847f0cb86092bba16a.png', 'image/png', 16148, 'local', '2026-01-14 10:09:58', '2026-01-14 10:09:58'),
(10, 1, 'app-logo', 'c3b5e36b3c5ed3bd6a9dc4888c6caba1.png', 'image/png', 16148, 'local', '2026-01-14 12:14:17', '2026-01-14 12:14:17'),
(11, 1, 'app-logo', 'dede4d69da2a5b37bf89dd954872bae1.png', 'image/png', 16148, 'local', '2026-01-14 12:14:18', '2026-01-14 12:14:18'),
(12, 1, 'favicon', 'd762dab140e3e38c376565eb8238e3fa.png', 'image/png', 16148, 'local', '2026-01-14 12:14:18', '2026-01-14 12:14:18'),
(13, 1, 'login-background', '25de5dacc5f104f4c00a1ec2bfa9f305.png', 'image/png', 16148, 'local', '2026-01-14 12:14:18', '2026-01-14 12:14:18'),
(14, 1, 'front-pages', '6035dbb0de4bef188b4c53ff6198b423.png', 'image/png', 138245, 'local', '2026-01-14 13:04:19', '2026-01-14 13:04:19'),
(15, 1, 'products', 'b9ddaa3f3375e581fbeb45ffc4bd568e.png', 'image/png', 138245, 'local', '2026-01-14 20:16:02', '2026-01-14 20:16:02');

-- --------------------------------------------------------

--
-- Table structure for table `file_storage_settings`
--

DROP TABLE IF EXISTS `file_storage_settings`;
CREATE TABLE IF NOT EXISTS `file_storage_settings` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `filesystem` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `auth_keys` text COLLATE utf8mb4_unicode_ci,
  `status` enum('enabled','disabled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'disabled',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `file_storage_settings`
--

INSERT INTO `file_storage_settings` (`id`, `filesystem`, `auth_keys`, `status`, `created_at`, `updated_at`) VALUES
(1, 'local', NULL, 'enabled', '2026-01-13 19:46:49', '2026-01-13 19:46:49');

-- --------------------------------------------------------

--
-- Table structure for table `flags`
--

DROP TABLE IF EXISTS `flags`;
CREATE TABLE IF NOT EXISTS `flags` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `capital` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `continent` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=267 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `flags`
--

INSERT INTO `flags` (`id`, `capital`, `code`, `continent`, `name`) VALUES
(1, 'Kabul', 'af', 'Asia', 'Afghanistan'),
(2, 'Mariehamn', 'ax', 'Europe', 'Aland Islands'),
(3, 'Tirana', 'al', 'Europe', 'Albania'),
(4, 'Algiers', 'dz', 'Africa', 'Algeria'),
(5, 'Pago Pago', 'as', 'Oceania', 'American Samoa'),
(6, 'Andorra la Vella', 'ad', 'Europe', 'Andorra'),
(7, 'Luanda', 'ao', 'Africa', 'Angola'),
(8, 'The Valley', 'ai', 'North America', 'Anguilla'),
(9, '', 'aq', '', 'Antarctica'),
(10, 'St. John\'s', 'ag', 'North America', 'Antigua and Barbuda'),
(11, 'Buenos Aires', 'ar', 'South America', 'Argentina'),
(12, 'Yerevan', 'am', 'Asia', 'Armenia'),
(13, 'Oranjestad', 'aw', 'South America', 'Aruba'),
(14, 'Georgetown', 'ac', 'Africa', 'Ascension Island'),
(15, 'Canberra', 'au', 'Oceania', 'Australia'),
(16, 'Vienna', 'at', 'Europe', 'Austria'),
(17, 'Baku', 'az', 'Asia', 'Azerbaijan'),
(18, 'Nassau', 'bs', 'North America', 'Bahamas'),
(19, 'Manama', 'bh', 'Asia', 'Bahrain'),
(20, 'Dhaka', 'bd', 'Asia', 'Bangladesh'),
(21, 'Bridgetown', 'bb', 'North America', 'Barbados'),
(22, 'Minsk', 'by', 'Europe', 'Belarus'),
(23, 'Brussels', 'be', 'Europe', 'Belgium'),
(24, 'Belmopan', 'bz', 'North America', 'Belize'),
(25, 'Porto-Novo', 'bj', 'Africa', 'Benin'),
(26, 'Hamilton', 'bm', 'North America', 'Bermuda'),
(27, 'Thimphu', 'bt', 'Asia', 'Bhutan'),
(28, 'Sucre', 'bo', 'South America', 'Bolivia'),
(29, 'Kralendijk', 'bq', 'South America', 'Bonaire, Sint Eustatius and Saba'),
(30, 'Sarajevo', 'ba', 'Europe', 'Bosnia and Herzegovina'),
(31, 'Gaborone', 'bw', 'Africa', 'Botswana'),
(32, '', 'bv', '', 'Bouvet Island'),
(33, 'Brasília', 'br', 'South America', 'Brazil'),
(34, 'Diego Garcia', 'io', 'Asia', 'British Indian Ocean Territory'),
(35, 'Bandar Seri Begawan', 'bn', 'Asia', 'Brunei Darussalam'),
(36, 'Sofia', 'bg', 'Europe', 'Bulgaria'),
(37, 'Ouagadougou', 'bf', 'Africa', 'Burkina Faso'),
(38, 'Bujumbura', 'bi', 'Africa', 'Burundi'),
(39, 'Praia', 'cv', 'Africa', 'Cabo Verde'),
(40, 'Phnom Penh', 'kh', 'Asia', 'Cambodia'),
(41, 'Yaoundé', 'cm', 'Africa', 'Cameroon'),
(42, 'Ottawa', 'ca', 'North America', 'Canada'),
(43, '', 'ic', '', 'Canary Islands'),
(44, '', 'es-ct', '', 'Catalonia'),
(45, 'George Town', 'ky', 'North America', 'Cayman Islands'),
(46, 'Bangui', 'cf', 'Africa', 'Central African Republic'),
(47, '', 'cefta', '', 'Central European Free Trade Agreement'),
(48, '', 'ea', '', 'Ceuta & Melilla'),
(49, 'N\'Djamena', 'td', 'Africa', 'Chad'),
(50, 'Santiago', 'cl', 'South America', 'Chile'),
(51, 'Beijing', 'cn', 'Asia', 'China'),
(52, 'Flying Fish Cove', 'cx', 'Asia', 'Christmas Island'),
(53, '', 'cp', '', 'Clipperton Island'),
(54, 'West Island', 'cc', 'Asia', 'Cocos (Keeling) Islands'),
(55, 'Bogotá', 'co', 'South America', 'Colombia'),
(56, 'Moroni', 'km', 'Africa', 'Comoros'),
(57, 'Avarua', 'ck', 'Oceania', 'Cook Islands'),
(58, 'San José', 'cr', 'North America', 'Costa Rica'),
(59, 'Zagreb', 'hr', 'Europe', 'Croatia'),
(60, 'Havana', 'cu', 'North America', 'Cuba'),
(61, 'Willemstad', 'cw', 'South America', 'Curaçao'),
(62, 'Nicosia', 'cy', 'Europe', 'Cyprus'),
(63, 'Prague', 'cz', 'Europe', 'Czech Republic'),
(64, 'Yamoussoukro', 'ci', 'Africa', 'Côte d\'Ivoire'),
(65, 'Kinshasa', 'cd', 'Africa', 'Democratic Republic of the Congo'),
(66, 'Copenhagen', 'dk', 'Europe', 'Denmark'),
(67, '', 'dg', '', 'Diego Garcia'),
(68, 'Djibouti', 'dj', 'Africa', 'Djibouti'),
(69, 'Roseau', 'dm', 'North America', 'Dominica'),
(70, 'Santo Domingo', 'do', 'North America', 'Dominican Republic'),
(71, 'Quito', 'ec', 'South America', 'Ecuador'),
(72, 'Cairo', 'eg', 'Africa', 'Egypt'),
(73, 'San Salvador', 'sv', 'North America', 'El Salvador'),
(74, 'London', 'gb-eng', 'Europe', 'England'),
(75, 'Malabo', 'gq', 'Africa', 'Equatorial Guinea'),
(76, 'Asmara', 'er', 'Africa', 'Eritrea'),
(77, 'Tallinn', 'ee', 'Europe', 'Estonia'),
(78, 'Lobamba, Mbabane', 'sz', 'Africa', 'Eswatini'),
(79, 'Addis Ababa', 'et', 'Africa', 'Ethiopia'),
(80, '', 'eu', '', 'Europe'),
(81, 'Stanley', 'fk', 'South America', 'Falkland Islands'),
(82, 'Tórshavn', 'fo', 'Europe', 'Faroe Islands'),
(83, 'Palikir', 'fm', 'Oceania', 'Federated States of Micronesia'),
(84, 'Suva', 'fj', 'Oceania', 'Fiji'),
(85, 'Helsinki', 'fi', 'Europe', 'Finland'),
(86, 'Paris', 'fr', 'Europe', 'France'),
(87, 'Cayenne', 'gf', 'South America', 'French Guiana'),
(88, 'Papeete', 'pf', 'Oceania', 'French Polynesia'),
(89, 'Saint-Pierre, Réunion', 'tf', 'Africa', 'French Southern Territories'),
(90, 'Libreville', 'ga', 'Africa', 'Gabon'),
(91, '', 'es-ga', '', 'Galicia'),
(92, 'Banjul', 'gm', 'Africa', 'Gambia'),
(93, 'Tbilisi', 'ge', 'Asia', 'Georgia'),
(94, 'Berlin', 'de', 'Europe', 'Germany'),
(95, 'Accra', 'gh', 'Africa', 'Ghana'),
(96, 'Gibraltar', 'gi', 'Europe', 'Gibraltar'),
(97, 'Athens', 'gr', 'Europe', 'Greece'),
(98, 'Nuuk', 'gl', 'North America', 'Greenland'),
(99, 'St. George\'s', 'gd', 'North America', 'Grenada'),
(100, 'Basse-Terre', 'gp', 'North America', 'Guadeloupe'),
(101, 'Hagåtña', 'gu', 'Oceania', 'Guam'),
(102, 'Guatemala City', 'gt', 'North America', 'Guatemala'),
(103, 'Saint Peter Port', 'gg', 'Europe', 'Guernsey'),
(104, 'Conakry', 'gn', 'Africa', 'Guinea'),
(105, 'Bissau', 'gw', 'Africa', 'Guinea-Bissau'),
(106, 'Georgetown', 'gy', 'South America', 'Guyana'),
(107, 'Port-au-Prince', 'ht', 'North America', 'Haiti'),
(108, '', 'hm', '', 'Heard Island and McDonald Islands'),
(109, 'Vatican City', 'va', 'Europe', 'Holy See'),
(110, 'Tegucigalpa', 'hn', 'North America', 'Honduras'),
(111, 'Hong Kong', 'hk', 'Asia', 'Hong Kong'),
(112, 'Budapest', 'hu', 'Europe', 'Hungary'),
(113, 'Reykjavik', 'is', 'Europe', 'Iceland'),
(114, 'New Delhi', 'in', 'Asia', 'India'),
(115, 'Jakarta', 'id', 'Asia', 'Indonesia'),
(116, 'Tehran', 'ir', 'Asia', 'Iran'),
(117, 'Baghdad', 'iq', 'Asia', 'Iraq'),
(118, 'Dublin', 'ie', 'Europe', 'Ireland'),
(119, 'Douglas', 'im', 'Europe', 'Isle of Man'),
(120, 'Jerusalem', 'il', 'Asia', 'Israel'),
(121, 'Rome', 'it', 'Europe', 'Italy'),
(122, 'Kingston', 'jm', 'North America', 'Jamaica'),
(123, 'Tokyo', 'jp', 'Asia', 'Japan'),
(124, 'Saint Helier', 'je', 'Europe', 'Jersey'),
(125, 'Amman', 'jo', 'Asia', 'Jordan'),
(126, 'Astana', 'kz', 'Asia', 'Kazakhstan'),
(127, 'Nairobi', 'ke', 'Africa', 'Kenya'),
(128, 'South Tarawa', 'ki', 'Oceania', 'Kiribati'),
(129, 'Pristina', 'xk', 'Europe', 'Kosovo'),
(130, 'Kuwait City', 'kw', 'Asia', 'Kuwait'),
(131, 'Bishkek', 'kg', 'Asia', 'Kyrgyzstan'),
(132, 'Vientiane', 'la', 'Asia', 'Laos'),
(133, 'Riga', 'lv', 'Europe', 'Latvia'),
(134, 'Beirut', 'lb', 'Asia', 'Lebanon'),
(135, 'Maseru', 'ls', 'Africa', 'Lesotho'),
(136, 'Monrovia', 'lr', 'Africa', 'Liberia'),
(137, 'Tripoli', 'ly', 'Africa', 'Libya'),
(138, 'Vaduz', 'li', 'Europe', 'Liechtenstein'),
(139, 'Vilnius', 'lt', 'Europe', 'Lithuania'),
(140, 'Luxembourg City', 'lu', 'Europe', 'Luxembourg'),
(141, 'Macau', 'mo', 'Asia', 'Macau'),
(142, 'Antananarivo', 'mg', 'Africa', 'Madagascar'),
(143, 'Lilongwe', 'mw', 'Africa', 'Malawi'),
(144, 'Kuala Lumpur', 'my', 'Asia', 'Malaysia'),
(145, 'Malé', 'mv', 'Asia', 'Maldives'),
(146, 'Bamako', 'ml', 'Africa', 'Mali'),
(147, 'Valletta', 'mt', 'Europe', 'Malta'),
(148, 'Majuro', 'mh', 'Oceania', 'Marshall Islands'),
(149, 'Fort-de-France', 'mq', 'North America', 'Martinique'),
(150, 'Nouakchott', 'mr', 'Africa', 'Mauritania'),
(151, 'Port Louis', 'mu', 'Africa', 'Mauritius'),
(152, 'Mamoudzou', 'yt', 'Africa', 'Mayotte'),
(153, 'Mexico City', 'mx', 'North America', 'Mexico'),
(154, 'Chișinău', 'md', 'Europe', 'Moldova'),
(155, 'Monaco', 'mc', 'Europe', 'Monaco'),
(156, 'Ulaanbaatar', 'mn', 'Asia', 'Mongolia'),
(157, 'Podgorica', 'me', 'Europe', 'Montenegro'),
(158, 'Little Bay, Brades, Plymouth', 'ms', 'North America', 'Montserrat'),
(159, 'Rabat', 'ma', 'Africa', 'Morocco'),
(160, 'Maputo', 'mz', 'Africa', 'Mozambique'),
(161, 'Naypyidaw', 'mm', 'Asia', 'Myanmar'),
(162, 'Windhoek', 'na', 'Africa', 'Namibia'),
(163, 'Yaren District', 'nr', 'Oceania', 'Nauru'),
(164, 'Kathmandu', 'np', 'Asia', 'Nepal'),
(165, 'Amsterdam', 'nl', 'Europe', 'Netherlands'),
(166, 'Nouméa', 'nc', 'Oceania', 'New Caledonia'),
(167, 'Wellington', 'nz', 'Oceania', 'New Zealand'),
(168, 'Managua', 'ni', 'North America', 'Nicaragua'),
(169, 'Niamey', 'ne', 'Africa', 'Niger'),
(170, 'Abuja', 'ng', 'Africa', 'Nigeria'),
(171, 'Alofi', 'nu', 'Oceania', 'Niue'),
(172, 'Kingston', 'nf', 'Oceania', 'Norfolk Island'),
(173, 'Pyongyang', 'kp', 'Asia', 'North Korea'),
(174, 'Skopje', 'mk', 'Europe', 'North Macedonia'),
(175, 'Belfast', 'gb-nir', 'Europe', 'Northern Ireland'),
(176, 'Saipan', 'mp', 'Oceania', 'Northern Mariana Islands'),
(177, 'Oslo', 'no', 'Europe', 'Norway'),
(178, 'Muscat', 'om', 'Asia', 'Oman'),
(179, 'Islamabad', 'pk', 'Asia', 'Pakistan'),
(180, 'Ngerulmud', 'pw', 'Oceania', 'Palau'),
(181, 'Panama City', 'pa', 'North America', 'Panama'),
(182, 'Port Moresby', 'pg', 'Oceania', 'Papua New Guinea'),
(183, 'Asunción', 'py', 'South America', 'Paraguay'),
(184, 'Lima', 'pe', 'South America', 'Peru'),
(185, 'Manila', 'ph', 'Asia', 'Philippines'),
(186, 'Adamstown', 'pn', 'Oceania', 'Pitcairn'),
(187, 'Warsaw', 'pl', 'Europe', 'Poland'),
(188, 'Lisbon', 'pt', 'Europe', 'Portugal'),
(189, 'San Juan', 'pr', 'North America', 'Puerto Rico'),
(190, 'Doha', 'qa', 'Asia', 'Qatar'),
(191, 'Brazzaville', 'cg', 'Africa', 'Republic of the Congo'),
(192, 'Bucharest', 'ro', 'Europe', 'Romania'),
(193, 'Moscow', 'ru', 'Europe', 'Russia'),
(194, 'Kigali', 'rw', 'Africa', 'Rwanda'),
(195, 'Saint-Denis', 're', 'Africa', 'Réunion'),
(196, 'Gustavia', 'bl', 'North America', 'Saint Barthélemy'),
(197, 'Jamestown', 'sh', 'Africa', 'Saint Helena, Ascension and Tristan da Cunha'),
(198, 'Basseterre', 'kn', 'North America', 'Saint Kitts and Nevis'),
(199, 'Castries', 'lc', 'North America', 'Saint Lucia'),
(200, 'Marigot', 'mf', 'North America', 'Saint Martin'),
(201, 'Saint-Pierre', 'pm', 'North America', 'Saint Pierre and Miquelon'),
(202, 'Kingstown', 'vc', 'North America', 'Saint Vincent and the Grenadines'),
(203, 'Apia', 'ws', 'Oceania', 'Samoa'),
(204, 'San Marino', 'sm', 'Europe', 'San Marino'),
(205, 'São Tomé', 'st', 'Africa', 'Sao Tome and Principe'),
(206, 'Riyadh', 'sa', 'Asia', 'Saudi Arabia'),
(207, 'Edinburgh', 'gb-sct', 'Europe', 'Scotland'),
(208, 'Dakar', 'sn', 'Africa', 'Senegal'),
(209, 'Belgrade', 'rs', 'Europe', 'Serbia'),
(210, 'Victoria', 'sc', 'Africa', 'Seychelles'),
(211, 'Freetown', 'sl', 'Africa', 'Sierra Leone'),
(212, 'Singapore', 'sg', 'Asia', 'Singapore'),
(213, 'Philipsburg', 'sx', 'North America', 'Sint Maarten'),
(214, 'Bratislava', 'sk', 'Europe', 'Slovakia'),
(215, 'Ljubljana', 'si', 'Europe', 'Slovenia'),
(216, 'Honiara', 'sb', 'Oceania', 'Solomon Islands'),
(217, 'Mogadishu', 'so', 'Africa', 'Somalia'),
(218, 'Pretoria', 'za', 'Africa', 'South Africa'),
(219, 'King Edward Point', 'gs', 'Antarctica', 'South Georgia and the South Sandwich Islands'),
(220, 'Seoul', 'kr', 'Asia', 'South Korea'),
(221, 'Juba', 'ss', 'Africa', 'South Sudan'),
(222, 'Madrid', 'es', 'Europe', 'Spain'),
(223, 'Sri Jayawardenepura Kotte, Colombo', 'lk', 'Asia', 'Sri Lanka'),
(224, 'Ramallah', 'ps', 'Asia', 'State of Palestine'),
(225, 'Khartoum', 'sd', 'Africa', 'Sudan'),
(226, 'Paramaribo', 'sr', 'South America', 'Suriname'),
(227, 'Longyearbyen', 'sj', 'Europe', 'Svalbard and Jan Mayen'),
(228, 'Stockholm', 'se', 'Europe', 'Sweden'),
(229, 'Bern', 'ch', 'Europe', 'Switzerland'),
(230, 'Damascus', 'sy', 'Asia', 'Syria'),
(231, 'Taipei', 'tw', 'Asia', 'Taiwan'),
(232, 'Dushanbe', 'tj', 'Asia', 'Tajikistan'),
(233, 'Dodoma', 'tz', 'Africa', 'Tanzania'),
(234, 'Bangkok', 'th', 'Asia', 'Thailand'),
(235, 'Dili', 'tl', 'Asia', 'Timor-Leste'),
(236, 'Lomé', 'tg', 'Africa', 'Togo'),
(237, 'Nukunonu, Atafu,Tokelau', 'tk', 'Oceania', 'Tokelau'),
(238, 'Nukuʻalofa', 'to', 'Oceania', 'Tonga'),
(239, 'Port of Spain', 'tt', 'South America', 'Trinidad and Tobago'),
(240, '', 'ta', '', 'Tristan da Cunha'),
(241, 'Tunis', 'tn', 'Africa', 'Tunisia'),
(242, 'Ankara', 'tr', 'Asia', 'Turkey'),
(243, 'Ashgabat', 'tm', 'Asia', 'Turkmenistan'),
(244, 'Cockburn Town', 'tc', 'North America', 'Turks and Caicos Islands'),
(245, 'Funafuti', 'tv', 'Oceania', 'Tuvalu'),
(246, 'Kampala', 'ug', 'Africa', 'Uganda'),
(247, 'Kiev', 'ua', 'Europe', 'Ukraine'),
(248, 'Abu Dhabi', 'ae', 'Asia', 'United Arab Emirates'),
(249, 'London', 'gb', 'Europe', 'United Kingdom'),
(250, '', 'un', '', 'United Nations'),
(251, 'Washington, D.C.', 'um', 'North America', 'United States Minor Outlying Islands'),
(252, 'Washington, D.C.', 'us', 'North America', 'United States of America'),
(253, '', 'xx', '', 'Unknown'),
(254, 'Montevideo', 'uy', 'South America', 'Uruguay'),
(255, 'Tashkent', 'uz', 'Asia', 'Uzbekistan'),
(256, 'Port Vila', 'vu', 'Oceania', 'Vanuatu'),
(257, 'Caracas', 've', 'South America', 'Venezuela'),
(258, 'Hanoi', 'vn', 'Asia', 'Vietnam'),
(259, 'Road Town', 'vg', 'North America', 'Virgin Islands (British)'),
(260, 'Charlotte Amalie', 'vi', 'North America', 'Virgin Islands (U.S.)'),
(261, 'Cardiff', 'gb-wls', 'Europe', 'Wales'),
(262, 'Mata-Utu', 'wf', 'Oceania', 'Wallis and Futuna'),
(263, 'Laayoune', 'eh', 'Africa', 'Western Sahara'),
(264, 'Sana\'a', 'ye', 'Asia', 'Yemen'),
(265, 'Lusaka', 'zm', 'Africa', 'Zambia'),
(266, 'Harare', 'zw', 'Africa', 'Zimbabwe');

-- --------------------------------------------------------

--
-- Table structure for table `front_custom_pages`
--

DROP TABLE IF EXISTS `front_custom_pages`;
CREATE TABLE IF NOT EXISTS `front_custom_pages` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  `seo_title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_description` text COLLATE utf8mb4_unicode_ci,
  `header_image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `video_embed` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `template` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `front_custom_pages_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `front_custom_pages`
--

INSERT INTO `front_custom_pages` (`id`, `title`, `slug`, `content`, `seo_title`, `seo_description`, `header_image`, `video_embed`, `template`, `status`, `created_at`, `updated_at`) VALUES
(1, 'WOLI', 'woli', 'WOLINET IS TECH COMPANY SPECIALLING AT SOFTWARE DEVELOPMENT&nbsp;', 'woli', 'wolinet', '6035dbb0de4bef188b4c53ff6198b423.png', NULL, 'right-sidebar', 1, '2026-01-14 13:04:19', '2026-01-14 13:04:19');

-- --------------------------------------------------------

--
-- Table structure for table `gantt_links`
--

DROP TABLE IF EXISTS `gantt_links`;
CREATE TABLE IF NOT EXISTS `gantt_links` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `project_id` int UNSIGNED DEFAULT NULL,
  `source` int UNSIGNED NOT NULL,
  `target` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `gantt_links_project_id_foreign` (`project_id`),
  KEY `gantt_links_source_foreign` (`source`),
  KEY `gantt_links_target_foreign` (`target`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gdpr_settings`
--

DROP TABLE IF EXISTS `gdpr_settings`;
CREATE TABLE IF NOT EXISTS `gdpr_settings` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `enable_gdpr` tinyint(1) NOT NULL DEFAULT '0',
  `show_customer_area` tinyint(1) NOT NULL DEFAULT '0',
  `show_customer_footer` tinyint(1) NOT NULL DEFAULT '0',
  `top_information_block` longtext COLLATE utf8mb4_unicode_ci,
  `enable_export` tinyint(1) NOT NULL DEFAULT '0',
  `data_removal` tinyint(1) NOT NULL DEFAULT '0',
  `lead_removal_public_form` tinyint(1) NOT NULL DEFAULT '0',
  `terms_customer_footer` tinyint(1) NOT NULL DEFAULT '0',
  `terms` longtext COLLATE utf8mb4_unicode_ci,
  `policy` longtext COLLATE utf8mb4_unicode_ci,
  `public_lead_edit` tinyint(1) NOT NULL DEFAULT '0',
  `consent_customer` tinyint(1) NOT NULL DEFAULT '0',
  `consent_leads` tinyint(1) NOT NULL DEFAULT '0',
  `consent_block` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gdpr_settings`
--

INSERT INTO `gdpr_settings` (`id`, `enable_gdpr`, `show_customer_area`, `show_customer_footer`, `top_information_block`, `enable_export`, `data_removal`, `lead_removal_public_form`, `terms_customer_footer`, `terms`, `policy`, `public_lead_edit`, `consent_customer`, `consent_leads`, `consent_block`, `created_at`, `updated_at`) VALUES
(1, 1, 0, 0, NULL, 0, 0, 0, 0, NULL, NULL, 0, 0, 0, NULL, '2026-01-13 19:46:49', '2026-01-15 09:52:52');

-- --------------------------------------------------------

--
-- Table structure for table `global_settings`
--

DROP TABLE IF EXISTS `global_settings`;
CREATE TABLE IF NOT EXISTS `global_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `global_app_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `light_logo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `login_background` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo_background_color` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `header_color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#1D82F5',
  `sidebar_logo_style` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT 'square',
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en',
  `hash` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purchase_code` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supported_until` timestamp NULL DEFAULT NULL,
  `purchased_on` timestamp NULL DEFAULT NULL,
  `last_license_verified_at` timestamp NULL DEFAULT NULL,
  `google_recaptcha_status` enum('active','deactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'deactive',
  `google_recaptcha_v2_status` enum('active','deactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'deactive',
  `google_recaptcha_v2_site_key` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `google_recaptcha_v2_secret_key` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `google_recaptcha_v3_status` enum('active','deactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'deactive',
  `google_recaptcha_v3_site_key` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `google_recaptcha_v3_secret_key` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `app_debug` tinyint(1) NOT NULL DEFAULT '0',
  `currency_converter_key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency_key_version` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'free',
  `dedicated_subdomain` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_format` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'd-m-Y',
  `time_format` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'h:i a',
  `moment_format` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DD-MM-YYYY',
  `timezone` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Asia/Kolkata',
  `rtl` tinyint(1) NOT NULL DEFAULT '0',
  `license_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hide_cron_message` tinyint(1) NOT NULL DEFAULT '0',
  `system_update` tinyint(1) NOT NULL DEFAULT '1',
  `show_review_modal` tinyint(1) NOT NULL DEFAULT '1',
  `last_cron_run` timestamp NULL DEFAULT NULL,
  `favicon` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auth_theme` enum('dark','light') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'light',
  `auth_theme_text` enum('dark','light') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'dark',
  `session_driver` enum('file','database') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'file',
  `allowed_file_types` text COLLATE utf8mb4_unicode_ci,
  `allowed_file_size` int NOT NULL DEFAULT '10',
  `allow_max_no_of_files` int NOT NULL DEFAULT '10',
  `datatable_row_limit` int NOT NULL DEFAULT '10',
  `show_update_popup` tinyint(1) NOT NULL DEFAULT '1',
  `terms_link` text COLLATE utf8mb4_unicode_ci,
  `sign_up_terms` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `google_map_key` text COLLATE utf8mb4_unicode_ci,
  `google_calendar_status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'inactive',
  `google_client_id` text COLLATE utf8mb4_unicode_ci,
  `google_client_secret` text COLLATE utf8mb4_unicode_ci,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `global_settings`
--

INSERT INTO `global_settings` (`id`, `global_app_name`, `logo`, `light_logo`, `login_background`, `logo_background_color`, `header_color`, `sidebar_logo_style`, `locale`, `hash`, `purchase_code`, `supported_until`, `purchased_on`, `last_license_verified_at`, `google_recaptcha_status`, `google_recaptcha_v2_status`, `google_recaptcha_v2_site_key`, `google_recaptcha_v2_secret_key`, `google_recaptcha_v3_status`, `google_recaptcha_v3_site_key`, `google_recaptcha_v3_secret_key`, `app_debug`, `currency_converter_key`, `currency_key_version`, `dedicated_subdomain`, `date_format`, `time_format`, `moment_format`, `timezone`, `rtl`, `license_type`, `hide_cron_message`, `system_update`, `show_review_modal`, `last_cron_run`, `favicon`, `auth_theme`, `auth_theme_text`, `session_driver`, `allowed_file_types`, `allowed_file_size`, `allow_max_no_of_files`, `datatable_row_limit`, `show_update_popup`, `terms_link`, `sign_up_terms`, `created_at`, `updated_at`, `google_map_key`, `google_calendar_status`, `google_client_id`, `google_client_secret`, `email`) VALUES
(1, 'NLC', 'c3b5e36b3c5ed3bd6a9dc4888c6caba1.png', 'dede4d69da2a5b37bf89dd954872bae1.png', '25de5dacc5f104f4c00a1ec2bfa9f305.png', '#2763B0', '#1D82F5', 'full', 'en', '542b0f155aecbd188818162c236814f3', NULL, NULL, NULL, NULL, 'deactive', 'deactive', NULL, NULL, 'deactive', NULL, NULL, 0, '', 'free', NULL, 'd-m-Y', 'h:i a', 'DD-MM-YYYY', 'Africa/Dar_es_Salaam', 0, NULL, 0, 1, 1, NULL, 'd762dab140e3e38c376565eb8238e3fa.png', 'light', 'dark', 'file', 'image/*,application/vnd.ms-excel,application/vnd.openxmlformats-officedocument.wordprocessingml.document,application/docx,application/pdf,text/plain,application/msword,application/vnd.openxmlformats-officedocument.spreadsheetml.sheet,application/zip,application/x-zip-compressed,application/x-compressed,multipart/x-zip,.xlsx,video/x-flv,video/mp4,application/x-mpegURL,video/MP2T,video/3gpp,video/quicktime,video/x-msvideo,video/x-ms-wmv,application/sla,.stl', 100, 10, 10, 1, 'https://wolinet/terms', 'yes', '2026-01-13 19:46:53', '2026-01-15 05:16:46', NULL, 'inactive', NULL, NULL, 'info@wolinet.com');

-- --------------------------------------------------------

--
-- Table structure for table `google_calendar_modules`
--

DROP TABLE IF EXISTS `google_calendar_modules`;
CREATE TABLE IF NOT EXISTS `google_calendar_modules` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `lead_status` tinyint(1) NOT NULL DEFAULT '0',
  `leave_status` tinyint(1) NOT NULL DEFAULT '0',
  `invoice_status` tinyint(1) NOT NULL DEFAULT '0',
  `contract_status` tinyint(1) NOT NULL DEFAULT '0',
  `task_status` tinyint(1) NOT NULL DEFAULT '0',
  `event_status` tinyint(1) NOT NULL DEFAULT '0',
  `holiday_status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `google_calendar_modules_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `google_calendar_modules`
--

INSERT INTO `google_calendar_modules` (`id`, `company_id`, `lead_status`, `leave_status`, `invoice_status`, `contract_status`, `task_status`, `event_status`, `holiday_status`, `created_at`, `updated_at`) VALUES
(1, 1, 0, 0, 0, 0, 0, 0, 0, '2026-01-13 19:47:03', '2026-01-13 19:47:03');

-- --------------------------------------------------------

--
-- Table structure for table `holidays`
--

DROP TABLE IF EXISTS `holidays`;
CREATE TABLE IF NOT EXISTS `holidays` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `date` date NOT NULL,
  `occassion` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `event_id` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `department_id_json` text COLLATE utf8mb4_unicode_ci,
  `designation_id_json` text COLLATE utf8mb4_unicode_ci,
  `employment_type_json` text COLLATE utf8mb4_unicode_ci,
  `notification_sent` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  PRIMARY KEY (`id`),
  KEY `holidays_company_id_foreign` (`company_id`),
  KEY `holidays_date_index` (`date`),
  KEY `holidays_added_by_foreign` (`added_by`),
  KEY `holidays_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

DROP TABLE IF EXISTS `invoices`;
CREATE TABLE IF NOT EXISTS `invoices` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `project_id` int UNSIGNED DEFAULT NULL,
  `client_id` int UNSIGNED DEFAULT NULL,
  `order_id` bigint UNSIGNED DEFAULT NULL,
  `invoice_number` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `original_invoice_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `issue_date` date NOT NULL,
  `due_date` date NOT NULL,
  `sub_total` double(16,2) NOT NULL,
  `discount` double NOT NULL DEFAULT '0',
  `discount_type` enum('percent','fixed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'percent',
  `total` double(16,2) NOT NULL,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `default_currency_id` int UNSIGNED DEFAULT NULL,
  `exchange_rate` double DEFAULT NULL,
  `status` enum('paid','unpaid','partial','canceled','draft','pending-confirmation') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `recurring` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `billing_cycle` int DEFAULT NULL,
  `billing_interval` int DEFAULT NULL,
  `billing_frequency` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_original_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `credit_note` tinyint(1) NOT NULL DEFAULT '0',
  `show_shipping_address` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `estimate_id` int UNSIGNED DEFAULT NULL,
  `send_status` tinyint(1) NOT NULL DEFAULT '1',
  `due_amount` double NOT NULL DEFAULT '0',
  `parent_id` int UNSIGNED DEFAULT NULL,
  `invoice_recurring_id` bigint UNSIGNED DEFAULT NULL,
  `created_by` int UNSIGNED DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `hash` text COLLATE utf8mb4_unicode_ci,
  `calculate_tax` enum('after_discount','before_discount') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'after_discount',
  `company_address_id` bigint UNSIGNED DEFAULT NULL,
  `event_id` text COLLATE utf8mb4_unicode_ci,
  `custom_invoice_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_status` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `offline_method_id` int UNSIGNED DEFAULT NULL,
  `transaction_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `invoice_payment_id` bigint UNSIGNED DEFAULT NULL,
  `gateway` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `bank_account_id` int UNSIGNED DEFAULT NULL,
  `last_viewed` timestamp NULL DEFAULT NULL,
  `ip_address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quickbooks_invoice_id` int DEFAULT NULL,
  `is_timelog_invoice` enum('0','1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `invoices_invoice_number_company_id_unique` (`invoice_number`,`company_id`),
  UNIQUE KEY `invoices_transaction_id_unique` (`transaction_id`),
  KEY `invoices_company_id_foreign` (`company_id`),
  KEY `invoices_project_id_foreign` (`project_id`),
  KEY `invoices_client_id_foreign` (`client_id`),
  KEY `invoices_order_id_foreign` (`order_id`),
  KEY `invoices_due_date_index` (`due_date`),
  KEY `invoices_currency_id_foreign` (`currency_id`),
  KEY `invoices_estimate_id_foreign` (`estimate_id`),
  KEY `invoices_parent_id_foreign` (`parent_id`),
  KEY `invoices_invoice_recurring_id_foreign` (`invoice_recurring_id`),
  KEY `invoices_created_by_foreign` (`created_by`),
  KEY `invoices_added_by_foreign` (`added_by`),
  KEY `invoices_last_updated_by_foreign` (`last_updated_by`),
  KEY `invoices_company_address_id_foreign` (`company_address_id`),
  KEY `invoices_bank_account_id_foreign` (`bank_account_id`),
  KEY `invoices_default_currency_id_foreign` (`default_currency_id`),
  KEY `payments_offline_method_id_foreign` (`offline_method_id`),
  KEY `invoices_invoice_payment_id_foreign` (`invoice_payment_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invoices`
--

INSERT INTO `invoices` (`id`, `company_id`, `project_id`, `client_id`, `order_id`, `invoice_number`, `original_invoice_number`, `issue_date`, `due_date`, `sub_total`, `discount`, `discount_type`, `total`, `currency_id`, `default_currency_id`, `exchange_rate`, `status`, `recurring`, `billing_cycle`, `billing_interval`, `billing_frequency`, `file`, `file_original_name`, `note`, `credit_note`, `show_shipping_address`, `estimate_id`, `send_status`, `due_amount`, `parent_id`, `invoice_recurring_id`, `created_by`, `added_by`, `last_updated_by`, `hash`, `calculate_tax`, `company_address_id`, `event_id`, `custom_invoice_number`, `payment_status`, `offline_method_id`, `transaction_id`, `invoice_payment_id`, `gateway`, `created_at`, `updated_at`, `bank_account_id`, `last_viewed`, `ip_address`, `quickbooks_invoice_id`, `is_timelog_invoice`) VALUES
(1, 1, NULL, 2, 2, 'INV#001', '001', '2026-01-15', '2026-01-15', 125900.00, 0, 'fixed', 125900.00, 1, NULL, NULL, 'unpaid', 'no', NULL, NULL, NULL, NULL, NULL, '', 0, 'no', NULL, 1, 125900, NULL, NULL, NULL, 2, 2, '5fcb9f593c239bb33233ed5ca608c311', 'after_discount', 1, NULL, 'INV#001', '0', NULL, NULL, NULL, NULL, '2026-01-15 09:25:06', '2026-01-15 09:25:06', NULL, NULL, NULL, NULL, '0');

-- --------------------------------------------------------

--
-- Table structure for table `invoice_files`
--

DROP TABLE IF EXISTS `invoice_files`;
CREATE TABLE IF NOT EXISTS `invoice_files` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `invoice_id` int UNSIGNED NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `filename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hashname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `invoice_files_invoice_id_foreign` (`invoice_id`),
  KEY `invoice_files_added_by_foreign` (`added_by`),
  KEY `invoice_files_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice_items`
--

DROP TABLE IF EXISTS `invoice_items`;
CREATE TABLE IF NOT EXISTS `invoice_items` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `invoice_id` int UNSIGNED NOT NULL,
  `item_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item_summary` text COLLATE utf8mb4_unicode_ci,
  `type` enum('item','discount','tax') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'item',
  `quantity` double(16,2) NOT NULL,
  `unit_price` double(16,2) NOT NULL,
  `amount` double(16,2) NOT NULL,
  `taxes` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hsn_sac_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `unit_id` bigint UNSIGNED DEFAULT NULL,
  `product_id` int UNSIGNED DEFAULT NULL,
  `field_order` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `invoice_items_invoice_id_foreign` (`invoice_id`),
  KEY `invoice_items_unit_id_foreign` (`unit_id`),
  KEY `invoice_items_product_id_foreign` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invoice_items`
--

INSERT INTO `invoice_items` (`id`, `invoice_id`, `item_name`, `item_summary`, `type`, `quantity`, `unit_price`, `amount`, `taxes`, `hsn_sac_code`, `created_at`, `updated_at`, `unit_id`, `product_id`, `field_order`) VALUES
(1, 1, 'Problem Statement Development', 'A strong problem statement establishes the significance of your research. We develop statements that clearly define the research problem.', 'item', 1.00, 120000.00, 120000.00, NULL, NULL, '2026-01-15 09:25:06', '2026-01-15 09:25:06', 2, 6, 0),
(2, 1, 'Researchs', '', 'item', 1.00, 5900.00, 5900.00, NULL, NULL, '2026-01-15 09:25:06', '2026-01-15 09:25:06', 1, 7, 0);

-- --------------------------------------------------------

--
-- Table structure for table `invoice_item_images`
--

DROP TABLE IF EXISTS `invoice_item_images`;
CREATE TABLE IF NOT EXISTS `invoice_item_images` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `invoice_item_id` int UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `invoice_item_images_invoice_item_id_foreign` (`invoice_item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice_payment_details`
--

DROP TABLE IF EXISTS `invoice_payment_details`;
CREATE TABLE IF NOT EXISTS `invoice_payment_details` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_details` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `invoice_payment_details_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice_recurring`
--

DROP TABLE IF EXISTS `invoice_recurring`;
CREATE TABLE IF NOT EXISTS `invoice_recurring` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `project_id` int UNSIGNED DEFAULT NULL,
  `client_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `created_by` int UNSIGNED DEFAULT NULL,
  `issue_date` date NOT NULL,
  `next_invoice_date` date DEFAULT NULL,
  `due_date` date NOT NULL,
  `sub_total` double NOT NULL DEFAULT '0',
  `total` double NOT NULL DEFAULT '0',
  `discount` double NOT NULL DEFAULT '0',
  `discount_type` enum('percent','fixed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'percent',
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `file` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_original_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `show_shipping_address` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `day_of_month` int DEFAULT '1',
  `day_of_week` int DEFAULT '1',
  `payment_method` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rotation` enum('monthly','weekly','bi-weekly','quarterly','half-yearly','annually','daily') COLLATE utf8mb4_unicode_ci NOT NULL,
  `billing_cycle` int DEFAULT NULL,
  `client_can_stop` tinyint(1) NOT NULL DEFAULT '1',
  `unlimited_recurring` tinyint(1) NOT NULL DEFAULT '0',
  `deleted_at` datetime DEFAULT NULL,
  `shipping_address` text COLLATE utf8mb4_unicode_ci,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `calculate_tax` enum('after_discount','before_discount') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'after_discount',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `immediate_invoice` tinyint(1) NOT NULL DEFAULT '0',
  `bank_account_id` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `invoice_recurring_company_id_foreign` (`company_id`),
  KEY `invoice_recurring_currency_id_foreign` (`currency_id`),
  KEY `invoice_recurring_project_id_foreign` (`project_id`),
  KEY `invoice_recurring_client_id_foreign` (`client_id`),
  KEY `invoice_recurring_user_id_foreign` (`user_id`),
  KEY `invoice_recurring_created_by_foreign` (`created_by`),
  KEY `invoice_recurring_added_by_foreign` (`added_by`),
  KEY `invoice_recurring_last_updated_by_foreign` (`last_updated_by`),
  KEY `invoice_recurring_bank_account_id_foreign` (`bank_account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice_recurring_items`
--

DROP TABLE IF EXISTS `invoice_recurring_items`;
CREATE TABLE IF NOT EXISTS `invoice_recurring_items` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `invoice_recurring_id` bigint UNSIGNED NOT NULL,
  `item_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` double NOT NULL,
  `unit_price` double NOT NULL,
  `amount` double NOT NULL,
  `taxes` text COLLATE utf8mb4_unicode_ci,
  `type` enum('item','discount','tax') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'item',
  `item_summary` text COLLATE utf8mb4_unicode_ci,
  `hsn_sac_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `unit_id` bigint UNSIGNED DEFAULT NULL,
  `product_id` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `invoice_recurring_items_invoice_recurring_id_foreign` (`invoice_recurring_id`),
  KEY `invoice_recurring_items_unit_id_foreign` (`unit_id`),
  KEY `invoice_recurring_items_product_id_foreign` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice_recurring_item_images`
--

DROP TABLE IF EXISTS `invoice_recurring_item_images`;
CREATE TABLE IF NOT EXISTS `invoice_recurring_item_images` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `invoice_recurring_item_id` int UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `invoice_recurring_item_images_invoice_recurring_item_id_foreign` (`invoice_recurring_item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice_settings`
--

DROP TABLE IF EXISTS `invoice_settings`;
CREATE TABLE IF NOT EXISTS `invoice_settings` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `invoice_prefix` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `invoice_number_separator` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#',
  `invoice_digit` int UNSIGNED NOT NULL DEFAULT '3',
  `estimate_prefix` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'EST',
  `estimate_number_separator` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#',
  `estimate_digit` int UNSIGNED NOT NULL DEFAULT '3',
  `credit_note_prefix` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'CN',
  `credit_note_number_separator` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#',
  `credit_note_digit` int UNSIGNED NOT NULL DEFAULT '3',
  `contract_prefix` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'CONT',
  `contract_number_separator` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#',
  `estimate_request_prefix` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ESTRQ',
  `estimate_request_number_separator` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#',
  `estimate_request_digit` int NOT NULL DEFAULT '3',
  `contract_digit` int UNSIGNED NOT NULL DEFAULT '3',
  `order_prefix` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ODR',
  `order_number_separator` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#',
  `order_digit` int UNSIGNED NOT NULL DEFAULT '3',
  `proposal_prefix` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Proposal',
  `proposal_number_separator` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#',
  `proposal_digit` int NOT NULL DEFAULT '3',
  `template` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `due_after` int NOT NULL,
  `invoice_terms` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `other_info` text COLLATE utf8mb4_unicode_ci,
  `estimate_terms` text COLLATE utf8mb4_unicode_ci,
  `gst_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `show_gst` enum('yes','no') COLLATE utf8mb4_unicode_ci DEFAULT 'no',
  `logo` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hsn_sac_code_show` tinyint(1) NOT NULL DEFAULT '0',
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT 'en',
  `send_reminder` int NOT NULL DEFAULT '0',
  `reminder` enum('after','every') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `send_reminder_after` int NOT NULL DEFAULT '0',
  `tax_calculation_msg` tinyint(1) NOT NULL DEFAULT '0',
  `show_status` tinyint(1) NOT NULL DEFAULT '1',
  `authorised_signatory` tinyint(1) NOT NULL DEFAULT '0',
  `authorised_signatory_signature` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `show_project` int NOT NULL DEFAULT '0',
  `show_client_name` enum('yes','no') COLLATE utf8mb4_unicode_ci DEFAULT 'no',
  `show_client_email` enum('yes','no') COLLATE utf8mb4_unicode_ci DEFAULT 'no',
  `show_client_phone` enum('yes','no') COLLATE utf8mb4_unicode_ci DEFAULT 'no',
  `show_client_company_address` enum('yes','no') COLLATE utf8mb4_unicode_ci DEFAULT 'no',
  `show_client_company_name` enum('yes','no') COLLATE utf8mb4_unicode_ci DEFAULT 'no',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `invoice_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invoice_settings`
--

INSERT INTO `invoice_settings` (`id`, `company_id`, `invoice_prefix`, `invoice_number_separator`, `invoice_digit`, `estimate_prefix`, `estimate_number_separator`, `estimate_digit`, `credit_note_prefix`, `credit_note_number_separator`, `credit_note_digit`, `contract_prefix`, `contract_number_separator`, `estimate_request_prefix`, `estimate_request_number_separator`, `estimate_request_digit`, `contract_digit`, `order_prefix`, `order_number_separator`, `order_digit`, `proposal_prefix`, `proposal_number_separator`, `proposal_digit`, `template`, `due_after`, `invoice_terms`, `other_info`, `estimate_terms`, `gst_number`, `show_gst`, `logo`, `hsn_sac_code_show`, `locale`, `send_reminder`, `reminder`, `send_reminder_after`, `tax_calculation_msg`, `show_status`, `authorised_signatory`, `authorised_signatory_signature`, `show_project`, `show_client_name`, `show_client_email`, `show_client_phone`, `show_client_company_address`, `show_client_company_name`, `created_at`, `updated_at`) VALUES
(1, 1, 'INV', '#', 3, 'EST', '#', 3, 'CN', '#', 3, 'CONT', '#', 'ESTRQ', '#', 3, 3, 'ODR', '#', 3, 'Proposal', '#', 3, 'invoice-5', 15, 'Thank you for your business.', NULL, NULL, NULL, 'no', NULL, 0, 'en', 0, NULL, 0, 0, 1, 0, NULL, 0, 'yes', 'yes', 'yes', 'yes', 'yes', '2026-01-13 19:47:02', '2026-01-13 19:47:02');

-- --------------------------------------------------------

--
-- Table structure for table `issues`
--

DROP TABLE IF EXISTS `issues`;
CREATE TABLE IF NOT EXISTS `issues` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `description` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `project_id` int UNSIGNED DEFAULT NULL,
  `status` enum('pending','resolved') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `issues_company_id_foreign` (`company_id`),
  KEY `issues_user_id_foreign` (`user_id`),
  KEY `issues_project_id_foreign` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `queue` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(1, 'default', '{\"uuid\":\"b2b1eaed-abfc-4e5a-9597-d0a7c3462449\",\"displayName\":\"App\\\\Notifications\\\\TestEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:29:\\\"Illuminate\\\\Support\\\\Collection\\\":2:{s:8:\\\"\\u0000*\\u0000items\\\";a:1:{i:0;O:44:\\\"Illuminate\\\\Notifications\\\\AnonymousNotifiable\\\":1:{s:6:\\\"routes\\\";a:1:{s:4:\\\"mail\\\";s:16:\\\"info@wolinet.com\\\";}}}s:28:\\\"\\u0000*\\u0000escapeWhenCastingToString\\\";b:0;}s:12:\\\"notification\\\";O:27:\\\"App\\\\Notifications\\\\TestEmail\\\":1:{s:2:\\\"id\\\";s:36:\\\"5565adfc-8997-46a4-b8a0-e20638010d82\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\"}}', 0, NULL, 1768345643, 1768345643),
(2, 'default', '{\"uuid\":\"b91f3425-2113-4868-aa3a-0bc6bb499b67\",\"displayName\":\"App\\\\Notifications\\\\TestEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:29:\\\"Illuminate\\\\Support\\\\Collection\\\":2:{s:8:\\\"\\u0000*\\u0000items\\\";a:1:{i:0;O:44:\\\"Illuminate\\\\Notifications\\\\AnonymousNotifiable\\\":1:{s:6:\\\"routes\\\";a:1:{s:4:\\\"mail\\\";s:19:\\\"wolinetrn@gmail.com\\\";}}}s:28:\\\"\\u0000*\\u0000escapeWhenCastingToString\\\";b:0;}s:12:\\\"notification\\\";O:27:\\\"App\\\\Notifications\\\\TestEmail\\\":1:{s:2:\\\"id\\\";s:36:\\\"b4c59174-9f63-4606-b884-297fee5f36a3\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\"}}', 0, NULL, 1768345655, 1768345655),
(3, 'default', '{\"uuid\":\"93219242-80f5-4b0e-ba7f-6e903dd23f49\",\"displayName\":\"App\\\\Notifications\\\\TestEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:29:\\\"Illuminate\\\\Support\\\\Collection\\\":2:{s:8:\\\"\\u0000*\\u0000items\\\";a:1:{i:0;O:44:\\\"Illuminate\\\\Notifications\\\\AnonymousNotifiable\\\":1:{s:6:\\\"routes\\\";a:1:{s:4:\\\"mail\\\";s:16:\\\"info@wolinet.com\\\";}}}s:28:\\\"\\u0000*\\u0000escapeWhenCastingToString\\\";b:0;}s:12:\\\"notification\\\";O:27:\\\"App\\\\Notifications\\\\TestEmail\\\":1:{s:2:\\\"id\\\";s:36:\\\"dad42409-5407-49da-8623-85e50d16d9c4\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\"}}', 0, NULL, 1768346845, 1768346845),
(4, 'default', '{\"uuid\":\"9b26c5cb-6fac-4192-a4b6-eacea766b8c3\",\"displayName\":\"backup:run\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Foundation\\\\Console\\\\QueuedCommand\",\"command\":\"O:43:\\\"Illuminate\\\\Foundation\\\\Console\\\\QueuedCommand\\\":10:{s:7:\\\"\\u0000*\\u0000data\\\";a:2:{i:0;s:10:\\\"backup:run\\\";i:1;a:2:{s:9:\\\"--only-db\\\";b:1;s:23:\\\"--disable-notifications\\\";b:1;}}s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}\"}}', 0, NULL, 1768357516, 1768357516),
(5, 'default', '{\"uuid\":\"c723650f-5183-4728-bb3e-dd7421b9ddb1\",\"displayName\":\"Modules\\\\Webhooks\\\\Jobs\\\\SendWebhook\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Modules\\\\Webhooks\\\\Jobs\\\\SendWebhook\",\"command\":\"O:33:\\\"Modules\\\\Webhooks\\\\Jobs\\\\SendWebhook\\\":5:{s:7:\\\"\\u0000*\\u0000data\\\";a:33:{s:12:\\\"company_name\\\";s:2:\\\"NL\\\";s:9:\\\"image_url\\\";s:43:\\\"http:\\/\\/localhost\\/nl\\/public\\/img\\/gravatar.png\\\";s:4:\\\"name\\\";s:16:\\\"Renatus Bernardo\\\";s:5:\\\"email\\\";s:20:\\\"students@wolinet.com\\\";s:17:\\\"two_factor_secret\\\";N;s:25:\\\"two_factor_recovery_codes\\\";N;s:5:\\\"image\\\";N;s:17:\\\"country_phonecode\\\";N;s:6:\\\"mobile\\\";N;s:6:\\\"gender\\\";s:4:\\\"male\\\";s:10:\\\"salutation\\\";N;s:6:\\\"locale\\\";s:2:\\\"en\\\";s:6:\\\"status\\\";s:6:\\\"active\\\";s:5:\\\"login\\\";s:6:\\\"enable\\\";s:19:\\\"onesignal_player_id\\\";N;s:10:\\\"last_login\\\";N;s:13:\\\"last_activity\\\";N;s:17:\\\"two_fa_verify_via\\\";N;s:15:\\\"two_factor_code\\\";N;s:21:\\\"two_factor_expires_at\\\";N;s:9:\\\"stripe_id\\\";N;s:7:\\\"pm_type\\\";N;s:12:\\\"pm_last_four\\\";N;s:13:\\\"trial_ends_at\\\";N;s:11:\\\"register_ip\\\";N;s:13:\\\"inactive_date\\\";N;s:10:\\\"twitter_id\\\";N;s:17:\\\"is_client_contact\\\";N;s:16:\\\"telegram_user_id\\\";N;s:21:\\\"mobile_with_phonecode\\\";s:2:\\\"--\\\";s:15:\\\"name_salutation\\\";s:16:\\\"Renatus Bernardo\\\";s:7:\\\"session\\\";N;s:14:\\\"client_contact\\\";N;}s:13:\\\"\\u0000*\\u0000webhookFor\\\";s:6:\\\"Client\\\";s:12:\\\"\\u0000*\\u0000companyId\\\";i:1;s:5:\\\"queue\\\";s:7:\\\"default\\\";s:5:\\\"delay\\\";i:5;}\"}}', 0, NULL, 1768392950, 1768392945),
(6, 'default', '{\"uuid\":\"900838eb-28a7-45c8-bf06-3cdbc5bf946f\",\"displayName\":\"App\\\\Notifications\\\\NewCustomer\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:2:{i:0;s:7:\\\"session\\\";i:1;s:13:\\\"clientContact\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:29:\\\"App\\\\Notifications\\\\NewCustomer\\\":3:{s:35:\\\"\\u0000App\\\\Notifications\\\\NewCustomer\\u0000user\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:3:{i:0;s:13:\\\"clientDetails\\\";i:1;s:7:\\\"company\\\";i:2;s:20:\\\"company.slackSetting\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:10:\\\"\\u0000*\\u0000company\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Company\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:1:{i:0;s:12:\\\"slackSetting\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"73cb54a3-76ef-424a-a19a-89fb745b2ee4\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\"}}', 0, NULL, 1768392945, 1768392945),
(7, 'default', '{\"uuid\":\"30b0986b-f7c8-420f-b242-97263394f422\",\"displayName\":\"App\\\\Notifications\\\\NewCustomer\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:2:{i:0;s:7:\\\"session\\\";i:1;s:13:\\\"clientContact\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:29:\\\"App\\\\Notifications\\\\NewCustomer\\\":3:{s:35:\\\"\\u0000App\\\\Notifications\\\\NewCustomer\\u0000user\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:3:{i:0;s:13:\\\"clientDetails\\\";i:1;s:7:\\\"company\\\";i:2;s:20:\\\"company.slackSetting\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:10:\\\"\\u0000*\\u0000company\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Company\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:1:{i:0;s:12:\\\"slackSetting\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"73cb54a3-76ef-424a-a19a-89fb745b2ee4\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"}}', 0, NULL, 1768392945, 1768392945),
(8, 'default', '{\"uuid\":\"2f72a713-1a1a-404d-b4ef-648ac6eae521\",\"displayName\":\"Modules\\\\Recruit\\\\Notifications\\\\JobRecruiter\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:2:{i:0;s:7:\\\"session\\\";i:1;s:13:\\\"clientContact\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:42:\\\"Modules\\\\Recruit\\\\Notifications\\\\JobRecruiter\\\":4:{s:47:\\\"\\u0000Modules\\\\Recruit\\\\Notifications\\\\JobRecruiter\\u0000job\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:35:\\\"Modules\\\\Recruit\\\\Entities\\\\RecruitJob\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:4:{i:0;s:7:\\\"company\\\";i:1;s:9:\\\"recruiter\\\";i:2;s:17:\\\"recruiter.session\\\";i:3;s:23:\\\"recruiter.clientContact\\\";}s:10:\\\"connection\\\";N;s:15:\\\"collectionClass\\\";N;}s:56:\\\"\\u0000Modules\\\\Recruit\\\\Notifications\\\\JobRecruiter\\u0000emailSetting\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:56:\\\"Modules\\\\Recruit\\\\Entities\\\\RecruitEmailNotificationSetting\\\";s:2:\\\"id\\\";i:5;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:10:\\\"\\u0000*\\u0000company\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Company\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"4fb2698c-c657-4ba2-aaf5-983722583c59\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"}}', 0, NULL, 1768408611, 1768408611),
(9, 'default', '{\"uuid\":\"17eb1db4-d867-4498-9f6b-d029df22b590\",\"displayName\":\"Modules\\\\Recruit\\\\Notifications\\\\JobRecruiter\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:2:{i:0;s:7:\\\"session\\\";i:1;s:13:\\\"clientContact\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:42:\\\"Modules\\\\Recruit\\\\Notifications\\\\JobRecruiter\\\":4:{s:47:\\\"\\u0000Modules\\\\Recruit\\\\Notifications\\\\JobRecruiter\\u0000job\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:35:\\\"Modules\\\\Recruit\\\\Entities\\\\RecruitJob\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:4:{i:0;s:7:\\\"company\\\";i:1;s:9:\\\"recruiter\\\";i:2;s:17:\\\"recruiter.session\\\";i:3;s:23:\\\"recruiter.clientContact\\\";}s:10:\\\"connection\\\";N;s:15:\\\"collectionClass\\\";N;}s:56:\\\"\\u0000Modules\\\\Recruit\\\\Notifications\\\\JobRecruiter\\u0000emailSetting\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:56:\\\"Modules\\\\Recruit\\\\Entities\\\\RecruitEmailNotificationSetting\\\";s:2:\\\"id\\\";i:5;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:10:\\\"\\u0000*\\u0000company\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Company\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"4fb2698c-c657-4ba2-aaf5-983722583c59\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\"}}', 0, NULL, 1768408611, 1768408611),
(10, 'default', '{\"uuid\":\"9bfe1f22-08fa-4768-8d95-8f063cfd70ef\",\"displayName\":\"App\\\\Notifications\\\\NewOrder\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:2:{i:0;s:7:\\\"session\\\";i:1;s:13:\\\"clientContact\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:26:\\\"App\\\\Notifications\\\\NewOrder\\\":4:{s:33:\\\"\\u0000App\\\\Notifications\\\\NewOrder\\u0000order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:1:{i:0;s:7:\\\"company\\\";}s:10:\\\"connection\\\";N;s:15:\\\"collectionClass\\\";N;}s:40:\\\"\\u0000App\\\\Notifications\\\\NewOrder\\u0000emailSetting\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:35:\\\"App\\\\Models\\\\EmailNotificationSetting\\\";s:2:\\\"id\\\";i:12;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:10:\\\"\\u0000*\\u0000company\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Company\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"0c288b77-f761-427b-9800-56425905afcd\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\"}}', 0, NULL, 1768478524, 1768478524),
(11, 'default', '{\"uuid\":\"a7322316-4630-4249-b684-340db23d5fd6\",\"displayName\":\"App\\\\Notifications\\\\NewOrder\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:2:{i:0;s:7:\\\"session\\\";i:1;s:13:\\\"clientContact\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:26:\\\"App\\\\Notifications\\\\NewOrder\\\":4:{s:33:\\\"\\u0000App\\\\Notifications\\\\NewOrder\\u0000order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:1:{i:0;s:7:\\\"company\\\";}s:10:\\\"connection\\\";N;s:15:\\\"collectionClass\\\";N;}s:40:\\\"\\u0000App\\\\Notifications\\\\NewOrder\\u0000emailSetting\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:35:\\\"App\\\\Models\\\\EmailNotificationSetting\\\";s:2:\\\"id\\\";i:12;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:10:\\\"\\u0000*\\u0000company\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Company\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"0c288b77-f761-427b-9800-56425905afcd\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"}}', 0, NULL, 1768478524, 1768478524),
(12, 'default', '{\"uuid\":\"4e129c03-229d-40d9-b252-21afa3a35bdf\",\"displayName\":\"App\\\\Notifications\\\\NewOrder\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:2:{i:0;s:7:\\\"session\\\";i:1;s:13:\\\"clientContact\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:26:\\\"App\\\\Notifications\\\\NewOrder\\\":4:{s:33:\\\"\\u0000App\\\\Notifications\\\\NewOrder\\u0000order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:1:{i:0;s:7:\\\"company\\\";}s:10:\\\"connection\\\";N;s:15:\\\"collectionClass\\\";N;}s:40:\\\"\\u0000App\\\\Notifications\\\\NewOrder\\u0000emailSetting\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:35:\\\"App\\\\Models\\\\EmailNotificationSetting\\\";s:2:\\\"id\\\";i:12;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:10:\\\"\\u0000*\\u0000company\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Company\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"53dcab86-c2e2-4d76-aaca-3e104fcf5dea\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\"}}', 0, NULL, 1768478524, 1768478524),
(13, 'default', '{\"uuid\":\"bd0aa496-335d-4745-b46d-a9e96662695e\",\"displayName\":\"App\\\\Notifications\\\\NewOrder\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:2:{i:0;s:7:\\\"session\\\";i:1;s:13:\\\"clientContact\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:26:\\\"App\\\\Notifications\\\\NewOrder\\\":4:{s:33:\\\"\\u0000App\\\\Notifications\\\\NewOrder\\u0000order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:1:{i:0;s:7:\\\"company\\\";}s:10:\\\"connection\\\";N;s:15:\\\"collectionClass\\\";N;}s:40:\\\"\\u0000App\\\\Notifications\\\\NewOrder\\u0000emailSetting\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:35:\\\"App\\\\Models\\\\EmailNotificationSetting\\\";s:2:\\\"id\\\";i:12;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:10:\\\"\\u0000*\\u0000company\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Company\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"53dcab86-c2e2-4d76-aaca-3e104fcf5dea\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"}}', 0, NULL, 1768478524, 1768478524),
(14, 'default', '{\"uuid\":\"81edc3b0-5668-42f6-8138-bee2e56d88b4\",\"displayName\":\"App\\\\Notifications\\\\NewOrder\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:2:{i:0;s:7:\\\"session\\\";i:1;s:13:\\\"clientContact\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:26:\\\"App\\\\Notifications\\\\NewOrder\\\":4:{s:33:\\\"\\u0000App\\\\Notifications\\\\NewOrder\\u0000order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:1:{i:0;s:7:\\\"company\\\";}s:10:\\\"connection\\\";N;s:15:\\\"collectionClass\\\";N;}s:40:\\\"\\u0000App\\\\Notifications\\\\NewOrder\\u0000emailSetting\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:35:\\\"App\\\\Models\\\\EmailNotificationSetting\\\";s:2:\\\"id\\\";i:12;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:10:\\\"\\u0000*\\u0000company\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Company\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"6f0f1032-4dd8-447d-98b0-d5ea67bde78e\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\"}}', 0, NULL, 1768479644, 1768479644),
(15, 'default', '{\"uuid\":\"38cfc06c-6e9a-480b-8a71-3ccad48d580e\",\"displayName\":\"App\\\\Notifications\\\\NewOrder\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:2:{i:0;s:7:\\\"session\\\";i:1;s:13:\\\"clientContact\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:26:\\\"App\\\\Notifications\\\\NewOrder\\\":4:{s:33:\\\"\\u0000App\\\\Notifications\\\\NewOrder\\u0000order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:1:{i:0;s:7:\\\"company\\\";}s:10:\\\"connection\\\";N;s:15:\\\"collectionClass\\\";N;}s:40:\\\"\\u0000App\\\\Notifications\\\\NewOrder\\u0000emailSetting\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:35:\\\"App\\\\Models\\\\EmailNotificationSetting\\\";s:2:\\\"id\\\";i:12;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:10:\\\"\\u0000*\\u0000company\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Company\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"6f0f1032-4dd8-447d-98b0-d5ea67bde78e\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"}}', 0, NULL, 1768479644, 1768479644),
(16, 'default', '{\"uuid\":\"174b429a-4ed3-4f9e-863c-e0956134104b\",\"displayName\":\"App\\\\Notifications\\\\NewOrder\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:2:{i:0;s:7:\\\"session\\\";i:1;s:13:\\\"clientContact\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:26:\\\"App\\\\Notifications\\\\NewOrder\\\":4:{s:33:\\\"\\u0000App\\\\Notifications\\\\NewOrder\\u0000order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:1:{i:0;s:7:\\\"company\\\";}s:10:\\\"connection\\\";N;s:15:\\\"collectionClass\\\";N;}s:40:\\\"\\u0000App\\\\Notifications\\\\NewOrder\\u0000emailSetting\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:35:\\\"App\\\\Models\\\\EmailNotificationSetting\\\";s:2:\\\"id\\\";i:12;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:10:\\\"\\u0000*\\u0000company\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Company\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"0d807e68-acab-4ff1-8d4a-377bc61fd6ce\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\"}}', 0, NULL, 1768479644, 1768479644),
(17, 'default', '{\"uuid\":\"8165d0ba-48ac-4b82-b8cb-26fda728c1a9\",\"displayName\":\"App\\\\Notifications\\\\NewOrder\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:2:{i:0;s:7:\\\"session\\\";i:1;s:13:\\\"clientContact\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:26:\\\"App\\\\Notifications\\\\NewOrder\\\":4:{s:33:\\\"\\u0000App\\\\Notifications\\\\NewOrder\\u0000order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:1:{i:0;s:7:\\\"company\\\";}s:10:\\\"connection\\\";N;s:15:\\\"collectionClass\\\";N;}s:40:\\\"\\u0000App\\\\Notifications\\\\NewOrder\\u0000emailSetting\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:35:\\\"App\\\\Models\\\\EmailNotificationSetting\\\";s:2:\\\"id\\\";i:12;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:10:\\\"\\u0000*\\u0000company\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Company\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"0d807e68-acab-4ff1-8d4a-377bc61fd6ce\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"}}', 0, NULL, 1768479644, 1768479644),
(18, 'default', '{\"uuid\":\"3700890a-e2d0-41b2-b426-40235fd3ae5e\",\"displayName\":\"Modules\\\\Webhooks\\\\Jobs\\\\SendWebhook\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Modules\\\\Webhooks\\\\Jobs\\\\SendWebhook\",\"command\":\"O:33:\\\"Modules\\\\Webhooks\\\\Jobs\\\\SendWebhook\\\":5:{s:7:\\\"\\u0000*\\u0000data\\\";a:19:{s:8:\\\"order_id\\\";i:2;s:9:\\\"sub_total\\\";d:125900;s:8:\\\"discount\\\";d:0;s:13:\\\"discount_type\\\";s:5:\\\"fixed\\\";s:5:\\\"total\\\";d:125900;s:6:\\\"status\\\";s:6:\\\"unpaid\\\";s:4:\\\"note\\\";s:0:\\\"\\\";s:10:\\\"issue_date\\\";s:25:\\\"2026-01-15T12:25:06+00:00\\\";s:8:\\\"due_date\\\";s:25:\\\"2026-01-15T12:25:06+00:00\\\";s:11:\\\"send_status\\\";i:1;s:14:\\\"invoice_number\\\";s:7:\\\"INV#001\\\";s:10:\\\"due_amount\\\";d:125900;s:4:\\\"hash\\\";s:32:\\\"5fcb9f593c239bb33233ed5ca608c311\\\";s:23:\\\"original_invoice_number\\\";O:29:\\\"Illuminate\\\\Support\\\\Stringable\\\":1:{s:8:\\\"\\u0000*\\u0000value\\\";s:3:\\\"001\\\";}s:21:\\\"custom_invoice_number\\\";s:7:\\\"INV#001\\\";s:12:\\\"total_amount\\\";s:7:\\\"$125900\\\";s:8:\\\"issue_on\\\";s:16:\\\"15 January, 2026\\\";s:7:\\\"project\\\";N;s:8:\\\"currency\\\";a:12:{s:2:\\\"id\\\";i:1;s:10:\\\"company_id\\\";i:1;s:13:\\\"currency_name\\\";s:7:\\\"Dollars\\\";s:15:\\\"currency_symbol\\\";s:1:\\\"$\\\";s:13:\\\"currency_code\\\";s:3:\\\"USD\\\";s:13:\\\"exchange_rate\\\";d:1;s:17:\\\"is_cryptocurrency\\\";s:2:\\\"no\\\";s:9:\\\"usd_price\\\";N;s:17:\\\"currency_position\\\";s:4:\\\"left\\\";s:13:\\\"no_of_decimal\\\";i:2;s:18:\\\"thousand_separator\\\";s:1:\\\",\\\";s:17:\\\"decimal_separator\\\";s:1:\\\".\\\";}}s:13:\\\"\\u0000*\\u0000webhookFor\\\";s:7:\\\"Invoice\\\";s:12:\\\"\\u0000*\\u0000companyId\\\";i:1;s:5:\\\"queue\\\";s:7:\\\"default\\\";s:5:\\\"delay\\\";i:5;}\"}}', 0, NULL, 1768479911, 1768479906),
(19, 'default', '{\"uuid\":\"e9cebf9f-0cfc-491a-aa7c-f108b1ad3e8c\",\"displayName\":\"App\\\\Notifications\\\\NewProject\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:2:{i:0;s:7:\\\"session\\\";i:1;s:13:\\\"clientContact\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:28:\\\"App\\\\Notifications\\\\NewProject\\\":3:{s:37:\\\"\\u0000App\\\\Notifications\\\\NewProject\\u0000project\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Project\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:4:{i:0;s:6:\\\"client\\\";i:1;s:14:\\\"client.session\\\";i:2;s:20:\\\"client.clientContact\\\";i:3;s:7:\\\"company\\\";}s:10:\\\"connection\\\";N;s:15:\\\"collectionClass\\\";N;}s:10:\\\"\\u0000*\\u0000company\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Company\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"641d906f-072d-4a81-b4ce-ae15c0d68b5b\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"}}', 0, NULL, 1768653701, 1768653701),
(20, 'default', '{\"uuid\":\"4ef7328b-73c8-42df-97f8-2f2e5083ea10\",\"displayName\":\"App\\\\Notifications\\\\NewProject\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:2:{i:0;s:7:\\\"session\\\";i:1;s:13:\\\"clientContact\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:28:\\\"App\\\\Notifications\\\\NewProject\\\":3:{s:37:\\\"\\u0000App\\\\Notifications\\\\NewProject\\u0000project\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Project\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:4:{i:0;s:6:\\\"client\\\";i:1;s:14:\\\"client.session\\\";i:2;s:20:\\\"client.clientContact\\\";i:3;s:7:\\\"company\\\";}s:10:\\\"connection\\\";N;s:15:\\\"collectionClass\\\";N;}s:10:\\\"\\u0000*\\u0000company\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Company\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"641d906f-072d-4a81-b4ce-ae15c0d68b5b\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\"}}', 0, NULL, 1768653701, 1768653701),
(21, 'default', '{\"uuid\":\"50f15514-f762-41ec-93af-29898b69e585\",\"displayName\":\"Modules\\\\Webhooks\\\\Jobs\\\\SendWebhook\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Modules\\\\Webhooks\\\\Jobs\\\\SendWebhook\",\"command\":\"O:33:\\\"Modules\\\\Webhooks\\\\Jobs\\\\SendWebhook\\\":5:{s:7:\\\"\\u0000*\\u0000data\\\";a:24:{s:12:\\\"project_name\\\";s:8:\\\"dghgdhgd\\\";s:18:\\\"project_short_code\\\";s:7:\\\"ytetytr\\\";s:10:\\\"start_date\\\";s:25:\\\"2026-01-17T00:00:00+00:00\\\";s:8:\\\"deadline\\\";s:25:\\\"2026-01-30T00:00:00+00:00\\\";s:18:\\\"public_gantt_chart\\\";s:6:\\\"enable\\\";s:16:\\\"public_taskboard\\\";s:6:\\\"enable\\\";s:22:\\\"need_approval_by_admin\\\";s:1:\\\"0\\\";s:6:\\\"public\\\";i:1;s:15:\\\"project_summary\\\";s:17:\\\"<p>SDHGHDSYJS<\\/p>\\\";s:16:\\\"client_view_task\\\";s:7:\\\"disable\\\";s:25:\\\"allow_client_notification\\\";s:7:\\\"disable\\\";s:14:\\\"manual_timelog\\\";s:7:\\\"disable\\\";s:14:\\\"project_budget\\\";N;s:15:\\\"hours_allocated\\\";N;s:6:\\\"status\\\";s:11:\\\"in progress\\\";s:13:\\\"miro_board_id\\\";N;s:13:\\\"client_access\\\";i:0;s:16:\\\"enable_miroboard\\\";i:0;s:23:\\\"calculate_task_progress\\\";s:6:\\\"manaul\\\";s:5:\\\"notes\\\";s:16:\\\"<p>CBNNNBCBN<\\/p>\\\";s:4:\\\"hash\\\";s:32:\\\"d727cd39f85600b8817f3fdf344c0052\\\";s:14:\\\"isProjectAdmin\\\";b:0;s:6:\\\"client\\\";a:45:{s:2:\\\"id\\\";i:2;s:10:\\\"company_id\\\";i:1;s:4:\\\"name\\\";s:16:\\\"Renatus Bernardo\\\";s:5:\\\"email\\\";s:20:\\\"students@wolinet.com\\\";s:17:\\\"two_factor_secret\\\";N;s:25:\\\"two_factor_recovery_codes\\\";N;s:20:\\\"two_factor_confirmed\\\";i:0;s:26:\\\"two_factor_email_confirmed\\\";i:0;s:5:\\\"image\\\";N;s:17:\\\"country_phonecode\\\";N;s:6:\\\"mobile\\\";N;s:6:\\\"gender\\\";s:4:\\\"male\\\";s:10:\\\"salutation\\\";N;s:6:\\\"locale\\\";s:2:\\\"en\\\";s:6:\\\"status\\\";s:6:\\\"active\\\";s:5:\\\"login\\\";s:6:\\\"enable\\\";s:19:\\\"onesignal_player_id\\\";N;s:10:\\\"last_login\\\";s:25:\\\"2026-01-15T09:29:38+00:00\\\";s:13:\\\"last_activity\\\";s:19:\\\"2026-01-15 12:25:38\\\";s:19:\\\"email_notifications\\\";i:1;s:10:\\\"country_id\\\";N;s:10:\\\"dark_theme\\\";i:0;s:3:\\\"rtl\\\";i:0;s:17:\\\"two_fa_verify_via\\\";N;s:15:\\\"two_factor_code\\\";N;s:21:\\\"two_factor_expires_at\\\";N;s:14:\\\"admin_approval\\\";i:1;s:15:\\\"permission_sync\\\";i:1;s:22:\\\"google_calendar_status\\\";i:1;s:22:\\\"customised_permissions\\\";i:0;s:9:\\\"stripe_id\\\";N;s:7:\\\"pm_type\\\";N;s:12:\\\"pm_last_four\\\";N;s:13:\\\"trial_ends_at\\\";N;s:11:\\\"register_ip\\\";N;s:13:\\\"inactive_date\\\";N;s:10:\\\"twitter_id\\\";N;s:17:\\\"is_client_contact\\\";N;s:16:\\\"telegram_user_id\\\";N;s:9:\\\"image_url\\\";s:43:\\\"http:\\/\\/localhost\\/nl\\/public\\/img\\/gravatar.png\\\";s:7:\\\"modules\\\";a:33:{i:0;s:8:\\\"projects\\\";i:1;s:7:\\\"tickets\\\";i:2;s:8:\\\"invoices\\\";i:3;s:9:\\\"estimates\\\";i:4;s:6:\\\"events\\\";i:5;s:8:\\\"messages\\\";i:6;s:5:\\\"tasks\\\";i:7;s:8:\\\"timelogs\\\";i:8;s:9:\\\"contracts\\\";i:9;s:7:\\\"notices\\\";i:10;s:8:\\\"payments\\\";i:11;s:6:\\\"orders\\\";i:12;s:13:\\\"knowledgebase\\\";i:13;s:7:\\\"clients\\\";i:14;s:9:\\\"employees\\\";i:15;s:10:\\\"attendance\\\";i:16;s:8:\\\"expenses\\\";i:17;s:6:\\\"leaves\\\";i:18;s:5:\\\"leads\\\";i:19;s:8:\\\"holidays\\\";i:20;s:8:\\\"products\\\";i:21;s:7:\\\"reports\\\";i:22;s:8:\\\"settings\\\";i:23;s:11:\\\"bankaccount\\\";i:24;s:7:\\\"restapi\\\";i:25;s:6:\\\"letter\\\";i:26;s:3:\\\"sms\\\";i:27;s:8:\\\"webhooks\\\";i:28;s:4:\\\"zoom\\\";i:29;s:7:\\\"recruit\\\";i:30;s:8:\\\"purchase\\\";i:31;s:6:\\\"qrcode\\\";i:32;s:5:\\\"asset\\\";}s:21:\\\"mobile_with_phonecode\\\";s:2:\\\"--\\\";s:15:\\\"name_salutation\\\";s:16:\\\"Renatus Bernardo\\\";s:7:\\\"session\\\";N;s:14:\\\"client_contact\\\";N;}s:15:\\\"project_members\\\";a:0:{}}s:13:\\\"\\u0000*\\u0000webhookFor\\\";s:7:\\\"Project\\\";s:12:\\\"\\u0000*\\u0000companyId\\\";i:1;s:5:\\\"queue\\\";s:7:\\\"default\\\";s:5:\\\"delay\\\";i:5;}\"}}', 0, NULL, 1768653706, 1768653701),
(22, 'default', '{\"uuid\":\"023be11e-130f-4e17-a348-5dd8f35f460f\",\"displayName\":\"App\\\\Notifications\\\\NewLeadCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:32:\\\"App\\\\Notifications\\\\NewLeadCreated\\\":4:{s:45:\\\"\\u0000App\\\\Notifications\\\\NewLeadCreated\\u0000leadContact\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\Lead\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:1:{i:0;s:7:\\\"company\\\";}s:10:\\\"connection\\\";N;s:15:\\\"collectionClass\\\";N;}s:46:\\\"\\u0000App\\\\Notifications\\\\NewLeadCreated\\u0000emailSetting\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:35:\\\"App\\\\Models\\\\EmailNotificationSetting\\\";s:2:\\\"id\\\";i:11;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:10:\\\"\\u0000*\\u0000company\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Company\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"86fa0fd3-0455-4cd7-8c55-5d63ce0fd829\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"}}', 0, NULL, 1768687060, 1768687060),
(23, 'default', '{\"uuid\":\"081e03b0-1d8c-499d-a978-47376e6e9820\",\"displayName\":\"App\\\\Notifications\\\\NewLeadCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:32:\\\"App\\\\Notifications\\\\NewLeadCreated\\\":4:{s:45:\\\"\\u0000App\\\\Notifications\\\\NewLeadCreated\\u0000leadContact\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\Lead\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:1:{i:0;s:7:\\\"company\\\";}s:10:\\\"connection\\\";N;s:15:\\\"collectionClass\\\";N;}s:46:\\\"\\u0000App\\\\Notifications\\\\NewLeadCreated\\u0000emailSetting\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:35:\\\"App\\\\Models\\\\EmailNotificationSetting\\\";s:2:\\\"id\\\";i:11;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:10:\\\"\\u0000*\\u0000company\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Company\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"86fa0fd3-0455-4cd7-8c55-5d63ce0fd829\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\"}}', 0, NULL, 1768687060, 1768687060),
(24, 'default', '{\"uuid\":\"21ff27fb-a2e6-419b-9da6-cf86055de149\",\"displayName\":\"Modules\\\\Webhooks\\\\Jobs\\\\SendWebhook\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Modules\\\\Webhooks\\\\Jobs\\\\SendWebhook\",\"command\":\"O:33:\\\"Modules\\\\Webhooks\\\\Jobs\\\\SendWebhook\\\":5:{s:7:\\\"\\u0000*\\u0000data\\\";a:19:{s:10:\\\"salutation\\\";s:2:\\\"mr\\\";s:11:\\\"client_name\\\";s:14:\\\"Renatus gidion\\\";s:12:\\\"client_email\\\";s:20:\\\"wenstore36@gmail.com\\\";s:4:\\\"note\\\";s:0:\\\"\\\";s:9:\\\"client_id\\\";N;s:10:\\\"lead_owner\\\";s:1:\\\"1\\\";s:12:\\\"company_name\\\";N;s:7:\\\"website\\\";N;s:7:\\\"address\\\";N;s:4:\\\"cell\\\";N;s:6:\\\"office\\\";N;s:4:\\\"city\\\";N;s:5:\\\"state\\\";N;s:7:\\\"country\\\";N;s:11:\\\"postal_code\\\";N;s:6:\\\"mobile\\\";N;s:4:\\\"hash\\\";s:32:\\\"798881b8ba34ecc077113c6c1eb9ad3d\\\";s:22:\\\"client_name_salutation\\\";s:17:\\\"Mr Renatus gidion\\\";s:7:\\\"company\\\";a:65:{s:2:\\\"id\\\";i:1;s:12:\\\"company_name\\\";s:2:\\\"NL\\\";s:8:\\\"app_name\\\";s:3:\\\"NLC\\\";s:13:\\\"company_email\\\";s:16:\\\"info@wolinet.com\\\";s:13:\\\"company_phone\\\";s:13:\\\"+255747003357\\\";s:4:\\\"logo\\\";s:36:\\\"c3b5e36b3c5ed3bd6a9dc4888c6caba1.png\\\";s:10:\\\"light_logo\\\";s:36:\\\"dede4d69da2a5b37bf89dd954872bae1.png\\\";s:7:\\\"favicon\\\";s:36:\\\"d762dab140e3e38c376565eb8238e3fa.png\\\";s:10:\\\"auth_theme\\\";s:5:\\\"light\\\";s:15:\\\"auth_theme_text\\\";s:4:\\\"dark\\\";s:18:\\\"sidebar_logo_style\\\";s:4:\\\"full\\\";s:16:\\\"login_background\\\";s:36:\\\"25de5dacc5f104f4c00a1ec2bfa9f305.png\\\";s:7:\\\"address\\\";s:25:\\\"Your Company address here\\\";s:7:\\\"website\\\";s:28:\\\"https:\\/\\/nlconsultants.co.tz\\/\\\";s:11:\\\"currency_id\\\";i:1;s:8:\\\"timezone\\\";s:20:\\\"Africa\\/Dar_es_Salaam\\\";s:11:\\\"date_format\\\";s:5:\\\"d-m-Y\\\";s:18:\\\"date_picker_format\\\";s:10:\\\"dd-mm-yyyy\\\";s:16:\\\"year_starts_from\\\";s:1:\\\"1\\\";s:13:\\\"moment_format\\\";s:10:\\\"DD-MM-YYYY\\\";s:11:\\\"time_format\\\";s:5:\\\"h:i a\\\";s:6:\\\"locale\\\";s:2:\\\"en\\\";s:8:\\\"latitude\\\";s:11:\\\"26.91243360\\\";s:9:\\\"longitude\\\";s:11:\\\"75.78727090\\\";s:17:\\\"leaves_start_from\\\";s:10:\\\"year_start\\\";s:12:\\\"active_theme\\\";s:7:\\\"default\\\";s:6:\\\"status\\\";s:6:\\\"active\\\";s:15:\\\"last_updated_by\\\";i:1;s:14:\\\"google_map_key\\\";N;s:9:\\\"task_self\\\";s:3:\\\"yes\\\";s:13:\\\"rounded_theme\\\";i:1;s:21:\\\"logo_background_color\\\";s:7:\\\"#2763B0\\\";s:12:\\\"header_color\\\";s:7:\\\"#1D82F5\\\";s:11:\\\"before_days\\\";i:0;s:10:\\\"after_days\\\";i:0;s:11:\\\"on_deadline\\\";s:3:\\\"yes\\\";s:19:\\\"default_task_status\\\";i:1;s:15:\\\"dashboard_clock\\\";i:0;s:26:\\\"ticket_form_google_captcha\\\";i:0;s:24:\\\"lead_form_google_captcha\\\";i:0;s:16:\\\"taskboard_length\\\";i:10;s:19:\\\"datatable_row_limit\\\";i:10;s:19:\\\"allow_client_signup\\\";i:1;s:28:\\\"admin_client_signup_approval\\\";i:0;s:22:\\\"google_calendar_status\\\";s:8:\\\"inactive\\\";s:16:\\\"google_client_id\\\";N;s:20:\\\"google_client_secret\\\";N;s:35:\\\"google_calendar_verification_status\\\";s:12:\\\"non_verified\\\";s:9:\\\"google_id\\\";N;s:4:\\\"name\\\";N;s:5:\\\"token\\\";N;s:4:\\\"hash\\\";s:32:\\\"394e7e14e48027db2d5d9355452f10fe\\\";s:10:\\\"last_login\\\";N;s:3:\\\"rtl\\\";i:0;s:22:\\\"show_new_webhook_alert\\\";i:0;s:7:\\\"pm_type\\\";N;s:12:\\\"pm_last_four\\\";N;s:24:\\\"employee_can_export_data\\\";i:1;s:7:\\\"headers\\\";s:924:\\\"{\\n    \\\"userAgent\\\": \\\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/143.0.0.0 Safari\\/537.36\\\",\\n    \\\"isMobile\\\": false,\\n    \\\"isTablet\\\": false,\\n    \\\"isDesktop\\\": true,\\n    \\\"isBot\\\": false,\\n    \\\"isChrome\\\": true,\\n    \\\"isFirefox\\\": false,\\n    \\\"isOpera\\\": false,\\n    \\\"isSafari\\\": false,\\n    \\\"isEdge\\\": false,\\n    \\\"isInApp\\\": false,\\n    \\\"isIE\\\": false,\\n    \\\"browserName\\\": \\\"Chrome 143\\\",\\n    \\\"browserFamily\\\": \\\"Chrome\\\",\\n    \\\"browserVersion\\\": \\\"143\\\",\\n    \\\"browserVersionMajor\\\": 143,\\n    \\\"browserVersionMinor\\\": 0,\\n    \\\"browserVersionPatch\\\": 0,\\n    \\\"browserEngine\\\": \\\"Blink\\\",\\n    \\\"platformName\\\": \\\"Windows 10\\\",\\n    \\\"platformFamily\\\": \\\"Windows\\\",\\n    \\\"platformVersion\\\": \\\"10\\\",\\n    \\\"platformVersionMajor\\\": 10,\\n    \\\"platformVersionMinor\\\": 0,\\n    \\\"platformVersionPatch\\\": 0,\\n    \\\"isWindows\\\": true,\\n    \\\"isLinux\\\": false,\\n    \\\"isMac\\\": false,\\n    \\\"isAndroid\\\": false,\\n    \\\"deviceFamily\\\": \\\"Unknown\\\",\\n    \\\"deviceModel\\\": \\\"\\\"\\n}\\\";s:11:\\\"register_ip\\\";N;s:16:\\\"location_details\\\";N;s:8:\\\"logo_url\\\";s:85:\\\"http:\\/\\/localhost\\/nl\\/public\\/user-uploads\\/app-logo\\/dede4d69da2a5b37bf89dd954872bae1.png\\\";s:20:\\\"login_background_url\\\";s:93:\\\"http:\\/\\/localhost\\/nl\\/public\\/user-uploads\\/login-background\\/25de5dacc5f104f4c00a1ec2bfa9f305.png\\\";s:18:\\\"moment_date_format\\\";s:10:\\\"DD-MM-YYYY\\\";s:11:\\\"favicon_url\\\";s:84:\\\"http:\\/\\/localhost\\/nl\\/public\\/user-uploads\\/favicon\\/d762dab140e3e38c376565eb8238e3fa.png\\\";}}s:13:\\\"\\u0000*\\u0000webhookFor\\\";s:4:\\\"Lead\\\";s:12:\\\"\\u0000*\\u0000companyId\\\";i:1;s:5:\\\"queue\\\";s:7:\\\"default\\\";s:5:\\\"delay\\\";i:5;}\"}}', 0, NULL, 1768687066, 1768687061);

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_interview_stages`
--

DROP TABLE IF EXISTS `job_interview_stages`;
CREATE TABLE IF NOT EXISTS `job_interview_stages` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `recruit_job_id` bigint UNSIGNED NOT NULL,
  `recruit_interview_stage_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `job_interview_stages_recruit_job_id_foreign` (`recruit_job_id`),
  KEY `jis_recruit_interview_stage_id_foreign` (`recruit_interview_stage_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `job_interview_stages`
--

INSERT INTO `job_interview_stages` (`id`, `recruit_job_id`, `recruit_interview_stage_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '2026-01-14 13:36:51', '2026-01-14 13:36:51'),
(2, 1, 2, '2026-01-14 13:36:51', '2026-01-14 13:36:51'),
(3, 1, 3, '2026-01-14 13:36:51', '2026-01-14 13:36:51');

-- --------------------------------------------------------

--
-- Table structure for table `knowledge_bases`
--

DROP TABLE IF EXISTS `knowledge_bases`;
CREATE TABLE IF NOT EXISTS `knowledge_bases` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `to` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'employee',
  `heading` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_id` int UNSIGNED DEFAULT NULL,
  `description` mediumtext COLLATE utf8mb4_unicode_ci,
  `added_by` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `knowledge_bases_company_id_foreign` (`company_id`),
  KEY `knowledge_bases_category_id_foreign` (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `knowledge_base_files`
--

DROP TABLE IF EXISTS `knowledge_base_files`;
CREATE TABLE IF NOT EXISTS `knowledge_base_files` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `knowledge_base_id` int UNSIGNED NOT NULL,
  `filename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hashname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` text COLLATE utf8mb4_unicode_ci,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `knowledge_base_files_company_id_foreign` (`company_id`),
  KEY `knowledge_base_files_knowledge_base_id_foreign` (`knowledge_base_id`),
  KEY `knowledge_base_files_added_by_foreign` (`added_by`),
  KEY `knowledge_base_files_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `knowledge_categories`
--

DROP TABLE IF EXISTS `knowledge_categories`;
CREATE TABLE IF NOT EXISTS `knowledge_categories` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `knowledge_categories_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `landing_page_settings`
--

DROP TABLE IF EXISTS `landing_page_settings`;
CREATE TABLE IF NOT EXISTS `landing_page_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `hero_heading` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hero_text` text COLLATE utf8mb4_unicode_ci,
  `hero_button_text` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hero_button_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hero_button_2_text` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hero_button_2_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hero_background_image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `features` json DEFAULT NULL,
  `services` json DEFAULT NULL,
  `about` json DEFAULT NULL,
  `objectives` json DEFAULT NULL,
  `stats` json DEFAULT NULL,
  `cta` json DEFAULT NULL,
  `navbar_menu` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `landing_page_settings`
--

INSERT INTO `landing_page_settings` (`id`, `hero_heading`, `hero_text`, `hero_button_text`, `hero_button_link`, `hero_button_2_text`, `hero_button_2_link`, `hero_background_image`, `features`, `services`, `about`, `objectives`, `stats`, `cta`, `navbar_menu`, `created_at`, `updated_at`) VALUES
(1, 'Your Academic Research, Simplified', 'Professional dev content writing services, expert guidance, and comprehensive research support for students.', 'Get Started', 'register', 'Sign In', 'login', NULL, '[{\"icon\": \"fa fa-pen-nib\", \"text\": \"Top-tier academic writers with PhDs and Masters.\", \"title\": \"Expert Writing\"}, {\"icon\": \"fa fa-bolt\", \"text\": \"Meet your deadlines with our prompt delivery.\", \"title\": \"Fast Delivery\"}, {\"icon\": \"fa fa-shield-alt\", \"text\": \"Plagiarism-free and high-quality content guaranteed.\", \"title\": \"Quality Assured\"}, {\"icon\": \"fa fa-headset\", \"text\": \"Always available to assist you with your queries.\", \"title\": \"24/7 Support\"}]', '[{\"icon\": \"fa fa-search\", \"link\": \"#\", \"text\": \"Fresh, impactful titles for your research study.\", \"title\": \"Research Titles\"}, {\"icon\": \"fa fa-file-alt\", \"link\": \"#\", \"text\": \"Clear and convincing proposals to get approved.\", \"title\": \"Research Proposal\"}, {\"icon\": \"fa fa-book\", \"link\": \"#\", \"text\": \"Comprehensive writing support for your final paper.\", \"title\": \"Thesis & Dissertation\"}]', '{\"list\": [\"Expert Consultants\", \"Timely Delivery\", \"Quality Assurance\", \"Professional Support\"], \"image\": \"about-img-circle\", \"content\": \"At NL Consultants, we are dedicated to empowering students and researchers with high-quality research guidance. We simplify the research journey providing practical solutions.\", \"heading\": \"About Us\", \"subheading\": \"Empowering Your Research Journey\"}', '[{\"icon\": \"fa fa-award\", \"text\": \"Helping students achieve their best scores.\", \"title\": \"Academic Excellence\"}, {\"icon\": \"fa fa-globe\", \"text\": \"Making research resources available to all.\", \"title\": \"Accessible Research\"}, {\"icon\": \"fa fa-lightbulb\", \"text\": \"Fostering a culture of continuous improvements.\", \"title\": \"Innovation & Learning\"}, {\"icon\": \"fa fa-hand-holding-heart\", \"text\": \"Guiding you every step of the way.\", \"title\": \"Student Support\"}]', '[{\"label\": \"Research Papers\", \"number\": \"1000+\"}, {\"label\": \"Happy Students\", \"number\": \"500+\"}, {\"label\": \"Expert Writers\", \"number\": \"50+\"}, {\"label\": \"Success Rate\", \"number\": \"99%\"}]', '{\"text\": \"Join 1000+ students who trust NL Consultants for their academic success.\", \"title\": \"Ready to Excel in Your Research?\", \"button_link\": \"register\", \"button_text\": \"Get Started Now\", \"secondary_button_link\": \"#\", \"secondary_button_text\": \"Chat with Us\"}', '[{\"link\": \"#\", \"label\": \"Services\"}, {\"link\": \"#\", \"label\": \"About\"}, {\"link\": \"#\", \"label\": \"Pricing\"}, {\"link\": \"#\", \"label\": \"Contact\"}]', '2026-01-14 09:59:19', '2026-01-14 10:24:48');

-- --------------------------------------------------------

--
-- Table structure for table `language_pack_settings`
--

DROP TABLE IF EXISTS `language_pack_settings`;
CREATE TABLE IF NOT EXISTS `language_pack_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `purchase_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supported_until` timestamp NULL DEFAULT NULL,
  `purchased_on` timestamp NULL DEFAULT NULL,
  `license_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notify_update` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `language_pack_settings`
--

INSERT INTO `language_pack_settings` (`id`, `purchase_code`, `supported_until`, `purchased_on`, `license_type`, `notify_update`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, NULL, NULL, 1, '2026-01-13 22:01:12', '2026-01-13 22:01:12');

-- --------------------------------------------------------

--
-- Table structure for table `language_settings`
--

DROP TABLE IF EXISTS `language_settings`;
CREATE TABLE IF NOT EXISTS `language_settings` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `language_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `language_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('enabled','disabled') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `flag_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_rtl` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `language_settings`
--

INSERT INTO `language_settings` (`id`, `language_code`, `language_name`, `status`, `created_at`, `updated_at`, `flag_code`, `is_rtl`) VALUES
(1, 'en', 'English', 'enabled', NULL, NULL, 'en', 0),
(2, 'ar', 'Arabic', 'disabled', NULL, NULL, 'sa', 1),
(3, 'bg', 'Bulgarian', 'disabled', NULL, NULL, 'bg', 0),
(4, 'th', 'Thai', 'disabled', NULL, NULL, 'th', 0),
(5, 'sr', 'Serbian', 'disabled', NULL, NULL, 'rs', 0),
(6, 'ka', 'Georgian', 'disabled', NULL, NULL, 'ge', 0),
(7, 'de', 'German', 'disabled', NULL, NULL, 'de', 0),
(8, 'es', 'Spanish', 'disabled', NULL, NULL, 'es', 0),
(9, 'et', 'Estonian', 'disabled', NULL, NULL, 'et', 0),
(10, 'fa', 'Farsi', 'disabled', NULL, NULL, 'ir', 1),
(11, 'fr', 'French', 'disabled', NULL, NULL, 'fr', 0),
(12, 'ja', 'Japanese', 'disabled', NULL, NULL, 'jp', 0),
(13, 'el', 'Greek', 'disabled', NULL, NULL, 'gr', 0),
(14, 'hi', 'Hindi', 'disabled', NULL, NULL, 'in', 0),
(15, 'id', 'Indonesian', 'disabled', NULL, NULL, 'id', 0),
(16, 'it', 'Italian', 'disabled', NULL, NULL, 'it', 0),
(17, 'nl', 'Dutch', 'disabled', NULL, NULL, 'nl', 0),
(18, 'pl', 'Polish', 'disabled', NULL, NULL, 'pl', 0),
(19, 'pt', 'Portuguese', 'disabled', NULL, NULL, 'pt', 0),
(20, 'pt-br', 'Portuguese (Brazil)', 'disabled', NULL, NULL, 'br', 0),
(21, 'ro', 'Romanian', 'disabled', NULL, NULL, 'ro', 0),
(22, 'ru', 'Russian', 'disabled', NULL, NULL, 'ru', 0),
(23, 'tr', 'Turkish', 'disabled', NULL, NULL, 'tr', 0),
(24, 'vi', 'Vietnamese', 'disabled', NULL, NULL, 'vn', 0),
(25, 'zh-CN', 'Chinese (S)', 'disabled', NULL, NULL, 'cn', 0),
(26, 'zh-TW', 'Chinese (T)', 'disabled', NULL, NULL, 'cn', 0),
(27, 'sq', 'Albanian', 'disabled', NULL, NULL, 'al', 0),
(28, 'ko', 'korean', 'disabled', NULL, NULL, 'ko', 0);

-- --------------------------------------------------------

--
-- Table structure for table `leads`
--

DROP TABLE IF EXISTS `leads`;
CREATE TABLE IF NOT EXISTS `leads` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `client_id` int DEFAULT NULL,
  `source_id` int DEFAULT NULL,
  `status_id` int DEFAULT NULL,
  `column_priority` int NOT NULL,
  `company_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `website` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `salutation` enum('mr','mrs','miss','dr','sir','madam') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `client_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cell` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `office` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `postal_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `category_id` int UNSIGNED DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `lead_owner` int DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `hash` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `leads_company_id_foreign` (`company_id`),
  KEY `leads_category_id_foreign` (`category_id`),
  KEY `leads_added_by_foreign` (`added_by`),
  KEY `leads_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `leads`
--

INSERT INTO `leads` (`id`, `company_id`, `client_id`, `source_id`, `status_id`, `column_priority`, `company_name`, `website`, `address`, `salutation`, `client_name`, `client_email`, `mobile`, `cell`, `office`, `city`, `state`, `country`, `postal_code`, `note`, `category_id`, `added_by`, `lead_owner`, `last_updated_by`, `hash`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, 2, NULL, 0, NULL, NULL, NULL, 'mr', 'Renatus gidion', 'wenstore36@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 1, 1, 1, '798881b8ba34ecc077113c6c1eb9ad3d', '2026-01-17 18:57:37', '2026-01-17 18:57:37');

-- --------------------------------------------------------

--
-- Table structure for table `lead_agents`
--

DROP TABLE IF EXISTS `lead_agents`;
CREATE TABLE IF NOT EXISTS `lead_agents` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `lead_category_id` int UNSIGNED DEFAULT NULL,
  `status` enum('enabled','disabled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'enabled',
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lead_agents_company_id_foreign` (`company_id`),
  KEY `lead_agents_user_id_foreign` (`user_id`),
  KEY `lead_agents_added_by_foreign` (`added_by`),
  KEY `lead_agents_last_updated_by_foreign` (`last_updated_by`),
  KEY `lead_agents_lead_category_id_foreign` (`lead_category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lead_category`
--

DROP TABLE IF EXISTS `lead_category`;
CREATE TABLE IF NOT EXISTS `lead_category` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `category_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `lead_category_company_id_foreign` (`company_id`),
  KEY `lead_category_added_by_foreign` (`added_by`),
  KEY `lead_category_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lead_custom_forms`
--

DROP TABLE IF EXISTS `lead_custom_forms`;
CREATE TABLE IF NOT EXISTS `lead_custom_forms` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `custom_fields_id` int UNSIGNED DEFAULT NULL,
  `field_display_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `field_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `field_order` int NOT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `required` tinyint(1) NOT NULL DEFAULT '0',
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lead_custom_forms_company_id_foreign` (`company_id`),
  KEY `lead_custom_forms_custom_fields_id_foreign` (`custom_fields_id`),
  KEY `lead_custom_forms_added_by_foreign` (`added_by`),
  KEY `lead_custom_forms_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lead_custom_forms`
--

INSERT INTO `lead_custom_forms` (`id`, `company_id`, `custom_fields_id`, `field_display_name`, `field_name`, `field_order`, `status`, `required`, `added_by`, `last_updated_by`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, 'Name', 'name', 1, 'active', 1, NULL, NULL, NULL, NULL),
(2, 1, NULL, 'Email', 'email', 2, 'active', 0, NULL, NULL, NULL, NULL),
(3, 1, NULL, 'Company Name', 'company_name', 3, 'active', 0, NULL, NULL, NULL, NULL),
(4, 1, NULL, 'Website', 'website', 4, 'active', 0, NULL, NULL, NULL, NULL),
(5, 1, NULL, 'Address', 'address', 5, 'active', 0, NULL, NULL, NULL, NULL),
(6, 1, NULL, 'Mobile', 'mobile', 6, 'active', 0, NULL, NULL, NULL, NULL),
(7, 1, NULL, 'Message', 'message', 7, 'active', 0, NULL, NULL, NULL, NULL),
(8, 1, NULL, 'City', 'city', 1, 'active', 0, NULL, NULL, NULL, NULL),
(9, 1, NULL, 'State', 'state', 2, 'active', 0, NULL, NULL, NULL, NULL),
(10, 1, NULL, 'Country', 'country', 3, 'active', 0, NULL, NULL, NULL, NULL),
(11, 1, NULL, 'Postal Code', 'postal_code', 4, 'active', 0, NULL, NULL, NULL, NULL),
(12, 1, NULL, 'Source', 'source', 8, 'active', 0, NULL, NULL, NULL, NULL),
(13, 1, NULL, 'Product', 'product', 9, 'active', 0, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `lead_follow_up`
--

DROP TABLE IF EXISTS `lead_follow_up`;
CREATE TABLE IF NOT EXISTS `lead_follow_up` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `deal_id` bigint UNSIGNED DEFAULT NULL,
  `remark` longtext COLLATE utf8mb4_unicode_ci,
  `next_follow_up_date` datetime DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `event_id` text COLLATE utf8mb4_unicode_ci,
  `send_reminder` enum('yes','no') COLLATE utf8mb4_unicode_ci DEFAULT 'no',
  `remind_time` text COLLATE utf8mb4_unicode_ci,
  `remind_type` enum('minute','hour','day') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lead_follow_up_added_by_foreign` (`added_by`),
  KEY `lead_follow_up_last_updated_by_foreign` (`last_updated_by`),
  KEY `lead_follow_up_deal_id_foreign` (`deal_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lead_notes`
--

DROP TABLE IF EXISTS `lead_notes`;
CREATE TABLE IF NOT EXISTS `lead_notes` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `lead_id` int UNSIGNED DEFAULT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` tinyint(1) NOT NULL DEFAULT '0',
  `member_id` int UNSIGNED DEFAULT NULL,
  `is_lead_show` tinyint(1) NOT NULL DEFAULT '0',
  `ask_password` tinyint(1) NOT NULL DEFAULT '0',
  `details` text COLLATE utf8mb4_unicode_ci,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lead_notes_lead_id_foreign` (`lead_id`),
  KEY `lead_notes_member_id_foreign` (`member_id`),
  KEY `lead_notes_added_by_foreign` (`added_by`),
  KEY `lead_notes_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lead_pipelines`
--

DROP TABLE IF EXISTS `lead_pipelines`;
CREATE TABLE IF NOT EXISTS `lead_pipelines` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `priority` int NOT NULL DEFAULT '0',
  `label_color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#ff0000',
  `default` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `added_by` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lead_pipelines_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lead_pipelines`
--

INSERT INTO `lead_pipelines` (`id`, `company_id`, `name`, `slug`, `priority`, `label_color`, `default`, `created_at`, `updated_at`, `added_by`) VALUES
(1, 1, 'Sales Pipeline', 'sales-pipeline', 1, '#009EFF', 1, '2026-01-13 19:47:03', '2026-01-13 19:47:03', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `lead_pipeline_stages`
--

DROP TABLE IF EXISTS `lead_pipeline_stages`;
CREATE TABLE IF NOT EXISTS `lead_pipeline_stages` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `lead_pipeline_id` bigint UNSIGNED DEFAULT NULL,
  `pipeline_stages_id` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lead_pipeline_stages_lead_pipeline_id_foreign` (`lead_pipeline_id`),
  KEY `lead_pipeline_stages_pipeline_stages_id_foreign` (`pipeline_stages_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lead_products`
--

DROP TABLE IF EXISTS `lead_products`;
CREATE TABLE IF NOT EXISTS `lead_products` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `deal_id` bigint UNSIGNED DEFAULT NULL,
  `product_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lead_products_product_id_foreign` (`product_id`),
  KEY `lead_products_deal_id_foreign` (`deal_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lead_setting`
--

DROP TABLE IF EXISTS `lead_setting`;
CREATE TABLE IF NOT EXISTS `lead_setting` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `user_id` int UNSIGNED NOT NULL,
  `company_id` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `ticket_round_robin_status` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `lead_setting_company_id_foreign` (`company_id`),
  KEY `lead_setting_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lead_sources`
--

DROP TABLE IF EXISTS `lead_sources`;
CREATE TABLE IF NOT EXISTS `lead_sources` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `lead_sources_type_company_id_unique` (`type`,`company_id`),
  KEY `lead_sources_company_id_foreign` (`company_id`),
  KEY `lead_sources_added_by_foreign` (`added_by`),
  KEY `lead_sources_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lead_sources`
--

INSERT INTO `lead_sources` (`id`, `company_id`, `type`, `added_by`, `last_updated_by`, `created_at`, `updated_at`) VALUES
(1, 1, 'Email', NULL, NULL, NULL, NULL),
(2, 1, 'Google', NULL, NULL, NULL, NULL),
(3, 1, 'Facebook', NULL, NULL, NULL, NULL),
(4, 1, 'Friend', NULL, NULL, NULL, NULL),
(5, 1, 'Direct', NULL, NULL, NULL, NULL),
(6, 1, 'Tv', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `lead_status`
--

DROP TABLE IF EXISTS `lead_status`;
CREATE TABLE IF NOT EXISTS `lead_status` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `priority` int NOT NULL,
  `default` tinyint(1) NOT NULL,
  `label_color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#ff0000',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `lead_status_type_company_id_unique` (`type`,`company_id`),
  KEY `lead_status_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lead_status`
--

INSERT INTO `lead_status` (`id`, `company_id`, `type`, `priority`, `default`, `label_color`, `created_at`, `updated_at`) VALUES
(1, 1, 'pending', 1, 1, '#FFE700', NULL, NULL),
(2, 1, 'in process', 2, 0, '#009EFF', NULL, NULL),
(3, 1, 'done', 3, 0, '#1FAE07', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `lead_user_notes`
--

DROP TABLE IF EXISTS `lead_user_notes`;
CREATE TABLE IF NOT EXISTS `lead_user_notes` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `lead_note_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lead_user_notes_user_id_foreign` (`user_id`),
  KEY `lead_user_notes_lead_note_id_foreign` (`lead_note_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `leaves`
--

DROP TABLE IF EXISTS `leaves`;
CREATE TABLE IF NOT EXISTS `leaves` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `leave_type_id` int UNSIGNED NOT NULL,
  `unique_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `duration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `leave_date` date NOT NULL,
  `reason` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('approved','pending','rejected') COLLATE utf8mb4_unicode_ci NOT NULL,
  `reject_reason` text COLLATE utf8mb4_unicode_ci,
  `paid` tinyint(1) NOT NULL DEFAULT '0',
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `event_id` text COLLATE utf8mb4_unicode_ci,
  `approved_by` int UNSIGNED DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `half_day_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `manager_status_permission` enum('pre-approve','approved') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `approve_reason` text COLLATE utf8mb4_unicode_ci,
  `over_utilized` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `leaves_company_id_foreign` (`company_id`),
  KEY `leaves_user_id_foreign` (`user_id`),
  KEY `leaves_leave_type_id_foreign` (`leave_type_id`),
  KEY `leaves_leave_date_index` (`leave_date`),
  KEY `leaves_added_by_foreign` (`added_by`),
  KEY `leaves_last_updated_by_foreign` (`last_updated_by`),
  KEY `leaves_approved_by_foreign` (`approved_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `leave_files`
--

DROP TABLE IF EXISTS `leave_files`;
CREATE TABLE IF NOT EXISTS `leave_files` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `leave_id` int UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `leave_files_company_id_foreign` (`company_id`),
  KEY `leave_files_user_id_foreign` (`user_id`),
  KEY `leave_files_leave_id_foreign` (`leave_id`),
  KEY `leave_files_added_by_foreign` (`added_by`),
  KEY `leave_files_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `leave_settings`
--

DROP TABLE IF EXISTS `leave_settings`;
CREATE TABLE IF NOT EXISTS `leave_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `manager_permission` enum('pre-approve','approved','cannot-approve') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pre-approve',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `leave_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `leave_settings`
--

INSERT INTO `leave_settings` (`id`, `company_id`, `manager_permission`, `created_at`, `updated_at`) VALUES
(1, 1, 'pre-approve', '2026-01-13 19:47:03', '2026-01-13 19:47:03');

-- --------------------------------------------------------

--
-- Table structure for table `leave_types`
--

DROP TABLE IF EXISTS `leave_types`;
CREATE TABLE IF NOT EXISTS `leave_types` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `type_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_of_leaves` double NOT NULL DEFAULT '5',
  `paid` tinyint(1) NOT NULL DEFAULT '1',
  `monthly_limit` decimal(10,2) NOT NULL DEFAULT '0.00',
  `effective_after` int DEFAULT NULL,
  `effective_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unused_leave` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `encashed` tinyint(1) NOT NULL,
  `allowed_probation` tinyint(1) NOT NULL,
  `allowed_notice` tinyint(1) NOT NULL,
  `gender` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `marital_status` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `department` longtext COLLATE utf8mb4_unicode_ci,
  `designation` longtext COLLATE utf8mb4_unicode_ci,
  `role` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `leavetype` enum('monthly','yearly') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `over_utilization` enum('not_allowed','allow_paid','allow_unpaid') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'not_allowed',
  PRIMARY KEY (`id`),
  KEY `leave_types_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `leave_types`
--

INSERT INTO `leave_types` (`id`, `company_id`, `type_name`, `color`, `no_of_leaves`, `paid`, `monthly_limit`, `effective_after`, `effective_type`, `unused_leave`, `encashed`, `allowed_probation`, `allowed_notice`, `gender`, `marital_status`, `department`, `designation`, `role`, `created_at`, `updated_at`, `deleted_at`, `leavetype`, `over_utilization`) VALUES
(1, 1, 'Casual', '#16813D', 5, 1, 0.00, NULL, NULL, 'carry forward', 0, 0, 0, '[\"male\",\"female\",\"others\"]', '[\"single\",\"married\",\"widower\",\"widow\",\"separate\",\"divorced\",\"engaged\"]', '[1]', '[1]', '[1,2]', '2026-01-13 19:47:02', '2026-01-14 13:23:17', NULL, 'yearly', 'not_allowed'),
(2, 1, 'Sick', '#DB1313', 5, 1, 0.00, NULL, NULL, 'carry forward', 0, 0, 0, '[\"male\",\"female\",\"others\"]', '[\"single\",\"married\",\"widower\",\"widow\",\"separate\",\"divorced\",\"engaged\"]', '[1]', '[1]', '[1,2]', '2026-01-13 19:47:02', '2026-01-14 13:23:18', NULL, 'yearly', 'not_allowed'),
(3, 1, 'Earned', '#B078C6', 5, 1, 0.00, NULL, NULL, 'carry forward', 0, 0, 0, '[\"male\",\"female\",\"others\"]', '[\"single\",\"married\",\"widower\",\"widow\",\"separate\",\"divorced\",\"engaged\"]', '[1]', '[1]', '[1,2]', '2026-01-13 19:47:02', '2026-01-14 13:23:18', NULL, 'yearly', 'not_allowed');

-- --------------------------------------------------------

--
-- Table structure for table `letters`
--

DROP TABLE IF EXISTS `letters`;
CREATE TABLE IF NOT EXISTS `letters` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `template_id` int UNSIGNED NOT NULL,
  `creator_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `top` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `right` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `left` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bottom` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `letters_company_id_foreign` (`company_id`),
  KEY `letters_user_id_foreign` (`user_id`),
  KEY `letters_template_id_foreign` (`template_id`),
  KEY `letters_creator_id_foreign` (`creator_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `letter_settings`
--

DROP TABLE IF EXISTS `letter_settings`;
CREATE TABLE IF NOT EXISTS `letter_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `purchase_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supported_until` timestamp NULL DEFAULT NULL,
  `purchased_on` timestamp NULL DEFAULT NULL,
  `notify_update` tinyint(1) NOT NULL DEFAULT '1',
  `license_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `letter_settings`
--

INSERT INTO `letter_settings` (`id`, `purchase_code`, `supported_until`, `purchased_on`, `notify_update`, `license_type`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, NULL, 1, NULL, '2026-01-13 21:38:05', '2026-01-13 21:38:05');

-- --------------------------------------------------------

--
-- Table structure for table `letter_templates`
--

DROP TABLE IF EXISTS `letter_templates`;
CREATE TABLE IF NOT EXISTS `letter_templates` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `letter_templates_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `login_expiries`
--

DROP TABLE IF EXISTS `login_expiries`;
CREATE TABLE IF NOT EXISTS `login_expiries` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `expiry_date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `log_time_for`
--

DROP TABLE IF EXISTS `log_time_for`;
CREATE TABLE IF NOT EXISTS `log_time_for` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `log_time_for` enum('project','task') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'project',
  `auto_timer_stop` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `approval_required` tinyint(1) NOT NULL,
  `tracker_reminder` tinyint(1) NOT NULL,
  `timelog_report` tinyint(1) NOT NULL,
  `daily_report_roles` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `time` time DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `log_time_for_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `log_time_for`
--

INSERT INTO `log_time_for` (`id`, `company_id`, `log_time_for`, `auto_timer_stop`, `approval_required`, `tracker_reminder`, `timelog_report`, `daily_report_roles`, `created_at`, `updated_at`, `time`) VALUES
(1, 1, 'project', 'no', 0, 0, 0, NULL, '2026-01-13 19:47:02', '2026-01-13 19:47:02', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ltm_translations`
--

DROP TABLE IF EXISTS `ltm_translations`;
CREATE TABLE IF NOT EXISTS `ltm_translations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `status` int NOT NULL DEFAULT '0',
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `group` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mention_users`
--

DROP TABLE IF EXISTS `mention_users`;
CREATE TABLE IF NOT EXISTS `mention_users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `task_comment_id` int UNSIGNED DEFAULT NULL,
  `task_note_id` int UNSIGNED DEFAULT NULL,
  `task_id` int UNSIGNED DEFAULT NULL,
  `project_id` int UNSIGNED DEFAULT NULL,
  `project_note_id` int UNSIGNED DEFAULT NULL,
  `discussion_id` int UNSIGNED DEFAULT NULL,
  `ticket_id` int UNSIGNED DEFAULT NULL,
  `event_id` int UNSIGNED DEFAULT NULL,
  `user_chat_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `discussion_reply_id` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `mention_users_task_comment_id_foreign` (`task_comment_id`),
  KEY `mention_users_task_note_id_foreign` (`task_note_id`),
  KEY `mention_users_task_id_foreign` (`task_id`),
  KEY `mention_users_project_id_foreign` (`project_id`),
  KEY `mention_users_project_note_id_foreign` (`project_note_id`),
  KEY `mention_users_discussion_id_foreign` (`discussion_id`),
  KEY `mention_users_user_id_foreign` (`user_id`),
  KEY `mention_users_discussion_reply_id_foreign` (`discussion_reply_id`),
  KEY `mention_users_ticket_id_foreign` (`ticket_id`),
  KEY `mention_users_event_id_foreign` (`event_id`),
  KEY `mention_users_user_chat_id_foreign` (`user_chat_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

DROP TABLE IF EXISTS `menus`;
CREATE TABLE IF NOT EXISTS `menus` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `menu_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `translate_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `route` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `module` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `setting_menu` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `menu_settings`
--

DROP TABLE IF EXISTS `menu_settings`;
CREATE TABLE IF NOT EXISTS `menu_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `main_menu` longtext COLLATE utf8mb4_unicode_ci,
  `default_main_menu` longtext COLLATE utf8mb4_unicode_ci,
  `setting_menu` longtext COLLATE utf8mb4_unicode_ci,
  `default_setting_menu` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `message_settings`
--

DROP TABLE IF EXISTS `message_settings`;
CREATE TABLE IF NOT EXISTS `message_settings` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `allow_client_admin` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `allow_client_employee` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `restrict_client` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `send_sound_notification` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `message_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `message_settings`
--

INSERT INTO `message_settings` (`id`, `company_id`, `allow_client_admin`, `allow_client_employee`, `restrict_client`, `created_at`, `updated_at`, `send_sound_notification`) VALUES
(1, 1, 'no', 'no', 'no', '2026-01-13 19:47:02', '2026-01-13 19:47:02', 0);

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=438 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2018_01_01_000000_create_worksuite_new_table', 1),
(2, '2022_07_04_111754_add_project_short_code_column_project_table', 1),
(3, '2022_07_14_063826_contract_templates', 1),
(4, '2022_07_22_042424_create_proposal_templates_table', 1),
(5, '2022_07_28_043824_add_export_column_custom_fields_table', 1),
(6, '2022_08_03_101616_create_event_files_table', 1),
(7, '2022_08_12_000000_create_other_migration_till_date_table', 1),
(8, '2022_08_13_070443_add_task_unique_id_column_tasks_table', 1),
(9, '2022_08_18_120924_create_task_settings_table', 1),
(10, '2022_08_19_100314_add_leave_widget_in_dashboard_widget_table', 1),
(11, '2022_08_19_115209_create_project_status_settings_table', 1),
(12, '2022_08_22_104028_knowledge_heading_missing', 1),
(13, '2022_08_23_065943_change_status_type_projects_table', 1),
(14, '2022_08_24_122345_add_lead_widget_in_dashboard_widget_table', 1),
(15, '2022_08_25_085025_add_other_location_to_attendances_table', 1),
(16, '2022_08_25_123713_add_work_from_home_widget_in_dashboard_widgets_table', 1),
(17, '2022_08_26_042542_remove_on_delete_cascade_from_invoice_recurring_id_to_invoices', 1),
(18, '2022_08_26_053139_add_parent_id_column_designation_table', 1),
(19, '2022_08_29_064339_add_added_by_to_project_template', 1),
(20, '2022_08_29_103443_add_flag_code_column_to_language_settings', 1),
(21, '2022_09_00_000000_create_company_table', 1),
(22, '2022_09_01_000000_add_company_id_in_all_table', 1),
(23, '2022_09_01_060824_create_appreciations_table', 1),
(24, '2022_09_01_083053_create_global_settings_table', 1),
(25, '2022_09_02_151515_create_flags_table', 1),
(26, '2022_09_05_064405_add_miro_board_column_in_project_table', 1),
(27, '2022_09_07_172743_add_lead_status_column_to_permissions', 1),
(28, '2022_09_13_075642_add_customised_permission_column', 1),
(29, '2022_09_13_075642_create_leave_settings_table', 1),
(30, '2022_09_16_071005_add_headcount_and_joining_vs_attrition_widget_in_dashboard_widget_table', 1),
(31, '2022_09_16_105720_update_permission_of_client_and_employee_document', 1),
(32, '2022_09_19_124014_add_delete_approve_leave_in_permission_table', 1),
(33, '2022_09_20_045836_add_bank_account_module_in_module_table', 1),
(34, '2022_09_23_053942_update_type_of_hsn_sac_code_to_proposal_template_items', 1),
(35, '2022_09_23_181722_add_approve_reason_column_to_leaves_table', 1),
(36, '2022_10_09_155207_add_custom_year_to_companies_table', 1),
(37, '2022_10_31_130459_order_with_order_number', 1),
(38, '2022_11_03_115958_add_auto_clock_in_location_to_attendance_settings_table', 1),
(39, '2022_11_16_122431_add_contract_note_to_contracts_table', 1),
(40, '2022_11_23_070556_show_new_webhook_alert', 1),
(41, '2022_11_25_083742_add_company_id_for_null_values', 1),
(42, '2022_12_01_070705_create_leave_files_table', 1),
(43, '2022_12_05_062331_create_emoji_address_ticket_widget_table', 1),
(44, '2022_12_12_113800_add_wasabi_hash_test_payfast', 1),
(45, '2022_12_13_071454_add_currency_id_in_currency_format_table', 1),
(46, '2022_12_13_112213_add_new_fields_in_employee_details_table', 1),
(47, '2022_12_28_112213_add_new_fields_in_companies_table', 1),
(48, '2022_12_29_061634_add_column_in_invoice_table', 1),
(49, '2022_12_29_084526_create_subscriptions_table', 1),
(50, '2022_12_30_045028_add_number_separator_to_invoice_settings_table', 1),
(51, '2022_12_30_090615_move_google_map_key', 1),
(52, '2023_01_05_084453_add_column_in_log_time_table', 1),
(53, '2023_01_09_162235_create_estimate_templates_table', 1),
(54, '2023_01_20_052539_create_unit_types_table', 1),
(55, '2023_01_23_122023_add_column_in_invoice_recurring_table', 1),
(56, '2023_01_31_072924_add_settings_to_email_notification_settings', 1),
(57, '2023_02_01_085841_add_company_sign_contracts_table', 1),
(58, '2023_02_04_064358_create_lead_products_table', 1),
(59, '2023_02_07_122807_create_quick_books_settings_table', 1),
(60, '2023_02_09_083357_create_passprt_and_visa_table', 1),
(61, '2023_02_13_045833_add_report_column_in_log_time_table', 1),
(62, '2023_02_15_045950_add_unit_id_orders_table', 1),
(63, '2023_02_15_121548_add_data_in_ticket_custom_forms_table', 1),
(64, '2023_02_17_052112_add_permissions_for_lead_report', 1),
(65, '2023_02_27_081104_add_column_in_leave_type_table', 1),
(66, '2023_03_16_105629_add_manage_ticket_group_field_in_permission_table', 1),
(67, '2023_03_17_045842_lead_custom_field', 1),
(68, '2023_03_21_090422_add_order_prefix_in_invoice_settings_table', 1),
(69, '2023_03_21_095340_add_column_in_attendance_setting_table', 1),
(70, '2023_03_23_064221_add_country_phonecode_column_in_users_table', 1),
(71, '2023_03_24_073030_add_payment_columns_in_invoices_table', 1),
(72, '2023_03_24_081626_add_permission_for_sales_report', 1),
(73, '2023_03_29_072032_create_order_carts_table', 1),
(74, '2023_03_29_090137_create_custom_link_settings_table', 1),
(75, '2023_03_31_123237_fix_timelog_project_id', 1),
(76, '2023_04_03_132318_fix_invoice_units', 1),
(77, '2023_04_04_101429_google_calendar_keys_move_to_global_settings', 1),
(78, '2023_04_11_083659_add_bank_column_in_recurring_invoice_table', 1),
(79, '2023_04_11_101429_task_hash_insert_in_task_table', 1),
(80, '2023_04_12_073033_add_contract_setting_permission', 1),
(81, '2023_04_17_085738_add_visible_column_in_custom_fields_table', 1),
(82, '2023_04_18_061829_add_file_column_in_employee_shift_schedules_table', 1),
(83, '2023_04_18_124728_create_mention_users_table', 1),
(84, '2023_04_19_100128_add_auth_theme_text_to_global_settings_table', 1),
(85, '2023_04_27_082330_create_invoice_files_table', 1),
(86, '2023_05_02_100907_fix_bug', 1),
(87, '2023_05_16_083058_add_ids_in_mention_users_table', 1),
(88, '2023_05_16_085400_remove_translations', 1),
(89, '2023_05_16_114755_file_upload_to_s3', 1),
(90, '2023_05_31_052844_add_user_chat_id_in_mention_users_table', 1),
(91, '2023_06_12_094139_fix_file_upload_to_s3', 1),
(92, '2023_06_28_120547_alter_description_column_in_expenses_table', 1),
(93, '2023_07_10_064057_add_shift_assign_notification_setting', 1),
(94, '2023_09_05_111736_employee_can_export_data_tabled', 1),
(95, '2023_09_12_062223_create_ticket_activities_table', 1),
(96, '2023_09_25_055948_add_column_for_number_with_prefix', 1),
(97, '2023_10_12_043341_fix_estimate_item_images_column', 1),
(98, '2023_10_12_125041_fix_greek_language', 1),
(99, '2023_10_25_073702_add_new_language_bg_and_id', 1),
(100, '2023_10_27_071930_repeat_event_parnet_id', 1),
(101, '2023_10_31_102848_add_email_to_global_setting', 1),
(102, '2023_11_08_123050_add_e_invoice_column_to_client_details', 1),
(103, '2023_11_21_112750_add_permissions_for_leave_reports', 1),
(104, '2023_11_23_065925_alter_sign_date_contracts', 1),
(105, '2023_11_27_081917_add_email_verified_setting', 1),
(106, '2023_12_04_113645_add_other_information_to_invoice_settings_table', 1),
(107, '2023_12_05_062223_create_lead_contract_table', 1),
(108, '2023_12_19_091940_change_column_type_in_order_items_table', 1),
(109, '2023_12_19_091940_purchase_on_setting_table', 1),
(110, '2023_12_26_102738_add_project_column_in_orders_table', 1),
(111, '2023_12_29_110515_add_view_project_orders_field_in_permission_table', 1),
(112, '2024_01_11_113519_update_marital_status_enum', 1),
(113, '2024_01_24_105920_add_column_sku_in_order_items_table', 1),
(114, '2024_01_29_052114_lead_changes', 1),
(115, '2024_02_02_082817_add_column_tax_name_in_client_details_table', 1),
(116, '2024_02_02_114946_lead-files_changes_for_deals', 1),
(117, '2024_02_02_213519_update_deal_followup', 1),
(118, '2024_02_04_074746_add_column_host_and_status_in_events_table', 1),
(119, '2024_02_07_213519_update_user_lead_board_setting', 1),
(120, '2024_02_07_213519_update_users_header_ip', 1),
(121, '2024_02_13_094338_add_soft_delete_table_leave_types', 1),
(122, '2024_02_14_094339_employee_leave_quota_changes', 1),
(123, '2024_02_19_062223_create_deal_notes_table', 1),
(124, '2024_03_05_213519_update_users_headers', 1),
(125, '2024_03_07_100454_add_column_in_users_table', 1),
(126, '2024_03_08_091320_create_deal_histories_table', 1),
(127, '2024_03_12_065738_add_columns_fix_to_holidays_table', 1),
(128, '2024_03_18_041113_add_owned_permission_to_edit_delete_sub_tasks_table', 1),
(129, '2024_03_22_104517_create_qrcode_table', 1),
(130, '2024_03_22_125152_add_columns_to_attendance_settings_table', 1),
(131, '2024_03_29_054907_add_webhook_secret_razorpay', 1),
(132, '2024_04_15_112542_add_location_details', 1),
(133, '2024_04_15_112542_password_encrypt', 1),
(134, '2024_04_17_064540_add_add_to_budget_column_in_proj_table', 1),
(135, '2024_04_18_105848_create_employee_activity_table', 1),
(136, '2024_04_22_065735_add_notification_in_notification_settings_table', 1),
(137, '2024_04_23_082735_modify_column_in_deals_table', 1),
(138, '2024_04_29_123208_add_column_type_in_ticket_replies_table', 1),
(139, '2024_04_29_124448_create_ticket_reply_users_table', 1),
(140, '2024_05_03_062538_lead_contact_view_permission_changes_to_all_and_none', 1),
(141, '2024_05_03_102713_update_exchange_rate_in_expenses_table', 1),
(142, '2024_05_06_050805_modify_lead_notes_table', 1),
(143, '2024_05_06_084949_create_employee_leave_quota_histories_table', 1),
(144, '2024_05_16_135801_create_lead_setting_table', 1),
(145, '2024_05_23_050905_modify_shift_schedule_table', 1),
(146, '2024_05_24_054942_add_column_sku_in_products_table', 1),
(147, '2024_05_24_054942_daily-schedule-hide', 1),
(148, '2024_05_30_062721_add_added_by_column_in_lead_pipelines_table', 1),
(149, '2024_05_30_114047_add_rtl_to_language_settings', 1),
(150, '2024_05_31_044253_deal_pipeline_and_manage_deal_stage_permission_remove', 1),
(151, '2024_05_31_120806_remove_duplicate_permission_upsert', 1),
(152, '2024_06_03_062841_add_company_address_id_to_employee_details_table', 1),
(153, '2024_06_04_083820_modify_status_column_in_pending_invoice_table', 1),
(154, '2024_06_04_113803_add_notification_in_notification_setting_table', 1),
(155, '2024_06_05_051512_add_ticket_round_robin_status_to_lead_settings_table', 1),
(156, '2024_06_05_101518_add_half_day_type_to_attendances_table', 1),
(157, '2024_06_06_085555_change_lead_contact_permission_all_added_owned_both_none', 1),
(158, '2024_06_11_063115_create_project_departments_table', 1),
(159, '2024_06_12_105831_project_time_log_null_entries_on_task_soft_delete', 1),
(160, '2024_06_14_105841_add_column_in_leavetype_and_employeeleavequota_table', 1),
(161, '2024_06_19_110315_upfate_default_shift_time', 1),
(162, '2024_06_20_044837_add_column_in_holiday_table', 1),
(163, '2024_06_21_070747_create_estimate_requests_table', 1),
(164, '2024_06_21_093830_add_column_in_projects', 1),
(165, '2024_06_21_113438_create_gantt_links_table', 1),
(166, '2024_06_25_043142_create_shift_rotation_table', 1),
(167, '2024_06_25_044434_create_shift_rotation_sequence_table', 1),
(168, '2024_06_25_044638_update_employeeleavequota_table', 1),
(169, '2024_06_26_105345_create_automate_shifts_table', 1),
(170, '2024_06_27_080827_insert_row_in_taskboard_column', 1),
(171, '2024_07_01_045113_update_phonecode_for_republic_democreatic_congo_kinshasa', 1),
(172, '2024_07_01_115253_add_estimate_request_permission_and_request_number', 1),
(173, '2024_07_01_122207_create_rotation_automate_log', 1),
(174, '2024_07_03_105326_change_holiday_permission_for_employee', 1),
(175, '2024_07_04_125225_add_estimate_request_prefix_to_invoice_settings', 1),
(176, '2024_07_09_083337_add_proposal_prefix_to_invoice_settings', 1),
(177, '2024_07_10_085653_update_currency_exchangerate_and_invoives', 1),
(178, '2024_07_11_103437_create_remove_old_device_user_table', 1),
(179, '2024_07_12_053537_change_datatype_of_approvalsend_column', 1),
(180, '2024_07_22_051342_update_module_setting', 1),
(181, '2024_07_22_114153_add_leave_type_impact_to_employee_leave_quotas_table', 1),
(182, '2024_07_23_052746_create_ticket_settings_for_agents', 1),
(183, '2024_07_26_080201_add_timestamps_to_leave_types_table', 1),
(184, '2024_07_31_115255_update_taskboard_column', 1),
(185, '2024_07_31_12573412_insert_ticket_setting', 1),
(186, '2024_08_01_121908_update_null_leavetype_to_yearly', 1),
(187, '2024_08_08_063009_update_proposal_prefix_issue', 1),
(188, '2024_08_09_081908_add_twitter_id_to_users_table', 1),
(189, '2024_08_12_121751_pending_and_negative_leaves_settlement', 1),
(190, '2024_08_13_050249_add_column_in_event', 1),
(191, '2024_08_13_071923_add_column_to_employee_shift_rotations_table', 1),
(192, '2024_08_22_101139_add_lead_permissions', 1),
(193, '2024_08_27_043137_cleanup_deleted_ticket_data', 1),
(194, '2024_08_27_051140_cleanup_deleted_task_data', 1),
(195, '2024_08_27_093025_add_over_utilization_column_leave_types', 1),
(196, '2024_08_27_124352_fix_leave_paid_status', 1),
(197, '2024_08_28_072957_add_flexible_shift_column', 1),
(198, '2024_09_05_051501_change_title_field_nullabe_to_deal_notes_table', 1),
(199, '2024_09_06_093758_create_promotions_table', 1),
(200, '2024_09_11_060652_fix_flexible_shift_columns', 1),
(201, '2024_09_11_121116_create_table_invoice_payment_details_table', 1),
(202, '2024_09_11_123540_add_column_in_project_templates_task_table', 1),
(203, '2024_09_12_044645_remove_on_delete_cascade_from_created_by_to_tasks', 1),
(204, '2024_09_12_085411_add_invoice_payment_id_to_invoices_table', 1),
(205, '2024_09_13_060425_add_promotion_permission', 1),
(206, '2024_09_13_092310_add_field_order_column_in_order_items_table', 1),
(207, '2024_09_13_114425_create_notice_files_table', 1),
(208, '2024_09_16_093352_add_sign_by_contracts_table', 1),
(209, '2024_09_19_122038_update_expense_exchange_rate_column_value', 1),
(210, '2024_09_23_081839_alter_data_type_of_task_table_columns', 1),
(211, '2024_10_01_055853_change_price_type_of_expense', 1),
(212, '2024_10_04_043201_cleanup_deleted_leaves_data', 1),
(213, '2024_10_15_082340_update_halfday_mark_time_for_day_off_shifts', 1),
(214, '2024_10_18_051921_update_bank_account_type_value', 1),
(215, '2024_10_19_092843_recalculate_leaves', 1),
(216, '2024_10_24_064017_add_followups_widget_in_dashboard_widgets_table', 1),
(217, '2024_10_25_084453_update_attendancesetting_halfday_mark_time_field', 1),
(218, '2024_10_28_090541_update_company_date_format', 1),
(219, '2024_11_04_093951_add_orders_module_in_custom_fields', 1),
(220, '2024_11_04_121543_add_deal_stage_from_id_to_deal_histories', 1),
(221, '2024_11_05_051148_image_offline_payment', 1),
(222, '2024_11_05_051148_update_task_short_code', 1),
(223, '2024_11_05_082725_add_client_id_column_in_client_contanct_table', 1),
(224, '2024_11_21_104656_update_attendance_setting', 1),
(225, '2024_11_27_115857_add_attendance_type_to_attendance_table', 1),
(226, '2024_12_03_090714_add_company_id_milestone', 1),
(227, '2024_12_03_115823_company_id_milestone', 1),
(228, '2024_12_03_115823_leave_duration_issue_for_unique_id_in_leaves_table', 1),
(229, '2024_12_11_101438_add_beams_push_notification_settings', 1),
(230, '2024_12_17_112002_create_weekly_timesheets_table', 1),
(231, '2024_12_17_112758_create_weekly_timesheet_entries_table', 1),
(232, '2024_12_20_105535_fix_client_entries', 1),
(233, '2024_12_23_101514_alter_client_contact_table', 1),
(234, '2024_12_24_064941_add_weekly_timesheet_id_column', 1),
(235, '2025_01_10_214004_fix_shift_null_time_in_schedule', 1),
(236, '2025_01_24_095318_add_column_in_lead_category_table', 1),
(237, '2025_01_24_100609_alter_lead_category_is_default_column', 1),
(238, '2025_02_03_071444_alter_estimate_table', 1),
(239, '2025_02_04_111756_add_leaves_to_reimburse_column', 1),
(240, '2025_02_11_095704_cleanup_deleted_event_data', 1),
(241, '2025_02_25_055853_designation_delete_employee_details', 1),
(242, '2025_03_11_052951_alter_discussion_replies_table', 1),
(243, '2025_04_22_045326_add_company_id_to_employee_shift_schedules_table', 1),
(244, '2025_05_05_065353_add_view_project_estimates_permission', 1),
(245, '2025_05_07_092341_add_is_description_column_in_ticket_replies_table', 1),
(246, '2025_05_12_045327_add_project_require_column_tasks_settings_table', 1),
(247, '2025_05_12_092011_update_proposal_items_table', 1),
(248, '2025_05_12_105705_add_orders_module_in_custom_field_group_table', 1),
(249, '2025_05_12_122157_alter_attendance_table_for_clockout_time_location', 1),
(250, '2025_05_14_063157_update_estimate_items_table', 1),
(251, '2025_05_14_070628_update_invoice_items_table', 1),
(252, '2025_05_14_071406_update_recurring_invoice_items_table', 1),
(253, '2025_05_14_121050_update_order_items_table', 1),
(254, '2025_05_14_124120_update_proposal_template_items_table', 1),
(255, '2025_05_22_120806_add_manage_recurring_task_permission', 1),
(256, '2025_05_22_120815_add_manage_recurring_event_permission', 1),
(257, '2025_05_28_072917_create_project_template_milestone_table', 1),
(258, '2025_05_29_052859_create_project_subcategory_table', 1),
(259, '2025_05_29_121227_add_sub_category_column_in_projects_and_projects_templates_table', 1),
(260, '2025_06_05_072931_add_milestone_id_in_project_tempalte_task_table', 1),
(261, '2025_06_19_122019_alter_project_timelog_table', 1),
(262, '2025_06_25_082343_alter_deal_table', 1),
(263, '2025_06_25_123824_alter_invoices_table', 1),
(264, '2025_06_27_095821_add_events_module_in_custom_field_group_table', 1),
(265, '2025_07_02_112113_alter_promotions_table', 1),
(266, '2025_07_10_125150_alter_promotions_table', 1),
(267, '2019_12_14_000001_create_personal_access_tokens_table', 2),
(268, '2020_01_31_121040_api_settings', 2),
(269, '2020_02_01_085612_create_devices_table', 2),
(270, '2020_04_09_071616_update_rest_setting_firebase', 2),
(271, '2021_01_05_121040_application_settings', 2),
(272, '2021_09_15_123557_add_owned_by_columns_rest_api_settings', 2),
(273, '2022_09_02_000000_add_company_id_restapi_module_table', 2),
(274, '2023_11_02_094141_restapi_notify_update_global_settings', 2),
(275, '2023_11_28_094141_rest_license_type_update_global_settings', 2),
(276, '2023_12_19_091940_purchased_on_rest_setting_table', 2),
(277, '2023_11_03_071005_create_e_invoice_settings_table', 3),
(278, '2023_11_03_114439_create_e_invoice_company_settings_table', 3),
(279, '2023_11_07_105245_add_country_in_bussiness_address', 3),
(280, '2023_11_28_094141_e_invoice_license_type_update_global_settings', 3),
(281, '2023_12_19_091940_purchased_on_einvoice_setting_table', 3),
(282, '2025_07_14_062501_create_project_label_list_table', 4),
(283, '2025_07_14_094848_add_project_label_permission_table', 4),
(284, '2025_08_04_072233_add_last_activity_to_users_table', 4),
(285, '2025_09_11_115809_modify_calculate_task_progress_field_in_projects_table', 4),
(286, '2025_10_01_084513_add_alias_column_to_project_status_settings_table', 4),
(287, '2025_10_08_122746_add_sort_code_column_to_bank_accounts_table', 4),
(288, '2025_10_09_060310_create_employee_document_expiries_table', 4),
(289, '2025_10_10_051650_add_documents_widget_to_dashboard', 4),
(290, '2025_10_10_065327_add_documents_widget_to_admin_dashboard', 4),
(291, '2025_10_16_063657_add_alert_before_months_to_immigration_tables', 4),
(292, '2025_11_06_065342_add_view_employee_menu_permission', 4),
(293, '2023_11_15_041005_create_letter_global_settings_table', 5),
(294, '2023_11_15_050543_create_letter_templates_table', 5),
(295, '2023_11_15_081011_create_letters_table', 5),
(296, '2023_11_16_161803_add_letter_module_modules_table', 5),
(297, '2020_07_07_085510_create_twilio_settings_table', 6),
(298, '2020_07_07_105427_add_send_twilio_column_email_notification_table', 6),
(299, '2021_06_16_123557_add_owned_by_columns_sms_settings', 6),
(300, '2021_10_21_063316_add_allowed_permissions', 6),
(301, '2021_12_13_165351_add_telegram_columns_settings', 6),
(302, '2022_03_29_090843_create_sms_notification_settings_table', 6),
(303, '2022_09_02_000000_add_company_id_sms_module_table', 6),
(304, '2023_07_20_165420_add_telegram_columns_settings', 6),
(305, '2023_09_29_143720_add_telegram_columns_settings', 6),
(306, '2023_11_02_094141_sms_notify_update_global_settings', 6),
(307, '2023_11_28_094141_sms_license_type_update_global_settings', 6),
(308, '2023_12_19_091940_purchased_on_sms_setting_table', 6),
(309, '2023_10_17_073008_create_webhooks_global_settings_table', 7),
(310, '2023_11_07_073008_create_webhooks_settings_table', 7),
(311, '2023_11_08_073008_create_webhook_logs_table', 7),
(312, '2023_11_09_083125_create_webhooks_requests_table', 7),
(313, '2023_11_21_092115_add_webhooks_module', 7),
(314, '2023_11_28_094141_webhooks_license_type_update_global_settings', 7),
(315, '2023_12_19_091940_purchased_on_webhooks_setting_table', 7),
(316, '2024_01_16_091940_add_company_id_to_webhooks_logs_table', 7),
(317, '2020_09_01_051350_create_zoom_meetings_table', 8),
(318, '2020_09_01_074717_create_user_zoom_meeting_table', 8),
(319, '2020_09_07_100311_create_zoomsetting_table', 8),
(320, '2020_10_08_131930_create_zoom_module_permissions_and_module_setting', 8),
(321, '2020_10_22_074251_add_meeting_app_column_settings_table', 8),
(322, '2020_10_26_084054_add_columns_zoom_meetings_table', 8),
(323, '2020_11_06_042430_add_purchase_code_column_zoom_settings', 8),
(324, '2020_12_17_101924_create_zoom_category_table', 8),
(325, '2020_12_17_113841_add_category_id_zoom_meetings_table', 8),
(326, '2021_08_28_123557_add_owned_by_columns_zoom', 8),
(327, '2022_04_20_170146_add_admin_permissions', 8),
(328, '2022_09_01_000000_create_zoom_global_settings', 8),
(329, '2022_09_02_000000_add_company_id_zoom_module_table', 8),
(330, '2023_01_06_072523_create_zoom_meeting_notes_table', 8),
(331, '2023_01_24_102526_add_secret_token_coloumn_in_zoom_setting_table', 8),
(332, '2023_02_16_064145_create_zoom_notification_settings_table', 8),
(333, '2023_03_14_064145_create_zoom_notification_settings_1.table', 8),
(334, '2023_05_29_102526_add_account_id_coloumn_in_zoom_setting_table', 8),
(335, '2023_11_02_094141_zoom_notify_update_global_settings', 8),
(336, '2023_12_19_091940_purchased_on_zoom_setting_table', 8),
(337, '2023_10_09_114356_create_language_pack_settings_table', 9),
(338, '2023_11_02_094141_language_pack_notify_update_global_settings', 9),
(339, '2023_11_28_094141_language_license_type_update_global_settings', 9),
(340, '2023_12_19_091940_purchased_on_language_setting_table', 9),
(341, '2021_11_30_070320_create_recruit_skills', 10),
(342, '2022_07_18_082515_add_column_in_recruit_job_applications_table', 10),
(343, '2022_09_01_000000_create_recruit_global_settings', 10),
(344, '2022_09_15_061628_create_recruit_job_category', 10),
(345, '2022_10_01_000000_add_company_id_recruit_module_table', 10),
(346, '2023_01_10_100953_create_custom_questions_table', 10),
(347, '2023_01_23_082501_add_column_in_recruit_settings_table', 10),
(348, '2023_02_02_112041_add_column_in_recruit_settings_table', 10),
(349, '2023_02_03_121345_create_recruit_salary_structure_table', 10),
(350, '2023_04_25_112258_add_column_in_recruit_interview_comments', 10),
(351, '2023_06_12_094140_fix_file_upload_to_s3', 10),
(352, '2023_11_02_094141_recruit_notify_update_global_settings', 10),
(353, '2023_12_19_091940_purchased_on_recruit_setting_table', 10),
(354, '2024_01_12_121345_change_recruit_job_experience_table', 10),
(355, '2024_02_16_072510_add_company_id_to_application_sources_table', 10),
(356, '2024_03_05_091940_create_interview_schedule_table', 10),
(357, '2024_03_19_091940_remove_unique_application_source_table', 10),
(358, '2023_11_03_071005_create_project_roadmap_settings_table', 11),
(359, '2023_11_28_094141_project_r_license_type_update_global_settings', 11),
(360, '2023_12_19_091940_purchased_on_projectroadmap_setting_table', 11),
(361, '2026_01_14_015634_add_pesapal_columns_to_payment_gateway_credentials_table', 12),
(362, '2026_01_14_052500_remove_unused_payment_columns', 13),
(363, '2023_05_03_070320_create_vendor', 14),
(364, '2023_05_03_112230_add_role_and_permission_in_permission_table', 14),
(365, '2023_07_14_102505_product_files_timstamps', 14),
(366, '2023_09_04_050707_product_files', 14),
(367, '2023_10_23_071216_create_purchase_management_settings', 14),
(368, '2023_11_02_094141_purchase_notify_update_global_settings', 14),
(369, '2023_11_28_094141_purchase_license_type_update_global_settings', 14),
(370, '2023_12_19_091940_purchased_on_purchase_setting_table', 14),
(371, '2024_01_18_105833_create_view_purchase_settings_permission_in_permissions_table', 14),
(372, '2019_10_01_184956_create_salary_groups_table', 15),
(373, '2019_10_07_191322_create_salary_components_table', 15),
(374, '2019_10_07_192042_create_salary_tds_table_table', 15),
(375, '2019_10_10_114655_create_salary_group_components_table', 15),
(376, '2019_10_10_115749_create_employee_salary_groups_table', 15),
(377, '2019_10_18_095840_create_salary_slips_table', 15),
(378, '2019_10_18_111743_create_employee_monthly_salary_table', 15),
(379, '2019_10_22_124159_add_columns_salary_slips_table', 15),
(380, '2019_10_23_181854_create_payroll_settings_table', 15),
(381, '2019_10_30_121810_add_tds_column_salary_slips_table', 15),
(382, '2019_11_13_084620_add_gross_salary_column_salary_slips_table', 15),
(383, '2019_11_21_122601_add_purchase_code_column_payroll_settings_table', 15),
(384, '2021_08_25_092728_alter_allowed_permission_column_in_payroll_permissions_table', 15),
(385, '2021_08_28_123557_add_owned_by_columns_payrolls', 15),
(386, '2021_09_12_061155_payroll_custom_field_table', 15),
(387, '2021_09_21_073111_create_payroll_cycle_table', 15),
(388, '2021_09_21_081203_create_employee_payroll_cycle_table', 15),
(389, '2022_02_16_124407_fix_payroll_permissions', 15),
(390, '2022_08_18_071222_alter_in_salary_components_table', 15),
(391, '2022_08_24_093601_add_column_in_employee_monthly_salaries_table', 15),
(392, '2022_08_24_095802_create_employee_variable_commponent_salaries_table', 15),
(393, '2022_09_01_000000_create_payroll_global_settings', 15),
(394, '2022_09_02_000000_add_company_id_payroll_module_table', 15),
(395, '2022_09_15_051422_add_column_in_payroll_settings_table', 15),
(396, '2022_09_21_061658_add_column_weekly_in_salary_components_table', 15),
(397, '2022_10_18_061658_add_column_fixed_salary_slip_table', 15),
(398, '2022_11_24_071222_alter_currency_id_payroll_setting_table', 15),
(399, '2022_12_21_071222_add_currency_id_column_in_salary_slip_table', 15),
(400, '2023_01_01_071222_fix_currency_id_column_in_salary_slip_table', 15),
(401, '2023_01_01_071222_payroll_cycle_insert_users_table', 15),
(402, '2023_01_01_071222_salary_tds_company_table', 15),
(403, '2023_03_31_071222_expenses_id_column_in_salary_slip_table', 15),
(404, '2023_04_04_090201_add_column_fixed_allowance_in_employee_monthly_salaries_table', 15),
(405, '2023_11_02_094141_payroll_notify_update_global_settings', 15),
(406, '2023_12_19_091940_purchased_on_payroll_setting_table', 15),
(407, '2024_02_16_110403_add_current_salary_column', 15),
(408, '2023_10_30_051415_create_qr_code_settings_table', 16),
(409, '2023_12_26_100154_create_qr_code_data_table', 16),
(410, '2024_01_11_060429_add_qrcode_module_permission', 16),
(411, '2020_01_12_070130_create_asset_types_table', 17),
(412, '2020_01_12_070306_create_assets_table', 17),
(413, '2020_01_12_084528_create_asset_lending_history_table', 17),
(414, '2020_02_21_181854_create_asset_settings_table', 17),
(415, '2020_02_22_181854_add_column_image_in_assets_table', 17),
(416, '2020_02_28_161803_add_asset_module_modules_table', 17),
(417, '2020_03_08_065037_add_lender_column', 17),
(418, '2021_08_11_123557_add_owned_by_columns_assets', 17),
(419, '2021_08_25_092728_alter_allowed_permission_column_in_asset_permissions_table', 17),
(420, '2022_09_02_000000_add_company_id_assets_module_table', 17),
(421, '2023_05_19_070306_add_lost_status_table', 17),
(422, '2023_06_12_094141_fix_file_upload_to_s3', 17),
(423, '2023_11_02_094141_assets_notify_update_global_settings', 17),
(424, '2023_11_28_094141_assets_license_type_update_global_settings', 17),
(425, '2023_12_19_091940_purchased_on_assets_setting_table', 17),
(426, '2026_01_14_125503_create_landing_page_settings_table', 18),
(427, '2026_01_14_155041_create_front_custom_pages_table', 19),
(428, '2023_11_11_090216_create_cyber_security_settings_table', 20),
(429, '2023_11_22_082732_create_cyber_securities_table', 20),
(430, '2023_11_23_044655_create_blacklist_ips_table', 20),
(431, '2023_11_23_110035_create_blacklist_emails_table', 20),
(432, '2023_11_23_164003_create_login_expiries_table', 20),
(433, '2024_01_24_093636_remove_moduel_entry', 20),
(435, '2026_01_14_203000_add_recruit_to_client_modules', 21),
(436, '2026_01_15_134117_create_service_bookings_table', 21),
(437, '2026_01_15_134118_create_service_payments_table', 21);

-- --------------------------------------------------------

--
-- Table structure for table `modules`
--

DROP TABLE IF EXISTS `modules`;
CREATE TABLE IF NOT EXISTS `modules` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `module_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `modules`
--

INSERT INTO `modules` (`id`, `module_name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'leads', NULL, '2026-01-13 19:45:20', '2026-01-13 19:45:20'),
(2, 'estimates', NULL, '2026-01-13 19:45:56', '2026-01-13 19:45:56'),
(3, 'clients', NULL, '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(4, 'employees', NULL, '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(5, 'projects', 'User can view the basic details of projects assigned to him even without any permission.', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(6, 'attendance', 'User can view his own attendance even without any permission.', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(7, 'tasks', 'User can view the tasks assigned to him even without any permission.', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(8, 'invoices', NULL, '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(9, 'payments', NULL, '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(10, 'timelogs', NULL, '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(11, 'tickets', 'User can view the tickets generated by him as default even without any permission.', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(12, 'events', 'User can view the events to be attended by him as default even without any permission.', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(13, 'notices', NULL, '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(14, 'leaves', 'User can view the leaves applied by him as default even without any permission.', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(15, 'holidays', NULL, '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(16, 'products', NULL, '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(17, 'expenses', 'User can view and add(self expenses) the expenses as default even without any permission.', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(18, 'contracts', 'User can view all contracts', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(19, 'reports', 'User can manage permission of particular report', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(20, 'settings', 'User can manage settings', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(21, 'dashboards', NULL, '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(22, 'orders', NULL, '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(23, 'knowledgebase', NULL, '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(24, 'bankaccount', NULL, '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(25, 'messages', NULL, '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(26, 'restapi', NULL, '2026-01-13 20:37:13', '2026-01-13 20:37:13'),
(27, 'letter', NULL, '2026-01-13 21:38:06', '2026-01-13 21:38:06'),
(28, 'sms', NULL, '2026-01-13 21:53:17', '2026-01-13 21:53:17'),
(29, 'webhooks', NULL, '2026-01-13 21:55:20', '2026-01-13 21:55:20'),
(30, 'zoom', 'User can view the meetings assigned to him as default even without any permission.', '2026-01-13 21:57:26', '2026-01-13 21:57:27'),
(31, 'recruit', NULL, '2026-01-13 22:03:15', '2026-01-13 22:03:15'),
(32, 'purchase', NULL, '2026-01-14 05:59:14', '2026-01-14 05:59:14'),
(33, 'payroll', NULL, '2026-01-14 06:02:02', '2026-01-14 06:02:02'),
(34, 'qrcode', NULL, '2026-01-14 06:03:38', '2026-01-14 06:03:38'),
(35, 'asset', NULL, '2026-01-14 06:05:52', '2026-01-14 06:05:52');

-- --------------------------------------------------------

--
-- Table structure for table `module_settings`
--

DROP TABLE IF EXISTS `module_settings`;
CREATE TABLE IF NOT EXISTS `module_settings` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `module_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('active','deactive') COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('admin','employee','client') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'admin',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `module_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=83 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `module_settings`
--

INSERT INTO `module_settings` (`id`, `company_id`, `module_name`, `status`, `type`, `created_at`, `updated_at`) VALUES
(1, 1, 'projects', 'active', 'admin', NULL, NULL),
(2, 1, 'tickets', 'active', 'admin', NULL, NULL),
(3, 1, 'invoices', 'active', 'admin', NULL, NULL),
(4, 1, 'estimates', 'active', 'admin', NULL, NULL),
(5, 1, 'events', 'active', 'admin', NULL, NULL),
(6, 1, 'messages', 'active', 'admin', NULL, NULL),
(7, 1, 'tasks', 'active', 'admin', NULL, NULL),
(8, 1, 'timelogs', 'active', 'admin', NULL, NULL),
(9, 1, 'contracts', 'active', 'admin', NULL, NULL),
(10, 1, 'notices', 'active', 'admin', NULL, NULL),
(11, 1, 'payments', 'active', 'admin', NULL, NULL),
(12, 1, 'orders', 'active', 'admin', NULL, NULL),
(13, 1, 'knowledgebase', 'active', 'admin', NULL, NULL),
(14, 1, 'clients', 'active', 'admin', NULL, NULL),
(15, 1, 'employees', 'active', 'admin', NULL, NULL),
(16, 1, 'attendance', 'active', 'admin', NULL, NULL),
(17, 1, 'expenses', 'active', 'admin', NULL, NULL),
(18, 1, 'leaves', 'active', 'admin', NULL, NULL),
(19, 1, 'leads', 'active', 'admin', NULL, NULL),
(20, 1, 'holidays', 'active', 'admin', NULL, NULL),
(21, 1, 'products', 'active', 'admin', NULL, NULL),
(22, 1, 'reports', 'active', 'admin', NULL, NULL),
(23, 1, 'settings', 'active', 'admin', NULL, NULL),
(24, 1, 'bankaccount', 'active', 'admin', NULL, NULL),
(25, 1, 'projects', 'active', 'employee', NULL, NULL),
(26, 1, 'tickets', 'active', 'employee', NULL, NULL),
(27, 1, 'invoices', 'active', 'employee', NULL, NULL),
(28, 1, 'estimates', 'active', 'employee', NULL, NULL),
(29, 1, 'events', 'active', 'employee', NULL, NULL),
(30, 1, 'messages', 'active', 'employee', NULL, NULL),
(31, 1, 'tasks', 'active', 'employee', NULL, NULL),
(32, 1, 'timelogs', 'active', 'employee', NULL, NULL),
(33, 1, 'contracts', 'active', 'employee', NULL, NULL),
(34, 1, 'notices', 'active', 'employee', NULL, NULL),
(35, 1, 'payments', 'active', 'employee', NULL, NULL),
(36, 1, 'orders', 'active', 'employee', NULL, NULL),
(37, 1, 'knowledgebase', 'active', 'employee', NULL, NULL),
(38, 1, 'clients', 'active', 'employee', NULL, NULL),
(39, 1, 'employees', 'active', 'employee', NULL, NULL),
(40, 1, 'attendance', 'active', 'employee', NULL, NULL),
(41, 1, 'expenses', 'active', 'employee', NULL, NULL),
(42, 1, 'leaves', 'active', 'employee', NULL, NULL),
(43, 1, 'leads', 'active', 'employee', NULL, NULL),
(44, 1, 'holidays', 'active', 'employee', NULL, NULL),
(45, 1, 'products', 'active', 'employee', NULL, NULL),
(46, 1, 'reports', 'active', 'employee', NULL, NULL),
(47, 1, 'settings', 'active', 'employee', NULL, NULL),
(48, 1, 'bankaccount', 'active', 'employee', NULL, NULL),
(49, 1, 'projects', 'active', 'client', NULL, NULL),
(50, 1, 'tickets', 'active', 'client', NULL, NULL),
(51, 1, 'invoices', 'active', 'client', NULL, NULL),
(52, 1, 'estimates', 'active', 'client', NULL, NULL),
(53, 1, 'events', 'active', 'client', NULL, NULL),
(54, 1, 'messages', 'active', 'client', NULL, NULL),
(55, 1, 'tasks', 'active', 'client', NULL, NULL),
(56, 1, 'timelogs', 'active', 'client', NULL, NULL),
(57, 1, 'contracts', 'active', 'client', NULL, NULL),
(58, 1, 'notices', 'active', 'client', NULL, NULL),
(59, 1, 'payments', 'active', 'client', NULL, NULL),
(60, 1, 'orders', 'active', 'client', NULL, NULL),
(61, 1, 'knowledgebase', 'active', 'client', NULL, NULL),
(62, 1, 'restapi', 'active', 'admin', '2026-01-13 20:37:13', '2026-01-13 23:56:11'),
(63, 1, 'letter', 'active', 'employee', '2026-01-13 21:38:06', '2026-01-13 21:38:06'),
(64, 1, 'letter', 'active', 'admin', '2026-01-13 21:38:06', '2026-01-13 21:38:06'),
(65, 1, 'sms', 'active', 'admin', '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(66, 1, 'webhooks', 'active', 'employee', '2026-01-13 21:55:20', '2026-01-13 21:55:20'),
(67, 1, 'webhooks', 'active', 'admin', '2026-01-13 21:55:20', '2026-01-13 21:55:20'),
(68, 1, 'zoom', 'active', 'admin', '2026-01-13 21:57:29', '2026-01-13 21:57:29'),
(69, 1, 'zoom', 'active', 'employee', '2026-01-13 21:57:29', '2026-01-13 21:57:29'),
(70, 1, 'zoom', 'active', 'client', '2026-01-13 21:57:29', '2026-01-13 21:57:29'),
(71, 1, 'recruit', 'active', 'employee', '2026-01-13 22:03:41', '2026-01-13 22:03:41'),
(72, 1, 'recruit', 'active', 'admin', '2026-01-13 22:03:41', '2026-01-13 22:03:41'),
(73, 1, 'purchase', 'active', 'employee', '2026-01-14 05:59:14', '2026-01-14 05:59:14'),
(74, 1, 'purchase', 'active', 'admin', '2026-01-14 05:59:14', '2026-01-14 05:59:14'),
(75, 1, 'payroll', 'active', 'admin', '2026-01-14 06:02:03', '2026-01-17 20:01:25'),
(76, 1, 'payroll', 'deactive', 'employee', '2026-01-14 06:02:03', '2026-01-14 20:05:14'),
(77, 1, 'qrcode', 'active', 'employee', '2026-01-14 06:03:38', '2026-01-14 20:05:21'),
(78, 1, 'qrcode', 'active', 'admin', '2026-01-14 06:03:38', '2026-01-15 09:07:39'),
(79, 1, 'asset', 'active', 'employee', '2026-01-14 06:05:54', '2026-01-14 06:05:54'),
(80, 1, 'asset', 'active', 'admin', '2026-01-14 06:05:54', '2026-01-14 06:05:54'),
(82, 1, 'recruit', 'active', 'client', '2026-01-15 08:03:42', '2026-01-15 08:03:42');

-- --------------------------------------------------------

--
-- Table structure for table `notices`
--

DROP TABLE IF EXISTS `notices`;
CREATE TABLE IF NOT EXISTS `notices` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `to` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'employee',
  `heading` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` mediumtext COLLATE utf8mb4_unicode_ci,
  `department_id` int UNSIGNED DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notices_company_id_foreign` (`company_id`),
  KEY `notices_department_id_foreign` (`department_id`),
  KEY `notices_added_by_foreign` (`added_by`),
  KEY `notices_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notice_board_users`
--

DROP TABLE IF EXISTS `notice_board_users`;
CREATE TABLE IF NOT EXISTS `notice_board_users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `notice_id` int UNSIGNED NOT NULL,
  `type` enum('employee','client') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'employee',
  `user_id` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  KEY `notice_views_notice_id_foreign` (`notice_id`),
  KEY `notice_views_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notice_files`
--

DROP TABLE IF EXISTS `notice_files`;
CREATE TABLE IF NOT EXISTS `notice_files` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `notice_id` int UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `google_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dropbox_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notice_files_notice_id_foreign` (`notice_id`),
  KEY `notice_files_added_by_foreign` (`added_by`),
  KEY `notice_files_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notice_views`
--

DROP TABLE IF EXISTS `notice_views`;
CREATE TABLE IF NOT EXISTS `notice_views` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `notice_id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `read` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notice_views_company_id_foreign` (`company_id`),
  KEY `notice_views_notice_id_foreign` (`notice_id`),
  KEY `notice_views_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
CREATE TABLE IF NOT EXISTS `notifications` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_id` bigint UNSIGNED NOT NULL,
  `data` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `type`, `notifiable_type`, `notifiable_id`, `data`, `read_at`, `created_at`, `updated_at`) VALUES
('a5202524-e7c0-4b1b-98f1-7cbe912d4700', 'App\\Notifications\\NewUserSlack', 'App\\Models\\User', 1, '{\"id\":1,\"company_id\":1,\"name\":\"nl conslutants\",\"email\":\"info@wolinet.com\",\"two_factor_secret\":null,\"two_factor_recovery_codes\":null,\"two_factor_confirmed\":0,\"two_factor_email_confirmed\":0,\"image\":null,\"country_phonecode\":null,\"mobile\":null,\"gender\":\"male\",\"salutation\":null,\"locale\":\"en\",\"status\":\"active\",\"login\":\"enable\",\"onesignal_player_id\":null,\"last_login\":null,\"email_notifications\":1,\"country_id\":null,\"dark_theme\":0,\"rtl\":0,\"two_fa_verify_via\":null,\"two_factor_code\":null,\"two_factor_expires_at\":null,\"admin_approval\":1,\"permission_sync\":1,\"google_calendar_status\":1,\"customised_permissions\":0,\"stripe_id\":null,\"pm_type\":null,\"pm_last_four\":null,\"trial_ends_at\":null,\"register_ip\":null,\"inactive_date\":null,\"twitter_id\":null,\"is_client_contact\":null,\"image_url\":\"http:\\/\\/localhost\\/nl\\/public\\/img\\/gravatar.png\",\"modules\":[],\"mobile_with_phonecode\":\"--\",\"name_salutation\":\"nl conslutants\",\"session\":null,\"client_contact\":null}', NULL, '2026-01-13 19:48:41', '2026-01-13 19:48:41');

-- --------------------------------------------------------

--
-- Table structure for table `offer_letter_histories`
--

DROP TABLE IF EXISTS `offer_letter_histories`;
CREATE TABLE IF NOT EXISTS `offer_letter_histories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `recruit_job_offer_letter_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `recruit_job_offer_file_id` int UNSIGNED DEFAULT NULL,
  `details` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `offer_letter_histories_user_id_foreign` (`user_id`),
  KEY `offer_letter_histories_recruit_job_offer_letter_id_foreign` (`recruit_job_offer_letter_id`),
  KEY `offer_letter_histories_recruit_job_offer_file_id_foreign` (`recruit_job_offer_file_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `offline_payment_methods`
--

DROP TABLE IF EXISTS `offline_payment_methods`;
CREATE TABLE IF NOT EXISTS `offline_payment_methods` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `status` enum('yes','no') COLLATE utf8mb4_unicode_ci DEFAULT 'yes',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `offline_payment_methods_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
CREATE TABLE IF NOT EXISTS `orders` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `original_order_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_id` int UNSIGNED DEFAULT NULL,
  `client_id` int UNSIGNED DEFAULT NULL,
  `project_id` int UNSIGNED DEFAULT NULL,
  `order_date` date NOT NULL,
  `sub_total` double(8,2) NOT NULL,
  `discount` double NOT NULL DEFAULT '0',
  `discount_type` enum('percent','fixed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'percent',
  `total` double(8,2) NOT NULL,
  `status` enum('pending','on-hold','failed','processing','completed','canceled','refunded') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `currency_id` int UNSIGNED DEFAULT NULL,
  `show_shipping_address` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `note` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `company_address_id` bigint UNSIGNED DEFAULT NULL,
  `custom_order_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `orders_company_id_foreign` (`company_id`),
  KEY `orders_client_id_foreign` (`client_id`),
  KEY `orders_currency_id_foreign` (`currency_id`),
  KEY `orders_added_by_foreign` (`added_by`),
  KEY `orders_last_updated_by_foreign` (`last_updated_by`),
  KEY `orders_company_address_id_foreign` (`company_address_id`),
  KEY `orders_project_id_foreign` (`project_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_number`, `original_order_number`, `company_id`, `client_id`, `project_id`, `order_date`, `sub_total`, `discount`, `discount_type`, `total`, `status`, `currency_id`, `show_shipping_address`, `note`, `added_by`, `last_updated_by`, `company_address_id`, `custom_order_number`, `created_at`, `updated_at`) VALUES
(1, 'ODR#001', '001', 1, 2, NULL, '2026-01-15', 240000.00, 0, 'fixed', 240000.00, 'pending', 1, 'no', 'gjhc', 2, NULL, 1, 'ODR#001', '2026-01-15 09:02:03', '2026-01-15 09:02:03'),
(2, 'ODR#002', '002', 1, 2, NULL, '2026-01-15', 125900.00, 0, 'fixed', 125900.00, 'pending', 1, 'no', '', 2, NULL, 1, 'ODR#002', '2026-01-15 09:20:44', '2026-01-15 09:20:44');

-- --------------------------------------------------------

--
-- Table structure for table `order_carts`
--

DROP TABLE IF EXISTS `order_carts`;
CREATE TABLE IF NOT EXISTS `order_carts` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `product_id` int UNSIGNED NOT NULL,
  `client_id` int UNSIGNED DEFAULT NULL,
  `item_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `type` enum('item','discount','tax') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'item',
  `quantity` double(16,2) NOT NULL,
  `unit_price` double(16,2) NOT NULL,
  `amount` double(16,2) NOT NULL,
  `taxes` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hsn_sac_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `unit_id` bigint UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_carts_product_id_foreign` (`product_id`),
  KEY `order_carts_client_id_foreign` (`client_id`),
  KEY `order_carts_unit_id_foreign` (`unit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
CREATE TABLE IF NOT EXISTS `order_items` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` bigint UNSIGNED NOT NULL,
  `product_id` int UNSIGNED DEFAULT NULL,
  `item_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item_summary` text COLLATE utf8mb4_unicode_ci,
  `type` enum('item','discount','tax') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'item',
  `quantity` double(16,2) NOT NULL,
  `unit_price` double NOT NULL,
  `amount` double(8,2) NOT NULL,
  `hsn_sac_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `taxes` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `unit_id` bigint UNSIGNED DEFAULT NULL,
  `sku` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `field_order` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `order_items_order_id_foreign` (`order_id`),
  KEY `order_items_product_id_foreign` (`product_id`),
  KEY `order_items_unit_id_foreign` (`unit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `item_name`, `item_summary`, `type`, `quantity`, `unit_price`, `amount`, `hsn_sac_code`, `taxes`, `created_at`, `updated_at`, `unit_id`, `sku`, `field_order`) VALUES
(1, 1, 6, 'Problem Statement Development', 'A strong problem statement establishes the significance of your research. We develop statements that clearly define the research problem.', 'item', 2.00, 120000, 240000.00, NULL, NULL, '2026-01-15 09:02:04', '2026-01-15 09:02:04', 2, NULL, 1),
(2, 2, 6, 'Problem Statement Development', 'A strong problem statement establishes the significance of your research. We develop statements that clearly define the research problem.', 'item', 1.00, 120000, 120000.00, NULL, NULL, '2026-01-15 09:20:44', '2026-01-15 09:20:44', 2, NULL, 1),
(3, 2, 7, 'Researchs', '', 'item', 1.00, 5900, 5900.00, NULL, NULL, '2026-01-15 09:20:44', '2026-01-15 09:20:44', 1, NULL, 2);

-- --------------------------------------------------------

--
-- Table structure for table `order_item_images`
--

DROP TABLE IF EXISTS `order_item_images`;
CREATE TABLE IF NOT EXISTS `order_item_images` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_item_id` bigint UNSIGNED DEFAULT NULL,
  `external_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_item_images_order_item_id_index` (`order_item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `passport_details`
--

DROP TABLE IF EXISTS `passport_details`;
CREATE TABLE IF NOT EXISTS `passport_details` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `country_id` int UNSIGNED DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `passport_number` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `issue_date` date NOT NULL,
  `expiry_date` date NOT NULL,
  `file` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alert_before_months` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `passport_details_company_id_foreign` (`company_id`),
  KEY `passport_details_user_id_foreign` (`user_id`),
  KEY `passport_details_added_by_foreign` (`added_by`),
  KEY `passport_details_country_id_foreign` (`country_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
CREATE TABLE IF NOT EXISTS `password_resets` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
CREATE TABLE IF NOT EXISTS `payments` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `project_id` int UNSIGNED DEFAULT NULL,
  `invoice_id` int UNSIGNED DEFAULT NULL,
  `order_id` bigint UNSIGNED DEFAULT NULL,
  `credit_notes_id` int UNSIGNED DEFAULT NULL,
  `amount` double NOT NULL,
  `gateway` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transaction_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `default_currency_id` int UNSIGNED DEFAULT NULL,
  `exchange_rate` double DEFAULT NULL,
  `plan_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `event_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('complete','pending','failed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `paid_on` datetime DEFAULT NULL,
  `remarks` text COLLATE utf8mb4_unicode_ci,
  `offline_method_id` int UNSIGNED DEFAULT NULL,
  `bill` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `payment_gateway_response` text COLLATE utf8mb4_unicode_ci COMMENT 'null = success',
  `payload_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `bank_account_id` int UNSIGNED DEFAULT NULL,
  `quickbooks_payment_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `payments_plan_id_unique` (`plan_id`),
  UNIQUE KEY `payments_event_id_company_id_unique` (`event_id`,`company_id`),
  UNIQUE KEY `payments_transaction_id_company_id_unique` (`transaction_id`,`company_id`),
  KEY `payments_company_id_foreign` (`company_id`),
  KEY `payments_project_id_foreign` (`project_id`),
  KEY `payments_invoice_id_foreign` (`invoice_id`),
  KEY `payments_order_id_foreign` (`order_id`),
  KEY `payments_credit_notes_id_foreign` (`credit_notes_id`),
  KEY `payments_currency_id_foreign` (`currency_id`),
  KEY `payments_paid_on_index` (`paid_on`),
  KEY `payments_offline_method_id_foreign` (`offline_method_id`),
  KEY `payments_added_by_foreign` (`added_by`),
  KEY `payments_last_updated_by_foreign` (`last_updated_by`),
  KEY `payments_bank_account_id_foreign` (`bank_account_id`),
  KEY `payments_default_currency_id_foreign` (`default_currency_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payment_gateway_credentials`
--

DROP TABLE IF EXISTS `payment_gateway_credentials`;
CREATE TABLE IF NOT EXISTS `payment_gateway_credentials` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `live_razorpay_webhook_secret` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `test_razorpay_webhook_secret` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `pesapal_consumer_key` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pesapal_consumer_secret` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pesapal_ipn_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pesapal_status` enum('active','deactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'deactive',
  `pesapal_mode` enum('live','sandbox') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sandbox',
  PRIMARY KEY (`id`),
  KEY `payment_gateway_credentials_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_gateway_credentials`
--

INSERT INTO `payment_gateway_credentials` (`id`, `company_id`, `live_razorpay_webhook_secret`, `test_razorpay_webhook_secret`, `created_at`, `updated_at`, `pesapal_consumer_key`, `pesapal_consumer_secret`, `pesapal_ipn_id`, `pesapal_status`, `pesapal_mode`) VALUES
(1, 1, NULL, NULL, '2026-01-13 19:47:02', '2026-01-13 23:12:12', NULL, NULL, NULL, 'active', 'sandbox');

-- --------------------------------------------------------

--
-- Table structure for table `payroll_cycles`
--

DROP TABLE IF EXISTS `payroll_cycles`;
CREATE TABLE IF NOT EXISTS `payroll_cycles` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `cycle` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payroll_cycles`
--

INSERT INTO `payroll_cycles` (`id`, `cycle`, `status`, `created_at`, `updated_at`) VALUES
(1, 'monthly', 'active', '2026-01-14 06:02:01', '2026-01-14 06:02:01'),
(2, 'weekly', 'active', '2026-01-14 06:02:01', '2026-01-14 06:02:01'),
(3, 'biweekly', 'active', '2026-01-14 06:02:01', '2026-01-14 06:02:01'),
(4, 'semimonthly', 'active', '2026-01-14 06:02:01', '2026-01-14 06:02:01');

-- --------------------------------------------------------

--
-- Table structure for table `payroll_global_settings`
--

DROP TABLE IF EXISTS `payroll_global_settings`;
CREATE TABLE IF NOT EXISTS `payroll_global_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `purchase_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `license_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supported_until` timestamp NULL DEFAULT NULL,
  `purchased_on` timestamp NULL DEFAULT NULL,
  `notify_update` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payroll_global_settings`
--

INSERT INTO `payroll_global_settings` (`id`, `purchase_code`, `license_type`, `supported_until`, `purchased_on`, `notify_update`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, NULL, NULL, 1, '2026-01-14 06:02:02', '2026-01-14 06:02:02');

-- --------------------------------------------------------

--
-- Table structure for table `payroll_settings`
--

DROP TABLE IF EXISTS `payroll_settings`;
CREATE TABLE IF NOT EXISTS `payroll_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `tds_salary` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tds_status` tinyint(1) NOT NULL,
  `finance_month` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '04',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `extra_fields` text COLLATE utf8mb4_unicode_ci,
  `semi_monthly_start` int DEFAULT '1',
  `semi_monthly_end` int DEFAULT '30',
  `currency_id` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `payroll_settings_company_id_foreign` (`company_id`),
  KEY `payroll_settings_currency_id_foreign` (`currency_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payroll_settings`
--

INSERT INTO `payroll_settings` (`id`, `company_id`, `tds_salary`, `tds_status`, `finance_month`, `created_at`, `updated_at`, `extra_fields`, `semi_monthly_start`, `semi_monthly_end`, `currency_id`) VALUES
(1, 1, '', 0, '04', '2026-01-14 06:02:04', '2026-01-14 06:02:04', NULL, 1, 30, 1);

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
CREATE TABLE IF NOT EXISTS `permissions` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `module_id` int UNSIGNED NOT NULL,
  `is_custom` tinyint(1) NOT NULL DEFAULT '0',
  `allowed_permissions` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_module_id_unique` (`name`,`module_id`),
  KEY `permissions_module_id_foreign` (`module_id`)
) ENGINE=InnoDB AUTO_INCREMENT=445 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `display_name`, `description`, `module_id`, `is_custom`, `allowed_permissions`, `created_at`, `updated_at`) VALUES
(1, 'add_deals', 'Add Deals', NULL, 1, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:45:20', '2026-01-13 19:45:20'),
(2, 'view_deals', 'View Deals', NULL, 1, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:45:20', '2026-01-13 19:45:20'),
(3, 'edit_deals', 'Edit Deals', NULL, 1, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:45:20', '2026-01-13 19:45:20'),
(4, 'delete_deals', 'Delete Deals', NULL, 1, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:45:20', '2026-01-13 19:45:20'),
(6, 'change_deal_stages', 'Change Deal Stages', NULL, 1, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:45:20', '2026-01-13 19:45:20'),
(11, 'add_deal_note', 'Add Deal Note', NULL, 1, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:45:20', '2026-01-13 19:45:20'),
(12, 'view_deal_note', 'View Deal Note', NULL, 1, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:45:20', '2026-01-13 19:45:20'),
(13, 'edit_deal_note', 'Edit Deal Note', NULL, 1, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:45:20', '2026-01-13 19:45:20'),
(14, 'delete_deal_note', 'Delete Deal Note', NULL, 1, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:45:20', '2026-01-13 19:45:20'),
(15, 'add_estimate_request', 'Add Estimate Request', NULL, 2, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:45:56', '2026-01-13 19:45:56'),
(16, 'view_estimate_request', 'View Estimate Request', NULL, 2, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:45:56', '2026-01-13 19:45:56'),
(17, 'edit_estimate_request', 'Edit Estimate Request', NULL, 2, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:45:56', '2026-01-13 19:45:56'),
(18, 'delete_estimate_request', 'Delete Estimate Request', NULL, 2, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:45:56', '2026-01-13 19:45:56'),
(19, 'reject_estimate_request', 'Reject Estimate Request', NULL, 2, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:45:56', '2026-01-13 19:45:56'),
(20, 'add_clients', 'Add Clients', NULL, 3, 0, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(21, 'view_clients', 'View Clients', NULL, 3, 0, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(22, 'edit_clients', 'Edit Clients', NULL, 3, 0, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(23, 'delete_clients', 'Delete Clients', NULL, 3, 0, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(24, 'manage_client_category', 'Manage Client Category', NULL, 3, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(25, 'manage_client_subcategory', 'Manage Client Subcategory', NULL, 3, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(26, 'add_client_contacts', 'Add Client Contacts', NULL, 3, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(27, 'view_client_contacts', 'View Client Contacts', NULL, 3, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(28, 'edit_client_contacts', 'Edit Client Contacts', NULL, 3, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(29, 'delete_client_contacts', 'Delete Client Contacts', NULL, 3, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(30, 'add_client_note', 'Add Client Note', NULL, 3, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(31, 'view_client_note', 'View Client Note', NULL, 3, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(32, 'edit_client_note', 'Edit Client Note', NULL, 3, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(33, 'delete_client_note', 'Delete Client Note', NULL, 3, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(34, 'add_client_document', 'Add Client Document', NULL, 3, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(35, 'view_client_document', 'View Client Document', NULL, 3, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(36, 'edit_client_document', 'Edit Client Document', NULL, 3, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(37, 'delete_client_document', 'Delete Client Document', NULL, 3, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(38, 'add_employees', 'Add Employees', NULL, 4, 0, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(39, 'view_employees', 'View Employees', NULL, 4, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(40, 'edit_employees', 'Edit Employees', NULL, 4, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(41, 'delete_employees', 'Delete Employees', NULL, 4, 0, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(42, 'add_designation', 'Add Designation', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(43, 'view_designation', 'View Designation', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(44, 'edit_designation', 'Edit Designation', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(45, 'delete_designation', 'Delete Designation', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(46, 'add_department', 'Add Department', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(47, 'view_department', 'View Department', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(48, 'edit_department', 'Edit Department', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(49, 'delete_department', 'Delete Department', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(50, 'add_documents', 'Add Documents', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(51, 'view_documents', 'View Documents', NULL, 4, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(52, 'edit_documents', 'Edit Documents', NULL, 4, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(53, 'delete_documents', 'Delete Documents', NULL, 4, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(54, 'view_leaves_taken', 'View Leaves Taken', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(55, 'update_leaves_quota', 'Update Leaves Quota', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(56, 'view_employee_tasks', 'View Employee Tasks', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(57, 'view_employee_projects', 'View Employee Projects', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(58, 'view_employee_timelogs', 'View Employee Timelogs', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(59, 'change_employee_role', 'Change Employee Role', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(60, 'manage_emergency_contact', 'Manage Emergency Contact', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(61, 'manage_award', 'Manage Award', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(62, 'add_appreciation', 'Add Appreciation', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(63, 'view_appreciation', 'View Appreciation', NULL, 4, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(64, 'edit_appreciation', 'Edit Appreciation', NULL, 4, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(65, 'delete_appreciation', 'Delete Appreciation', NULL, 4, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(66, 'add_immigration', 'Add Immigration', NULL, 4, 1, '{\"all\":4, \"owned\":2, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(67, 'view_immigration', 'View Immigration', NULL, 4, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(68, 'edit_immigration', 'Edit Immigration', NULL, 4, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(69, 'delete_immigration', 'Delete Immigration', NULL, 4, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(70, 'view_increment_promotion', 'View Increment Promotion', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(71, 'manage_increment_promotion', 'Manage Increment Promotion', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(72, 'add_projects', 'Add Projects', NULL, 5, 0, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(73, 'view_projects', 'View Projects', NULL, 5, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(74, 'edit_projects', 'Edit Projects', NULL, 5, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(75, 'delete_projects', 'Delete Projects', NULL, 5, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(76, 'manage_project_category', 'Manage Project Category', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(77, 'view_project_files', 'View Project Files', NULL, 5, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(78, 'add_project_files', 'Add Project Files', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(79, 'delete_project_files', 'Delete Project Files', NULL, 5, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(80, 'view_project_discussions', 'View Project Discussions', NULL, 5, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(81, 'add_project_discussions', 'Add Project Discussions', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(82, 'edit_project_discussions', 'Edit Project Discussions', NULL, 5, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(83, 'delete_project_discussions', 'Delete Project Discussions', NULL, 5, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(84, 'manage_discussion_category', 'Manage Discussion Category', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(85, 'view_project_milestones', 'View Project Milestones', NULL, 5, 1, '{\"all\":4, \"added\":1, \"owned\":2, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(86, 'add_project_milestones', 'Add Project Milestones', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(87, 'edit_project_milestones', 'Edit Project Milestones', NULL, 5, 1, '{\"all\":4, \"added\":1, \"owned\":2, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(88, 'delete_project_milestones', 'Delete Project Milestones', NULL, 5, 1, '{\"all\":4, \"added\":1, \"owned\":2, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(89, 'view_project_members', 'View Project Members', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(90, 'add_project_members', 'Add Project Members', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(91, 'edit_project_members', 'Edit Project Members', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(92, 'delete_project_members', 'Delete Project Members', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(93, 'view_project_rating', 'View Project Rating', NULL, 5, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(94, 'add_project_rating', 'Add Project Rating', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(95, 'edit_project_rating', 'Edit Project Rating', NULL, 5, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(96, 'delete_project_rating', 'Delete Project Rating', NULL, 5, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(97, 'view_project_budget', 'View Project Budget', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(98, 'view_project_timelogs', 'View Project Timelogs', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(99, 'view_project_expenses', 'View Project Expenses', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(100, 'view_project_tasks', 'View Project Tasks', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(101, 'view_project_invoices', 'View Project Invoices', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(102, 'view_project_estimates', 'View Project Estimates', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(103, 'view_project_burndown_chart', 'View Project Burndown Chart', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(104, 'view_project_payments', 'View Project Payments', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(105, 'view_project_gantt_chart', 'View Project Gantt Chart', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(106, 'add_project_note', 'Add Project Note', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(107, 'view_project_note', 'View Project Note', NULL, 5, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(108, 'edit_project_note', 'Edit Project Note', NULL, 5, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(109, 'delete_project_note', 'Delete Project Note', NULL, 5, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(110, 'manage_project_template', 'Manage Project Template', NULL, 5, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(111, 'view_project_template', 'View Project Template', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(112, 'view_project_hourly_rates', 'View Project Hourly Rates', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(113, 'create_public_project', 'Create Public Project', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(114, 'view_miroboard', 'View Miroboard', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(115, 'manage_employee_shifts', 'Manage Employee Shifts', NULL, 6, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(116, 'view_shift_roster', 'View Shift Roster', NULL, 6, 1, '{\"all\":4, \"owned\":2, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(117, 'add_attendance', 'Add Attendance', NULL, 6, 0, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(118, 'view_attendance', 'View Attendance', NULL, 6, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(119, 'edit_attendance', 'Edit Attendance', NULL, 6, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(120, 'delete_attendance', 'Delete Attendance', NULL, 6, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:50', '2026-01-13 19:46:50'),
(121, 'add_tasks', 'Add Tasks', NULL, 7, 0, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(122, 'view_tasks', 'View Tasks', NULL, 7, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(123, 'edit_tasks', 'Edit Tasks', NULL, 7, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(124, 'delete_tasks', 'Delete Tasks', NULL, 7, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(125, 'view_task_category', 'View Task Category', NULL, 7, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(126, 'add_task_category', 'Add Task Category', NULL, 7, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(127, 'edit_task_category', 'Edit Task Category', NULL, 7, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(128, 'delete_task_category', 'Delete Task Category', NULL, 7, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(129, 'view_task_files', 'View Task Files', NULL, 7, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(130, 'add_task_files', 'Add Task Files', NULL, 7, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(131, 'delete_task_files', 'Delete Task Files', NULL, 7, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(132, 'view_sub_tasks', 'View Sub Tasks', NULL, 7, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(133, 'add_sub_tasks', 'Add Sub Tasks', NULL, 7, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(134, 'edit_sub_tasks', 'Edit Sub Tasks', NULL, 7, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(135, 'delete_sub_tasks', 'Delete Sub Tasks', NULL, 7, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(136, 'view_task_comments', 'View Task Comments', NULL, 7, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(137, 'add_task_comments', 'Add Task Comments', NULL, 7, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(138, 'edit_task_comments', 'Edit Task Comments', NULL, 7, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(139, 'delete_task_comments', 'Delete Task Comments', NULL, 7, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(140, 'view_task_notes', 'View Task Notes', NULL, 7, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(141, 'add_task_notes', 'Add Task Notes', NULL, 7, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(142, 'edit_task_notes', 'Edit Task Notes', NULL, 7, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(143, 'delete_task_notes', 'Delete Task Notes', NULL, 7, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(144, 'task_labels', 'Task Labels', NULL, 7, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(145, 'change_status', 'Change Status', NULL, 7, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(146, 'send_reminder', 'Send Reminder', NULL, 7, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(147, 'add_status', 'Add Status', NULL, 7, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(148, 'view_unassigned_tasks', 'View Unassigned Tasks', NULL, 7, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(149, 'create_unassigned_tasks', 'Create Unassigned Tasks', NULL, 7, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(150, 'manage_recurring_task', 'Manage Recurring Task', NULL, 7, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(151, 'add_estimates', 'Add Estimates', NULL, 2, 0, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(152, 'view_estimates', 'View Estimates', NULL, 2, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(153, 'edit_estimates', 'Edit Estimates', NULL, 2, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(154, 'delete_estimates', 'Delete Estimates', NULL, 2, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(155, 'add_invoices', 'Add Invoices', NULL, 8, 0, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(156, 'view_invoices', 'View Invoices', NULL, 8, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(157, 'edit_invoices', 'Edit Invoices', NULL, 8, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(158, 'delete_invoices', 'Delete Invoices', NULL, 8, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(159, 'manage_tax', 'Manage Tax', NULL, 8, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(160, 'link_invoice_bank_account', 'Link Invoice Bank Account', NULL, 8, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(161, 'manage_recurring_invoice', 'Manage Recurring Invoice', NULL, 8, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(162, 'add_payments', 'Add Payments', NULL, 9, 0, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(163, 'view_payments', 'View Payments', NULL, 9, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(164, 'edit_payments', 'Edit Payments', NULL, 9, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(165, 'delete_payments', 'Delete Payments', NULL, 9, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(166, 'link_payment_bank_account', 'Link Payment Bank Account', NULL, 9, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(167, 'add_timelogs', 'Add Timelogs', NULL, 10, 0, '{\"all\":4,\"added\":1, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(168, 'view_timelogs', 'View Timelogs', NULL, 10, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(169, 'edit_timelogs', 'Edit Timelogs', NULL, 10, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(170, 'delete_timelogs', 'Delete Timelogs', NULL, 10, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(171, 'approve_timelogs', 'Approve Timelogs', NULL, 10, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(172, 'manage_active_timelogs', 'Manage Active Timelogs', NULL, 10, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(173, 'view_timelog_earnings', 'View Timelog Earnings', NULL, 10, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(174, 'add_tickets', 'Add Tickets', NULL, 11, 0, '{\"all\":4,\"added\":1, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(175, 'view_tickets', 'View Tickets', NULL, 11, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(176, 'edit_tickets', 'Edit Tickets', NULL, 11, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(177, 'delete_tickets', 'Delete Tickets', NULL, 11, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(178, 'manage_ticket_type', 'Manage Ticket Type', NULL, 11, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(179, 'manage_ticket_agent', 'Manage Ticket Agent', NULL, 11, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(180, 'manage_ticket_channel', 'Manage Ticket Channel', NULL, 11, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(181, 'manage_ticket_tags', 'Manage Ticket Tags', NULL, 11, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(182, 'manage_ticket_groups', 'Manage Ticket Groups', NULL, 11, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(183, 'add_events', 'Add Events', NULL, 12, 0, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(184, 'view_events', 'View Events', NULL, 12, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(185, 'edit_events', 'Edit Events', NULL, 12, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(186, 'delete_events', 'Delete Events', NULL, 12, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(187, 'manage_recurring_event', 'Manage Recurring Event', NULL, 12, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(188, 'add_notice', 'Add Notice', NULL, 13, 0, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(189, 'view_notice', 'View Notice', NULL, 13, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(190, 'edit_notice', 'Edit Notice', NULL, 13, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(191, 'delete_notice', 'Delete Notice', NULL, 13, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(192, 'add_leave', 'Add Leave', NULL, 14, 0, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(193, 'view_leave', 'View Leave', NULL, 14, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(194, 'edit_leave', 'Edit Leave', NULL, 14, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(195, 'delete_leave', 'Delete Leave', NULL, 14, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(196, 'approve_or_reject_leaves', 'Approve Or Reject Leaves', NULL, 14, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(197, 'delete_approve_leaves', 'Delete Approve Leaves', NULL, 14, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(198, 'add_lead', 'Add Lead', NULL, 1, 0, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(199, 'view_lead', 'View Lead', NULL, 1, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(200, 'edit_lead', 'Edit Lead', NULL, 1, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(201, 'delete_lead', 'Delete Lead', NULL, 1, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(202, 'manage_lead_custom_forms', 'Manage Lead Custom Forms', NULL, 1, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(203, 'view_lead_sources', 'View Lead Sources', NULL, 1, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(204, 'add_lead_sources', 'Add Lead Sources', NULL, 1, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(205, 'edit_lead_sources', 'Edit Lead Sources', NULL, 1, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(206, 'delete_lead_sources', 'Delete Lead Sources', NULL, 1, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(207, 'add_lead_note', 'Add Lead Note', NULL, 1, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(208, 'view_lead_note', 'View Lead Note', NULL, 1, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(209, 'edit_lead_note', 'Edit Lead Note', NULL, 1, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(210, 'delete_lead_note', 'Delete Lead Note', NULL, 1, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(211, 'view_lead_category', 'View Lead Category', NULL, 1, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(212, 'add_lead_category', 'Add Lead Category', NULL, 1, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(213, 'edit_lead_category', 'Edit Lead Category', NULL, 1, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(214, 'delete_lead_category', 'Delete Lead Category', NULL, 1, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(215, 'manage_deal_stages', 'Manage Deal Stages', NULL, 1, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(216, 'view_lead_agents', 'View Lead Agents', NULL, 1, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(217, 'add_lead_agent', 'Add Lead Agent', NULL, 1, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(218, 'edit_lead_agent', 'Edit Lead Agent', NULL, 1, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:51', '2026-01-13 19:46:51'),
(219, 'delete_lead_agent', 'Delete Lead Agent', NULL, 1, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(220, 'view_lead_files', 'View Lead Files', NULL, 1, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(221, 'add_lead_files', 'Add Lead Files', NULL, 1, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(222, 'delete_lead_files', 'Delete Lead Files', NULL, 1, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(223, 'view_lead_follow_up', 'View Lead Follow Up', NULL, 1, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(224, 'add_lead_follow_up', 'Add Lead Follow Up', NULL, 1, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(225, 'edit_lead_follow_up', 'Edit Lead Follow Up', NULL, 1, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(226, 'delete_lead_follow_up', 'Delete Lead Follow Up', NULL, 1, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(227, 'view_lead_proposals', 'View Lead Proposals', NULL, 1, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(228, 'add_lead_proposals', 'Add Lead Proposals', NULL, 1, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(229, 'edit_lead_proposals', 'Edit Lead Proposals', NULL, 1, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(230, 'delete_lead_proposals', 'Delete Lead Proposals', NULL, 1, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(231, 'manage_proposal_template', 'Manage Proposal Template', NULL, 1, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(232, 'add_deal_pipeline', 'Add Deal Pipeline', NULL, 1, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(233, 'view_deal_pipeline', 'View Deal Pipeline', NULL, 1, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(234, 'edit_deal_pipeline', 'Edit Deal Pipeline', NULL, 1, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(235, 'delete_deal_pipeline', 'Delete Deal Pipeline', NULL, 1, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(236, 'add_holiday', 'Add Holiday', NULL, 15, 0, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(237, 'view_holiday', 'View Holiday', NULL, 15, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(238, 'edit_holiday', 'Edit Holiday', NULL, 15, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(239, 'delete_holiday', 'Delete Holiday', NULL, 15, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(240, 'add_product', 'Add Product', NULL, 16, 0, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(241, 'view_product', 'View Product', NULL, 16, 0, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(242, 'edit_product', 'Edit Product', NULL, 16, 0, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(243, 'delete_product', 'Delete Product', NULL, 16, 0, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(244, 'manage_product_category', 'Manage Product Category', NULL, 16, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(245, 'manage_product_sub_category', 'Manage Product Sub Category', NULL, 16, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(246, 'add_expenses', 'Add Expenses', NULL, 17, 0, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(247, 'view_expenses', 'View Expenses', NULL, 17, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(248, 'edit_expenses', 'Edit Expenses', NULL, 17, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(249, 'delete_expenses', 'Delete Expenses', NULL, 17, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(250, 'manage_expense_category', 'Manage Expense Category', NULL, 17, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(251, 'manage_recurring_expense', 'Manage Recurring Expense', NULL, 17, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(252, 'approve_expenses', 'Approve Expenses', NULL, 17, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(253, 'link_expense_bank_account', 'Link Expense Bank Account', NULL, 17, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(254, 'add_contract', 'Add Contract', NULL, 18, 0, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(255, 'view_contract', 'View Contract', NULL, 18, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(256, 'edit_contract', 'Edit Contract', NULL, 18, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(257, 'delete_contract', 'Delete Contract', NULL, 18, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(258, 'manage_contract_type', 'Manage Contract Type', NULL, 18, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(259, 'renew_contract', 'Renew Contract', NULL, 18, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(260, 'add_contract_discussion', 'Add Contract Discussion', NULL, 18, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(261, 'edit_contract_discussion', 'Edit Contract Discussion', NULL, 18, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(262, 'view_contract_discussion', 'View Contract Discussion', NULL, 18, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(263, 'delete_contract_discussion', 'Delete Contract Discussion', NULL, 18, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(264, 'add_contract_files', 'Add Contract Files', NULL, 18, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(265, 'view_contract_files', 'View Contract Files', NULL, 18, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(266, 'delete_contract_files', 'Delete Contract Files', NULL, 18, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(267, 'manage_contract_template', 'Manage Contract Template', NULL, 18, 1, '{\"all\":4, \"added\":1, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(268, 'view_task_report', 'View Task Report', NULL, 19, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(269, 'view_time_log_report', 'View Time Log Report', NULL, 19, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(270, 'view_finance_report', 'View Finance Report', NULL, 19, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(271, 'view_income_expense_report', 'View Income Vs Expense Report', NULL, 19, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(272, 'view_leave_report', 'View Leave Report', NULL, 19, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(273, 'view_attendance_report', 'View Attendance Report', NULL, 19, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(274, 'view_expense_report', 'View Expense Report', NULL, 19, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(275, 'view_lead_report', 'View Lead Report', NULL, 19, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(276, 'view_sales_report', 'View Sales Report', NULL, 19, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(277, 'manage_company_setting', 'Manage Company Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(278, 'manage_app_setting', 'Manage App Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(279, 'manage_notification_setting', 'Manage Notification Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(280, 'manage_currency_setting', 'Manage Currency Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(281, 'manage_payment_setting', 'Manage Payment Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(282, 'manage_finance_setting', 'Manage Finance Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(283, 'manage_ticket_setting', 'Manage Ticket Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:52', '2026-01-13 19:46:52'),
(284, 'manage_project_setting', 'Manage Project Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(285, 'manage_attendance_setting', 'Manage Attendance Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(286, 'manage_leave_setting', 'Manage Leave Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(287, 'manage_custom_field_setting', 'Manage Custom Field Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(288, 'manage_message_setting', 'Manage Message Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(289, 'manage_storage_setting', 'Manage Storage Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(290, 'manage_language_setting', 'Manage Language Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(291, 'manage_lead_setting', 'Manage Lead Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(292, 'manage_time_log_setting', 'Manage Time Log Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(293, 'manage_task_setting', 'Manage Task Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(294, 'manage_social_login_setting', 'Manage Social Login Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(295, 'manage_security_setting', 'Manage Security Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(296, 'manage_gdpr_setting', 'Manage Gdpr Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(297, 'manage_theme_setting', 'Manage Theme Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(298, 'manage_role_permission_setting', 'Manage Role Permission Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(299, 'manage_module_setting', 'Manage Module Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(300, 'manage_google_calendar_setting', 'Manage Google Calendar Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(301, 'manage_contract_setting', 'Manage Contract Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(302, 'manage_custom_link_setting', 'Manage Custom Link Setting', NULL, 20, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(303, 'view_overview_dashboard', 'View Overview Dashboard', NULL, 21, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(304, 'view_project_dashboard', 'View Project Dashboard', NULL, 21, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(305, 'view_client_dashboard', 'View Client Dashboard', NULL, 21, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(306, 'view_hr_dashboard', 'View Hr Dashboard', NULL, 21, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(307, 'view_ticket_dashboard', 'View Ticket Dashboard', NULL, 21, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(308, 'view_finance_dashboard', 'View Finance Dashboard', NULL, 21, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(309, 'add_order', 'Add Order', NULL, 22, 0, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(310, 'view_order', 'View Order', NULL, 22, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(311, 'edit_order', 'Edit Order', NULL, 22, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(312, 'delete_order', 'Delete Order', NULL, 22, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(313, 'view_project_orders', 'View Project Orders', NULL, 22, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(314, 'add_knowledgebase', 'Add Knowledgebase', NULL, 23, 0, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(315, 'view_knowledgebase', 'View Knowledgebase', NULL, 23, 0, '{\"all\":4,\"added\":1,\"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(316, 'edit_knowledgebase', 'Edit Knowledgebase', NULL, 23, 0, '{\"all\":4,\"added\":1,\"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(317, 'delete_knowledgebase', 'Delete Knowledgebase', NULL, 23, 0, '{\"all\":4,\"added\":1,\"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(318, 'add_bankaccount', 'Add Bankaccount', NULL, 24, 0, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(319, 'view_bankaccount', 'View Bankaccount', NULL, 24, 0, '{\"all\":4,\"added\":1, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(320, 'edit_bankaccount', 'Edit Bankaccount', NULL, 24, 0, '{\"all\":4,\"added\":1, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(321, 'delete_bankaccount', 'Delete Bankaccount', NULL, 24, 0, '{\"all\":4,\"added\":1, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(322, 'add_bank_transfer', 'Add Bank Transfer', NULL, 24, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(323, 'add_bank_deposit', 'Add Bank Deposit', NULL, 24, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(324, 'add_bank_withdraw', 'Add Bank Withdraw', NULL, 24, 1, '{\"all\":4, \"none\":5}', '2026-01-13 19:46:53', '2026-01-13 19:46:53'),
(325, 'manage_test_push_notification', 'Manage Test Push Notification', NULL, 26, 1, '{\"all\":4, \"none\":5}', '2026-01-13 20:37:13', '2026-01-13 20:37:13'),
(326, 'manage_rest_api_settings', 'Manage Rest Api Settings', NULL, 26, 1, '{\"all\":4, \"none\":5}', '2026-01-13 20:37:13', '2026-01-13 20:37:13'),
(327, 'project_labels', 'Project Labels', NULL, 5, 1, '{\"all\":4, \"none\":5}', '2026-01-13 21:35:28', '2026-01-13 21:35:28'),
(328, 'view_employee_menu', 'View Employee Menu', NULL, 4, 1, '{\"all\":4, \"none\":5}', '2026-01-13 21:35:37', '2026-01-13 21:35:37'),
(329, 'add_letter', 'Add letter', NULL, 27, 0, '{\"all\":4, \"none\":5}', '2026-01-13 21:38:06', '2026-01-13 21:38:06'),
(330, 'view_letter', 'View letter', NULL, 27, 0, '{\"all\":4, \"none\":5}', '2026-01-13 21:38:06', '2026-01-13 21:38:06'),
(331, 'edit_letter', 'Edit letter', NULL, 27, 0, '{\"all\":4, \"none\":5}', '2026-01-13 21:38:06', '2026-01-13 21:38:06'),
(332, 'delete_letter', 'Delete letter', NULL, 27, 0, '{\"all\":4, \"none\":5}', '2026-01-13 21:38:06', '2026-01-13 21:38:06'),
(333, 'add_template', 'Add template', NULL, 27, 1, '{\"all\":4, \"none\":5}', '2026-01-13 21:38:06', '2026-01-13 21:38:06'),
(334, 'view_template', 'View template', NULL, 27, 1, '{\"all\":4, \"none\":5}', '2026-01-13 21:38:06', '2026-01-13 21:38:06'),
(335, 'edit_template', 'Edit template', NULL, 27, 1, '{\"all\":4, \"none\":5}', '2026-01-13 21:38:06', '2026-01-13 21:38:06'),
(336, 'delete_template', 'Delete template', NULL, 27, 1, '{\"all\":4, \"none\":5}', '2026-01-13 21:38:06', '2026-01-13 21:38:06'),
(337, 'manage_sms_settings', 'Manage Sms Settings', NULL, 28, 1, '{\"all\":4, \"none\":5}', '2026-01-13 21:53:17', '2026-01-13 21:53:17'),
(338, 'add_webhooks', 'Add Webhooks', NULL, 29, 0, '{\"all\":4, \"none\":5}', '2026-01-13 21:55:20', '2026-01-13 21:55:20'),
(339, 'view_webhooks', 'View Webhooks', NULL, 29, 0, '{\"all\":4, \"none\":5}', '2026-01-13 21:55:20', '2026-01-13 21:55:20'),
(340, 'edit_webhooks', 'Edit Webhooks', NULL, 29, 0, '{\"all\":4, \"none\":5}', '2026-01-13 21:55:20', '2026-01-13 21:55:20'),
(341, 'delete_webhooks', 'Delete Webhooks', NULL, 29, 0, '{\"all\":4, \"none\":5}', '2026-01-13 21:55:20', '2026-01-13 21:55:20'),
(342, 'view_webhooks_logs', 'View Webhooks Logs', NULL, 29, 1, '{\"all\":4, \"none\":5}', '2026-01-13 21:55:20', '2026-01-13 21:55:20'),
(343, 'add_zoom_meetings', 'Add Meetings', NULL, 30, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 21:57:26', '2026-01-13 21:57:27');
INSERT INTO `permissions` (`id`, `name`, `display_name`, `description`, `module_id`, `is_custom`, `allowed_permissions`, `created_at`, `updated_at`) VALUES
(344, 'view_zoom_meetings', 'View Meetings', NULL, 30, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 21:57:26', '2026-01-13 21:57:27'),
(345, 'edit_zoom_meetings', 'Edit Meetings', NULL, 30, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 21:57:26', '2026-01-13 21:57:27'),
(346, 'delete_zoom_meetings', 'Delete Meetings', NULL, 30, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-13 21:57:26', '2026-01-13 21:57:27'),
(347, 'manage_zoom_category', 'Manage Zoom category', NULL, 30, 1, '{\"all\":4, \"none\":5}', '2026-01-13 21:57:26', '2026-01-13 21:57:27'),
(348, 'manage_skill', 'Manage Skills', NULL, 31, 1, '{\"all\":4, \"none\":5}', NULL, NULL),
(349, 'add_job', 'Add Job', NULL, 31, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', NULL, NULL),
(350, 'view_job', 'View Job', NULL, 31, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', NULL, NULL),
(351, 'edit_job', 'Edit Job', NULL, 31, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', NULL, NULL),
(352, 'delete_job', 'Delete Job', NULL, 31, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', NULL, NULL),
(353, 'add_job_application', 'Add Job Application', NULL, 31, 1, '{\"all\":4,\"added\":1, \"none\":5}', NULL, NULL),
(354, 'view_job_application', 'View Job Application', NULL, 31, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', NULL, NULL),
(355, 'edit_job_application', 'Edit Job Application', NULL, 31, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', NULL, NULL),
(356, 'delete_job_application', 'Delete Job Application', NULL, 31, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', NULL, NULL),
(357, 'add_notes', 'Add Notes', NULL, 31, 1, '{\"all\":4,\"added\":1, \"none\":5}', NULL, NULL),
(358, 'edit_notes', 'Edit Notes', NULL, 31, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', NULL, NULL),
(359, 'delete_notes', 'Delete Notes', NULL, 31, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', NULL, NULL),
(360, 'add_application_status', 'Add Application Status', NULL, 31, 1, '{\"all\":4, \"none\":5}', NULL, NULL),
(361, 'edit_application_status', 'Edit Application Status', NULL, 31, 1, '{\"all\":4, \"none\":5}', NULL, NULL),
(362, 'delete_application_status', 'Delete Application Status', NULL, 31, 1, '{\"all\":4, \"none\":5}', NULL, NULL),
(363, 'change_application_status', 'Change Application Status', NULL, 31, 1, '{\"all\":4, \"none\":5}', NULL, NULL),
(364, 'add_interview_schedule', 'Add Interview Schedule', NULL, 31, 1, '{\"all\":4,\"added\":1, \"none\":5}', NULL, NULL),
(365, 'view_interview_schedule', 'View Interview Schedule', NULL, 31, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', NULL, NULL),
(366, 'edit_interview_schedule', 'Edit Interview Schedule', NULL, 31, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', NULL, NULL),
(367, 'delete_interview_schedule', 'Delete Interview Schedule', NULL, 31, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', NULL, NULL),
(368, 'reschedule_interview', 'Reschedule Interview', NULL, 31, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', NULL, NULL),
(369, 'add_recommendation_status', 'Add Recommendation Status', NULL, 31, 1, '{\"all\":4, \"none\":5}', NULL, NULL),
(370, 'edit_recommendation_status', 'Edit Recommendation Status', NULL, 31, 1, '{\"all\":4, \"none\":5}', NULL, NULL),
(371, 'delete_recommendation_status', 'Delete Recommendation Status', NULL, 31, 1, '{\"all\":4, \"none\":5}', NULL, NULL),
(372, 'add_recruiter', 'Add Recruiter', NULL, 31, 1, '{\"all\":4, \"none\":5}', NULL, NULL),
(373, 'edit_recruiter', 'Edit Recruiter', NULL, 31, 1, '{\"all\":4, \"none\":5}', NULL, NULL),
(374, 'delete_recruiter', 'Delete Recruiter', NULL, 31, 1, '{\"all\":4, \"none\":5}', NULL, NULL),
(375, 'add_offer_letter', 'Add Offer Letter', NULL, 31, 1, '{\"all\":4,\"added\":1, \"none\":5}', NULL, NULL),
(376, 'view_offer_letter', 'View Offer Letter', NULL, 31, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', NULL, NULL),
(377, 'edit_offer_letter', 'Edit Offer Letter', NULL, 31, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', NULL, NULL),
(378, 'delete_offer_letter', 'Delete Offer Letter', NULL, 31, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', NULL, NULL),
(379, 'add_footer_link', 'Add Footer Link', NULL, 31, 1, '{\"all\":4, \"none\":5}', NULL, NULL),
(380, 'edit_footer_link', 'Edit Footer Link', NULL, 31, 1, '{\"all\":4, \"none\":5}', NULL, NULL),
(381, 'delete_footer_link', 'Delete Footer Link', NULL, 31, 1, '{\"all\":4, \"none\":5}', NULL, NULL),
(382, 'view_report', 'View Report', NULL, 31, 1, '{\"all\":4, \"none\":5}', NULL, NULL),
(383, 'recruit_settings', 'Recruit Settings', NULL, 31, 1, '{\"all\":4, \"none\":5}', NULL, NULL),
(384, 'manage_job_category', 'Manage Job Category', NULL, 31, 1, '{\"all\":4, \"none\":5}', '2026-01-13 22:03:33', '2026-01-13 22:03:33'),
(385, 'manage_job_sub_category', 'Manage Job Sub Category', NULL, 31, 1, '{\"all\":4, \"none\":5}', '2026-01-13 22:03:33', '2026-01-13 22:03:33'),
(386, 'view_dashboard', 'View Dashboard', NULL, 31, 1, '{\"all\":4, \"none\":5}', '2026-01-13 22:03:45', '2026-01-13 22:03:45'),
(387, 'add_vendor', 'Add Vendor', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(388, 'view_vendor', 'View Vendor', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(389, 'edit_vendor', 'Edit Vendor', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(390, 'delete_vendor', 'Delete Vendor', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(391, 'manage_vendor_contact', 'Manage Vendor Contact', NULL, 32, 1, '{\"all\":4, \"none\":5}', '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(392, 'manage_vendor_note', 'Manage Vendor Note', NULL, 32, 1, '{\"all\":4, \"none\":5}', '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(393, 'add_purchase_order', 'Add Purchase Order', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(394, 'view_purchase_order', 'View Purchase Order', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(395, 'edit_purchase_order', 'Edit Purchase Order', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(396, 'delete_purchase_order', 'Delete Purchase Order', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(397, 'add_bill', 'Add Bill', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(398, 'view_bill', 'View Bill', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(399, 'edit_bill', 'Edit Bill', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(400, 'delete_bill', 'Delete Bill', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(401, 'add_vendor_payment', 'Add Vendor Payment', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(402, 'view_vendor_payment', 'View Vendor Payment', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(403, 'edit_vendor_payment', 'Edit Vendor Payment', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(404, 'delete_vendor_payment', 'Delete Vendor Payment', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(405, 'add_vendor_credit', 'Add Vendor Credit', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(406, 'view_vendor_credit', 'View Vendor Credit', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(407, 'edit_vendor_credit', 'Edit Vendor Credit', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(408, 'delete_vendor_credit', 'Delete Vendor Credit', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(409, 'add_inventory', 'Add Inventory', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(410, 'view_inventory', 'View Inventory', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(411, 'edit_inventory', 'Edit Inventory', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(412, 'delete_inventory', 'Delete Inventory', NULL, 32, 1, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(413, 'manage_stock_adjustment', 'Manage Stock Adjustment', NULL, 32, 1, '{\"all\":4, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(414, 'manage_inventory_adjustment', 'Manage Inventory Adjustment', NULL, 32, 1, '{\"all\":4, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(415, 'view_order_report', 'View Order Report', NULL, 32, 1, '{\"all\":4, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(416, 'view_vendor_report', 'View Vendor Report', NULL, 32, 1, '{\"all\":4, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(417, 'link_order_bank_account', 'Link Order Bank Account', NULL, 32, 1, '{\"all\":4, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(418, 'view_inventory_valuation_summary', 'View Inventory Valuation Summary', NULL, 32, 1, '{\"all\":4, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(419, 'view_inventory_summary', 'View Inventory Summary', NULL, 32, 1, '{\"all\":4, \"none\":5}', '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(420, 'view_purchase_setting', 'View Purchase Setting', NULL, 32, 1, '{\"all\":4, \"none\":5}', '2026-01-14 05:59:17', '2026-01-14 05:59:17'),
(421, 'manage_salary_payment_method', 'Manage Salary Payment Method', NULL, 33, 1, '{\"all\":4, \"none\":5}', '2026-01-14 06:02:03', '2026-01-14 06:02:03'),
(422, 'manage_salary_component', 'Manage Salary Component', NULL, 33, 1, '{\"all\":4, \"none\":5}', '2026-01-14 06:02:03', '2026-01-14 06:02:03'),
(423, 'manage_salary_group', 'Manage Salary Group', NULL, 33, 1, '{\"all\":4, \"none\":5}', '2026-01-14 06:02:03', '2026-01-14 06:02:03'),
(424, 'manage_salary_tds', 'Manage Salary Tds', NULL, 33, 1, '{\"all\":4, \"none\":5}', '2026-01-14 06:02:03', '2026-01-14 06:02:03'),
(425, 'manage_employee_salary', 'Manage Employee Salary', NULL, 33, 1, '{\"all\":4, \"none\":5}', '2026-01-14 06:02:03', '2026-01-14 06:02:03'),
(426, 'add_payroll', 'Add Payroll', NULL, 33, 0, '{\"all\":4, \"none\":5}', '2026-01-14 06:02:03', '2026-01-14 06:02:03'),
(427, 'view_payroll', 'View Payroll', NULL, 33, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 06:02:03', '2026-01-14 06:02:03'),
(428, 'edit_payroll', 'Edit Payroll', NULL, 33, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 06:02:03', '2026-01-14 06:02:03'),
(429, 'delete_payroll', 'Delete Payroll', NULL, 33, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', '2026-01-14 06:02:03', '2026-01-14 06:02:03'),
(430, 'add_qrcode', 'Add QrCode', NULL, 34, 0, '{\"all\":4, \"none\":5}', '2026-01-14 06:03:38', '2026-01-14 06:03:38'),
(431, 'view_qrcode', 'View QrCode', NULL, 34, 0, '{\"all\":4, \"none\":5}', '2026-01-14 06:03:38', '2026-01-14 06:03:38'),
(432, 'edit_qrcode', 'Edit QrCode', NULL, 34, 0, '{\"all\":4, \"none\":5}', '2026-01-14 06:03:38', '2026-01-14 06:03:38'),
(433, 'delete_qrcode', 'Delete QrCode', NULL, 34, 0, '{\"all\":4, \"none\":5}', '2026-01-14 06:03:38', '2026-01-14 06:03:38'),
(434, 'add_asset', 'Add Asset', NULL, 35, 0, '{\"all\":4, \"none\":5}', NULL, '2026-01-14 06:05:53'),
(435, 'view_asset', 'View Asset', NULL, 35, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', NULL, '2026-01-14 06:05:53'),
(436, 'edit_asset', 'Edit Asset', NULL, 35, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', NULL, '2026-01-14 06:05:53'),
(437, 'delete_asset', 'Delete Asset', NULL, 35, 0, '{\"all\":4, \"added\":1, \"owned\":2,\"both\":3, \"none\":5}', NULL, '2026-01-14 06:05:53'),
(438, 'add_assets_type', 'Add Assets Type', NULL, 35, 1, '{\"all\":4, \"none\":5}', '2026-01-14 06:05:53', '2026-01-14 06:05:53'),
(439, 'edit_assets_type', 'Edit Assets Type', NULL, 35, 1, '{\"all\":4, \"none\":5}', '2026-01-14 06:05:53', '2026-01-14 06:05:53'),
(440, 'view_assets_type', 'View Assets Type', NULL, 35, 1, '{\"all\":4, \"none\":5}', '2026-01-14 06:05:53', '2026-01-14 06:05:53'),
(441, 'delete_assets_type', 'Delete Assets Type', NULL, 35, 1, '{\"all\":4, \"none\":5}', '2026-01-14 06:05:53', '2026-01-14 06:05:53'),
(442, 'edit_assets_history', 'Edit Assets History', NULL, 35, 1, '{\"all\":4, \"none\":5}', '2026-01-14 06:05:53', '2026-01-14 06:05:53'),
(443, 'delete_assets_history', 'Delete Assets History', NULL, 35, 1, '{\"all\":4, \"none\":5}', '2026-01-14 06:05:53', '2026-01-14 06:05:53'),
(444, 'view_assets_history', 'View Assets History', NULL, 35, 1, '{\"all\":4, \"none\":5}', '2026-01-14 06:05:53', '2026-01-14 06:05:53');

-- --------------------------------------------------------

--
-- Table structure for table `permission_role`
--

DROP TABLE IF EXISTS `permission_role`;
CREATE TABLE IF NOT EXISTS `permission_role` (
  `permission_id` int UNSIGNED NOT NULL,
  `role_id` int UNSIGNED NOT NULL,
  `permission_type_id` bigint UNSIGNED NOT NULL DEFAULT '5',
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `permission_role_role_id_foreign` (`role_id`),
  KEY `permission_role_permission_type_id_foreign` (`permission_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permission_role`
--

INSERT INTO `permission_role` (`permission_id`, `role_id`, `permission_type_id`) VALUES
(79, 2, 1),
(79, 3, 1),
(82, 2, 1),
(82, 3, 1),
(83, 2, 1),
(83, 3, 1),
(121, 2, 1),
(123, 2, 1),
(124, 2, 1),
(131, 2, 1),
(134, 2, 1),
(135, 2, 1),
(138, 2, 1),
(138, 3, 1),
(139, 2, 1),
(139, 3, 1),
(142, 2, 1),
(142, 3, 1),
(143, 2, 1),
(143, 3, 1),
(167, 2, 1),
(169, 2, 1),
(174, 2, 1),
(174, 3, 1),
(176, 3, 1),
(177, 2, 1),
(177, 3, 1),
(192, 2, 1),
(198, 2, 1),
(200, 2, 1),
(220, 2, 1),
(225, 2, 1),
(226, 2, 1),
(246, 2, 1),
(248, 2, 1),
(249, 2, 1),
(353, 3, 1),
(353, 4, 1),
(357, 4, 1),
(63, 2, 2),
(66, 2, 2),
(67, 2, 2),
(68, 2, 2),
(69, 2, 2),
(73, 2, 2),
(73, 3, 2),
(118, 2, 2),
(122, 3, 2),
(152, 3, 2),
(156, 3, 2),
(163, 3, 2),
(168, 3, 2),
(184, 2, 2),
(184, 3, 2),
(189, 2, 2),
(189, 3, 2),
(237, 2, 2),
(255, 3, 2),
(310, 3, 2),
(122, 2, 3),
(168, 2, 3),
(175, 2, 3),
(175, 3, 3),
(176, 2, 3),
(193, 2, 3),
(247, 2, 3),
(344, 3, 3),
(350, 4, 3),
(354, 4, 3),
(355, 4, 3),
(356, 4, 3),
(376, 3, 3),
(1, 1, 4),
(2, 1, 4),
(3, 1, 4),
(4, 1, 4),
(6, 1, 4),
(11, 1, 4),
(12, 1, 4),
(13, 1, 4),
(14, 1, 4),
(15, 1, 4),
(16, 1, 4),
(17, 1, 4),
(18, 1, 4),
(19, 1, 4),
(20, 1, 4),
(21, 1, 4),
(22, 1, 4),
(23, 1, 4),
(24, 1, 4),
(25, 1, 4),
(26, 1, 4),
(27, 1, 4),
(28, 1, 4),
(29, 1, 4),
(30, 1, 4),
(31, 1, 4),
(32, 1, 4),
(33, 1, 4),
(34, 1, 4),
(35, 1, 4),
(36, 1, 4),
(37, 1, 4),
(38, 1, 4),
(39, 1, 4),
(40, 1, 4),
(41, 1, 4),
(42, 1, 4),
(43, 1, 4),
(44, 1, 4),
(45, 1, 4),
(46, 1, 4),
(47, 1, 4),
(48, 1, 4),
(49, 1, 4),
(50, 1, 4),
(51, 1, 4),
(52, 1, 4),
(53, 1, 4),
(54, 1, 4),
(54, 2, 4),
(55, 1, 4),
(56, 1, 4),
(57, 1, 4),
(58, 1, 4),
(59, 1, 4),
(60, 1, 4),
(61, 1, 4),
(62, 1, 4),
(63, 1, 4),
(64, 1, 4),
(65, 1, 4),
(66, 1, 4),
(67, 1, 4),
(68, 1, 4),
(69, 1, 4),
(70, 1, 4),
(71, 1, 4),
(72, 1, 4),
(73, 1, 4),
(74, 1, 4),
(75, 1, 4),
(76, 1, 4),
(77, 1, 4),
(77, 2, 4),
(77, 3, 4),
(78, 1, 4),
(78, 2, 4),
(78, 3, 4),
(79, 1, 4),
(80, 1, 4),
(80, 2, 4),
(80, 3, 4),
(81, 1, 4),
(81, 2, 4),
(81, 3, 4),
(82, 1, 4),
(83, 1, 4),
(84, 1, 4),
(85, 1, 4),
(86, 1, 4),
(87, 1, 4),
(88, 1, 4),
(89, 1, 4),
(89, 2, 4),
(89, 3, 4),
(90, 1, 4),
(91, 1, 4),
(92, 1, 4),
(93, 1, 4),
(94, 1, 4),
(95, 1, 4),
(96, 1, 4),
(97, 1, 4),
(98, 1, 4),
(98, 2, 4),
(98, 3, 4),
(99, 1, 4),
(100, 1, 4),
(100, 2, 4),
(100, 3, 4),
(101, 1, 4),
(101, 3, 4),
(102, 1, 4),
(102, 3, 4),
(103, 1, 4),
(104, 1, 4),
(104, 3, 4),
(105, 1, 4),
(106, 1, 4),
(107, 1, 4),
(107, 2, 4),
(107, 3, 4),
(108, 1, 4),
(109, 1, 4),
(110, 1, 4),
(111, 1, 4),
(112, 1, 4),
(113, 1, 4),
(114, 1, 4),
(115, 1, 4),
(116, 1, 4),
(117, 1, 4),
(118, 1, 4),
(119, 1, 4),
(120, 1, 4),
(121, 1, 4),
(122, 1, 4),
(123, 1, 4),
(124, 1, 4),
(125, 1, 4),
(126, 1, 4),
(127, 1, 4),
(128, 1, 4),
(129, 1, 4),
(129, 2, 4),
(129, 3, 4),
(130, 1, 4),
(130, 2, 4),
(131, 1, 4),
(132, 1, 4),
(132, 2, 4),
(132, 3, 4),
(133, 1, 4),
(133, 2, 4),
(134, 1, 4),
(135, 1, 4),
(136, 1, 4),
(136, 2, 4),
(136, 3, 4),
(137, 1, 4),
(137, 2, 4),
(137, 3, 4),
(138, 1, 4),
(139, 1, 4),
(140, 1, 4),
(140, 2, 4),
(140, 3, 4),
(141, 1, 4),
(141, 2, 4),
(141, 3, 4),
(142, 1, 4),
(143, 1, 4),
(144, 1, 4),
(145, 1, 4),
(146, 1, 4),
(147, 1, 4),
(148, 1, 4),
(149, 1, 4),
(150, 1, 4),
(151, 1, 4),
(152, 1, 4),
(153, 1, 4),
(154, 1, 4),
(155, 1, 4),
(156, 1, 4),
(157, 1, 4),
(158, 1, 4),
(159, 1, 4),
(160, 1, 4),
(161, 1, 4),
(162, 1, 4),
(163, 1, 4),
(164, 1, 4),
(165, 1, 4),
(166, 1, 4),
(167, 1, 4),
(168, 1, 4),
(169, 1, 4),
(170, 1, 4),
(171, 1, 4),
(172, 1, 4),
(173, 1, 4),
(174, 1, 4),
(175, 1, 4),
(176, 1, 4),
(177, 1, 4),
(178, 1, 4),
(179, 1, 4),
(180, 1, 4),
(181, 1, 4),
(182, 1, 4),
(183, 1, 4),
(184, 1, 4),
(185, 1, 4),
(186, 1, 4),
(187, 1, 4),
(188, 1, 4),
(189, 1, 4),
(190, 1, 4),
(191, 1, 4),
(192, 1, 4),
(193, 1, 4),
(194, 1, 4),
(195, 1, 4),
(196, 1, 4),
(197, 1, 4),
(198, 1, 4),
(199, 1, 4),
(199, 2, 4),
(200, 1, 4),
(201, 1, 4),
(202, 1, 4),
(203, 1, 4),
(204, 1, 4),
(205, 1, 4),
(206, 1, 4),
(207, 1, 4),
(208, 1, 4),
(209, 1, 4),
(210, 1, 4),
(211, 1, 4),
(212, 1, 4),
(213, 1, 4),
(214, 1, 4),
(215, 1, 4),
(216, 1, 4),
(217, 1, 4),
(218, 1, 4),
(219, 1, 4),
(220, 1, 4),
(221, 1, 4),
(221, 2, 4),
(222, 1, 4),
(223, 1, 4),
(223, 2, 4),
(224, 1, 4),
(224, 2, 4),
(225, 1, 4),
(226, 1, 4),
(227, 1, 4),
(228, 1, 4),
(229, 1, 4),
(230, 1, 4),
(231, 1, 4),
(232, 1, 4),
(233, 1, 4),
(234, 1, 4),
(235, 1, 4),
(236, 1, 4),
(237, 1, 4),
(238, 1, 4),
(239, 1, 4),
(240, 1, 4),
(241, 1, 4),
(241, 3, 4),
(242, 1, 4),
(243, 1, 4),
(244, 1, 4),
(245, 1, 4),
(246, 1, 4),
(247, 1, 4),
(248, 1, 4),
(249, 1, 4),
(250, 1, 4),
(251, 1, 4),
(252, 1, 4),
(253, 1, 4),
(254, 1, 4),
(255, 1, 4),
(256, 1, 4),
(257, 1, 4),
(258, 1, 4),
(259, 1, 4),
(260, 1, 4),
(260, 3, 4),
(261, 1, 4),
(262, 1, 4),
(262, 3, 4),
(263, 1, 4),
(264, 1, 4),
(265, 1, 4),
(265, 3, 4),
(266, 1, 4),
(267, 1, 4),
(268, 1, 4),
(269, 1, 4),
(270, 1, 4),
(271, 1, 4),
(272, 1, 4),
(273, 1, 4),
(274, 1, 4),
(275, 1, 4),
(276, 1, 4),
(277, 1, 4),
(278, 1, 4),
(279, 1, 4),
(280, 1, 4),
(281, 1, 4),
(282, 1, 4),
(283, 1, 4),
(284, 1, 4),
(285, 1, 4),
(286, 1, 4),
(287, 1, 4),
(288, 1, 4),
(289, 1, 4),
(290, 1, 4),
(291, 1, 4),
(292, 1, 4),
(293, 1, 4),
(294, 1, 4),
(295, 1, 4),
(296, 1, 4),
(297, 1, 4),
(298, 1, 4),
(299, 1, 4),
(300, 1, 4),
(301, 1, 4),
(302, 1, 4),
(303, 1, 4),
(304, 1, 4),
(305, 1, 4),
(306, 1, 4),
(307, 1, 4),
(308, 1, 4),
(309, 1, 4),
(309, 3, 4),
(310, 1, 4),
(311, 1, 4),
(312, 1, 4),
(313, 1, 4),
(314, 1, 4),
(315, 1, 4),
(316, 1, 4),
(317, 1, 4),
(318, 1, 4),
(319, 1, 4),
(320, 1, 4),
(321, 1, 4),
(322, 1, 4),
(323, 1, 4),
(324, 1, 4),
(325, 1, 4),
(326, 1, 4),
(327, 1, 4),
(328, 1, 4),
(328, 2, 4),
(329, 1, 4),
(330, 1, 4),
(331, 1, 4),
(332, 1, 4),
(333, 1, 4),
(334, 1, 4),
(335, 1, 4),
(336, 1, 4),
(337, 1, 4),
(338, 1, 4),
(339, 1, 4),
(340, 1, 4),
(341, 1, 4),
(342, 1, 4),
(343, 1, 4),
(344, 1, 4),
(345, 1, 4),
(346, 1, 4),
(347, 1, 4),
(348, 1, 4),
(349, 1, 4),
(350, 1, 4),
(350, 3, 4),
(351, 1, 4),
(352, 1, 4),
(353, 1, 4),
(354, 1, 4),
(355, 1, 4),
(356, 1, 4),
(357, 1, 4),
(358, 1, 4),
(359, 1, 4),
(360, 1, 4),
(361, 1, 4),
(362, 1, 4),
(363, 1, 4),
(364, 1, 4),
(365, 1, 4),
(366, 1, 4),
(367, 1, 4),
(368, 1, 4),
(369, 1, 4),
(370, 1, 4),
(371, 1, 4),
(372, 1, 4),
(373, 1, 4),
(374, 1, 4),
(375, 1, 4),
(376, 1, 4),
(377, 1, 4),
(378, 1, 4),
(379, 1, 4),
(380, 1, 4),
(381, 1, 4),
(382, 1, 4),
(383, 1, 4),
(384, 1, 4),
(385, 1, 4),
(386, 1, 4),
(387, 1, 4),
(388, 1, 4),
(389, 1, 4),
(390, 1, 4),
(391, 1, 4),
(392, 1, 4),
(393, 1, 4),
(394, 1, 4),
(395, 1, 4),
(396, 1, 4),
(397, 1, 4),
(398, 1, 4),
(399, 1, 4),
(400, 1, 4),
(401, 1, 4),
(402, 1, 4),
(403, 1, 4),
(404, 1, 4),
(405, 1, 4),
(406, 1, 4),
(407, 1, 4),
(408, 1, 4),
(409, 1, 4),
(410, 1, 4),
(411, 1, 4),
(412, 1, 4),
(413, 1, 4),
(414, 1, 4),
(415, 1, 4),
(416, 1, 4),
(417, 1, 4),
(418, 1, 4),
(419, 1, 4),
(420, 1, 4),
(421, 1, 4),
(422, 1, 4),
(423, 1, 4),
(424, 1, 4),
(425, 1, 4),
(426, 1, 4),
(427, 1, 4),
(428, 1, 4),
(429, 1, 4),
(430, 1, 4),
(431, 1, 4),
(432, 1, 4),
(433, 1, 4),
(434, 1, 4),
(435, 1, 4),
(436, 1, 4),
(437, 1, 4),
(438, 1, 4),
(439, 1, 4),
(440, 1, 4),
(441, 1, 4),
(442, 1, 4),
(443, 1, 4),
(444, 1, 4),
(1, 2, 5),
(1, 3, 5),
(1, 4, 5),
(2, 2, 5),
(2, 3, 5),
(2, 4, 5),
(3, 2, 5),
(3, 3, 5),
(3, 4, 5),
(4, 2, 5),
(4, 3, 5),
(4, 4, 5),
(6, 2, 5),
(6, 3, 5),
(6, 4, 5),
(11, 2, 5),
(11, 3, 5),
(11, 4, 5),
(12, 2, 5),
(12, 3, 5),
(12, 4, 5),
(13, 2, 5),
(13, 3, 5),
(13, 4, 5),
(14, 2, 5),
(14, 3, 5),
(14, 4, 5),
(15, 2, 5),
(15, 3, 5),
(15, 4, 5),
(16, 2, 5),
(16, 3, 5),
(16, 4, 5),
(17, 2, 5),
(17, 3, 5),
(17, 4, 5),
(18, 2, 5),
(18, 3, 5),
(18, 4, 5),
(19, 2, 5),
(19, 3, 5),
(19, 4, 5),
(20, 2, 5),
(20, 3, 5),
(20, 4, 5),
(21, 2, 5),
(21, 3, 5),
(21, 4, 5),
(22, 2, 5),
(22, 3, 5),
(22, 4, 5),
(23, 2, 5),
(23, 3, 5),
(23, 4, 5),
(24, 2, 5),
(24, 3, 5),
(24, 4, 5),
(25, 2, 5),
(25, 3, 5),
(25, 4, 5),
(26, 2, 5),
(26, 3, 5),
(26, 4, 5),
(27, 2, 5),
(27, 3, 5),
(27, 4, 5),
(28, 2, 5),
(28, 3, 5),
(28, 4, 5),
(29, 2, 5),
(29, 3, 5),
(29, 4, 5),
(30, 2, 5),
(30, 3, 5),
(30, 4, 5),
(31, 2, 5),
(31, 3, 5),
(31, 4, 5),
(32, 2, 5),
(32, 3, 5),
(32, 4, 5),
(33, 2, 5),
(33, 3, 5),
(33, 4, 5),
(34, 2, 5),
(34, 3, 5),
(34, 4, 5),
(35, 2, 5),
(35, 3, 5),
(35, 4, 5),
(36, 2, 5),
(36, 3, 5),
(36, 4, 5),
(37, 2, 5),
(37, 3, 5),
(37, 4, 5),
(38, 2, 5),
(38, 3, 5),
(38, 4, 5),
(39, 2, 5),
(39, 3, 5),
(39, 4, 5),
(40, 2, 5),
(40, 3, 5),
(40, 4, 5),
(41, 2, 5),
(41, 3, 5),
(41, 4, 5),
(42, 2, 5),
(42, 3, 5),
(42, 4, 5),
(43, 2, 5),
(43, 3, 5),
(43, 4, 5),
(44, 2, 5),
(44, 3, 5),
(44, 4, 5),
(45, 2, 5),
(45, 3, 5),
(45, 4, 5),
(46, 2, 5),
(46, 3, 5),
(46, 4, 5),
(47, 2, 5),
(47, 3, 5),
(47, 4, 5),
(48, 2, 5),
(48, 3, 5),
(48, 4, 5),
(49, 2, 5),
(49, 3, 5),
(49, 4, 5),
(50, 2, 5),
(50, 3, 5),
(50, 4, 5),
(51, 2, 5),
(51, 3, 5),
(51, 4, 5),
(52, 2, 5),
(52, 3, 5),
(52, 4, 5),
(53, 2, 5),
(53, 3, 5),
(53, 4, 5),
(54, 3, 5),
(54, 4, 5),
(55, 2, 5),
(55, 3, 5),
(55, 4, 5),
(56, 2, 5),
(56, 3, 5),
(56, 4, 5),
(57, 2, 5),
(57, 3, 5),
(57, 4, 5),
(58, 2, 5),
(58, 3, 5),
(58, 4, 5),
(59, 2, 5),
(59, 3, 5),
(59, 4, 5),
(60, 2, 5),
(60, 3, 5),
(60, 4, 5),
(61, 2, 5),
(61, 3, 5),
(61, 4, 5),
(62, 2, 5),
(62, 3, 5),
(62, 4, 5),
(63, 3, 5),
(63, 4, 5),
(64, 2, 5),
(64, 3, 5),
(64, 4, 5),
(65, 2, 5),
(65, 3, 5),
(65, 4, 5),
(66, 3, 5),
(66, 4, 5),
(67, 3, 5),
(67, 4, 5),
(68, 3, 5),
(68, 4, 5),
(69, 3, 5),
(69, 4, 5),
(70, 2, 5),
(70, 3, 5),
(70, 4, 5),
(71, 2, 5),
(71, 3, 5),
(71, 4, 5),
(72, 2, 5),
(72, 3, 5),
(72, 4, 5),
(73, 4, 5),
(74, 2, 5),
(74, 3, 5),
(74, 4, 5),
(75, 2, 5),
(75, 3, 5),
(75, 4, 5),
(76, 2, 5),
(76, 3, 5),
(76, 4, 5),
(77, 4, 5),
(78, 4, 5),
(79, 4, 5),
(80, 4, 5),
(81, 4, 5),
(82, 4, 5),
(83, 4, 5),
(84, 2, 5),
(84, 3, 5),
(84, 4, 5),
(85, 2, 5),
(85, 3, 5),
(85, 4, 5),
(86, 2, 5),
(86, 3, 5),
(86, 4, 5),
(87, 2, 5),
(87, 3, 5),
(87, 4, 5),
(88, 2, 5),
(88, 3, 5),
(88, 4, 5),
(89, 4, 5),
(90, 2, 5),
(90, 3, 5),
(90, 4, 5),
(91, 2, 5),
(91, 3, 5),
(91, 4, 5),
(92, 2, 5),
(92, 3, 5),
(92, 4, 5),
(93, 2, 5),
(93, 3, 5),
(93, 4, 5),
(94, 2, 5),
(94, 3, 5),
(94, 4, 5),
(95, 2, 5),
(95, 3, 5),
(95, 4, 5),
(96, 2, 5),
(96, 3, 5),
(96, 4, 5),
(97, 2, 5),
(97, 3, 5),
(97, 4, 5),
(98, 4, 5),
(99, 2, 5),
(99, 3, 5),
(99, 4, 5),
(100, 4, 5),
(101, 2, 5),
(101, 4, 5),
(102, 2, 5),
(102, 4, 5),
(103, 2, 5),
(103, 3, 5),
(103, 4, 5),
(104, 2, 5),
(104, 4, 5),
(105, 2, 5),
(105, 3, 5),
(105, 4, 5),
(106, 2, 5),
(106, 3, 5),
(106, 4, 5),
(107, 4, 5),
(108, 2, 5),
(108, 3, 5),
(108, 4, 5),
(109, 2, 5),
(109, 3, 5),
(109, 4, 5),
(110, 2, 5),
(110, 3, 5),
(110, 4, 5),
(111, 2, 5),
(111, 3, 5),
(111, 4, 5),
(112, 2, 5),
(112, 3, 5),
(112, 4, 5),
(113, 2, 5),
(113, 3, 5),
(113, 4, 5),
(114, 2, 5),
(114, 3, 5),
(114, 4, 5),
(115, 2, 5),
(115, 3, 5),
(115, 4, 5),
(116, 2, 5),
(116, 3, 5),
(116, 4, 5),
(117, 2, 5),
(117, 3, 5),
(117, 4, 5),
(118, 3, 5),
(118, 4, 5),
(119, 2, 5),
(119, 3, 5),
(119, 4, 5),
(120, 2, 5),
(120, 3, 5),
(120, 4, 5),
(121, 3, 5),
(121, 4, 5),
(122, 4, 5),
(123, 3, 5),
(123, 4, 5),
(124, 3, 5),
(124, 4, 5),
(125, 2, 5),
(125, 3, 5),
(125, 4, 5),
(126, 2, 5),
(126, 3, 5),
(126, 4, 5),
(127, 2, 5),
(127, 3, 5),
(127, 4, 5),
(128, 2, 5),
(128, 3, 5),
(128, 4, 5),
(129, 4, 5),
(130, 3, 5),
(130, 4, 5),
(131, 3, 5),
(131, 4, 5),
(132, 4, 5),
(133, 3, 5),
(133, 4, 5),
(134, 3, 5),
(134, 4, 5),
(135, 3, 5),
(135, 4, 5),
(136, 4, 5),
(137, 4, 5),
(138, 4, 5),
(139, 4, 5),
(140, 4, 5),
(141, 4, 5),
(142, 4, 5),
(143, 4, 5),
(144, 2, 5),
(144, 3, 5),
(144, 4, 5),
(145, 2, 5),
(145, 3, 5),
(145, 4, 5),
(146, 2, 5),
(146, 3, 5),
(146, 4, 5),
(147, 2, 5),
(147, 3, 5),
(147, 4, 5),
(148, 2, 5),
(148, 3, 5),
(148, 4, 5),
(149, 2, 5),
(149, 3, 5),
(149, 4, 5),
(150, 2, 5),
(150, 3, 5),
(150, 4, 5),
(151, 2, 5),
(151, 3, 5),
(151, 4, 5),
(152, 2, 5),
(152, 4, 5),
(153, 2, 5),
(153, 3, 5),
(153, 4, 5),
(154, 2, 5),
(154, 3, 5),
(154, 4, 5),
(155, 2, 5),
(155, 3, 5),
(155, 4, 5),
(156, 2, 5),
(156, 4, 5),
(157, 2, 5),
(157, 3, 5),
(157, 4, 5),
(158, 2, 5),
(158, 3, 5),
(158, 4, 5),
(159, 2, 5),
(159, 3, 5),
(159, 4, 5),
(160, 2, 5),
(160, 3, 5),
(160, 4, 5),
(161, 2, 5),
(161, 3, 5),
(161, 4, 5),
(162, 2, 5),
(162, 3, 5),
(162, 4, 5),
(163, 2, 5),
(163, 4, 5),
(164, 2, 5),
(164, 3, 5),
(164, 4, 5),
(165, 2, 5),
(165, 3, 5),
(165, 4, 5),
(166, 2, 5),
(166, 3, 5),
(166, 4, 5),
(167, 3, 5),
(167, 4, 5),
(168, 4, 5),
(169, 3, 5),
(169, 4, 5),
(170, 2, 5),
(170, 3, 5),
(170, 4, 5),
(171, 2, 5),
(171, 3, 5),
(171, 4, 5),
(172, 2, 5),
(172, 3, 5),
(172, 4, 5),
(173, 2, 5),
(173, 3, 5),
(173, 4, 5),
(174, 4, 5),
(175, 4, 5),
(176, 4, 5),
(177, 4, 5),
(178, 2, 5),
(178, 3, 5),
(178, 4, 5),
(179, 2, 5),
(179, 3, 5),
(179, 4, 5),
(180, 2, 5),
(180, 3, 5),
(180, 4, 5),
(181, 2, 5),
(181, 3, 5),
(181, 4, 5),
(182, 2, 5),
(182, 3, 5),
(182, 4, 5),
(183, 2, 5),
(183, 3, 5),
(183, 4, 5),
(184, 4, 5),
(185, 2, 5),
(185, 3, 5),
(185, 4, 5),
(186, 2, 5),
(186, 3, 5),
(186, 4, 5),
(187, 2, 5),
(187, 3, 5),
(187, 4, 5),
(188, 2, 5),
(188, 3, 5),
(188, 4, 5),
(189, 4, 5),
(190, 2, 5),
(190, 3, 5),
(190, 4, 5),
(191, 2, 5),
(191, 3, 5),
(191, 4, 5),
(192, 3, 5),
(192, 4, 5),
(193, 3, 5),
(193, 4, 5),
(194, 2, 5),
(194, 3, 5),
(194, 4, 5),
(195, 2, 5),
(195, 3, 5),
(195, 4, 5),
(196, 2, 5),
(196, 3, 5),
(196, 4, 5),
(197, 2, 5),
(197, 3, 5),
(197, 4, 5),
(198, 3, 5),
(198, 4, 5),
(199, 3, 5),
(199, 4, 5),
(200, 3, 5),
(200, 4, 5),
(201, 2, 5),
(201, 3, 5),
(201, 4, 5),
(202, 2, 5),
(202, 3, 5),
(202, 4, 5),
(203, 2, 5),
(203, 3, 5),
(203, 4, 5),
(204, 2, 5),
(204, 3, 5),
(204, 4, 5),
(205, 2, 5),
(205, 3, 5),
(205, 4, 5),
(206, 2, 5),
(206, 3, 5),
(206, 4, 5),
(207, 2, 5),
(207, 3, 5),
(207, 4, 5),
(208, 2, 5),
(208, 3, 5),
(208, 4, 5),
(209, 2, 5),
(209, 3, 5),
(209, 4, 5),
(210, 2, 5),
(210, 3, 5),
(210, 4, 5),
(211, 2, 5),
(211, 3, 5),
(211, 4, 5),
(212, 2, 5),
(212, 3, 5),
(212, 4, 5),
(213, 2, 5),
(213, 3, 5),
(213, 4, 5),
(214, 2, 5),
(214, 3, 5),
(214, 4, 5),
(215, 2, 5),
(215, 3, 5),
(215, 4, 5),
(216, 2, 5),
(216, 3, 5),
(216, 4, 5),
(217, 2, 5),
(217, 3, 5),
(217, 4, 5),
(218, 2, 5),
(218, 3, 5),
(218, 4, 5),
(219, 2, 5),
(219, 3, 5),
(219, 4, 5),
(220, 3, 5),
(220, 4, 5),
(221, 3, 5),
(221, 4, 5),
(222, 2, 5),
(222, 3, 5),
(222, 4, 5),
(223, 3, 5),
(223, 4, 5),
(224, 3, 5),
(224, 4, 5),
(225, 3, 5),
(225, 4, 5),
(226, 3, 5),
(226, 4, 5),
(227, 2, 5),
(227, 3, 5),
(227, 4, 5),
(228, 2, 5),
(228, 3, 5),
(228, 4, 5),
(229, 2, 5),
(229, 3, 5),
(229, 4, 5),
(230, 2, 5),
(230, 3, 5),
(230, 4, 5),
(231, 2, 5),
(231, 3, 5),
(231, 4, 5),
(232, 2, 5),
(232, 3, 5),
(232, 4, 5),
(233, 2, 5),
(233, 3, 5),
(233, 4, 5),
(234, 2, 5),
(234, 3, 5),
(234, 4, 5),
(235, 2, 5),
(235, 3, 5),
(235, 4, 5),
(236, 2, 5),
(236, 3, 5),
(236, 4, 5),
(237, 3, 5),
(237, 4, 5),
(238, 2, 5),
(238, 3, 5),
(238, 4, 5),
(239, 2, 5),
(239, 3, 5),
(239, 4, 5),
(240, 2, 5),
(240, 3, 5),
(240, 4, 5),
(241, 2, 5),
(241, 4, 5),
(242, 2, 5),
(242, 3, 5),
(242, 4, 5),
(243, 2, 5),
(243, 3, 5),
(243, 4, 5),
(244, 2, 5),
(244, 3, 5),
(244, 4, 5),
(245, 2, 5),
(245, 3, 5),
(245, 4, 5),
(246, 3, 5),
(246, 4, 5),
(247, 3, 5),
(247, 4, 5),
(248, 3, 5),
(248, 4, 5),
(249, 3, 5),
(249, 4, 5),
(250, 2, 5),
(250, 3, 5),
(250, 4, 5),
(251, 2, 5),
(251, 3, 5),
(251, 4, 5),
(252, 2, 5),
(252, 3, 5),
(252, 4, 5),
(253, 2, 5),
(253, 3, 5),
(253, 4, 5),
(254, 2, 5),
(254, 3, 5),
(254, 4, 5),
(255, 2, 5),
(255, 4, 5),
(256, 2, 5),
(256, 3, 5),
(256, 4, 5),
(257, 2, 5),
(257, 3, 5),
(257, 4, 5),
(258, 2, 5),
(258, 3, 5),
(258, 4, 5),
(259, 2, 5),
(259, 3, 5),
(259, 4, 5),
(260, 2, 5),
(260, 4, 5),
(261, 2, 5),
(261, 3, 5),
(261, 4, 5),
(262, 2, 5),
(262, 4, 5),
(263, 2, 5),
(263, 3, 5),
(263, 4, 5),
(264, 2, 5),
(264, 3, 5),
(264, 4, 5),
(265, 2, 5),
(265, 4, 5),
(266, 2, 5),
(266, 3, 5),
(266, 4, 5),
(267, 2, 5),
(267, 3, 5),
(267, 4, 5),
(268, 2, 5),
(268, 3, 5),
(268, 4, 5),
(269, 2, 5),
(269, 3, 5),
(269, 4, 5),
(270, 2, 5),
(270, 3, 5),
(270, 4, 5),
(271, 2, 5),
(271, 3, 5),
(271, 4, 5),
(272, 2, 5),
(272, 3, 5),
(272, 4, 5),
(273, 2, 5),
(273, 3, 5),
(273, 4, 5),
(274, 2, 5),
(274, 3, 5),
(274, 4, 5),
(275, 2, 5),
(275, 3, 5),
(275, 4, 5),
(276, 2, 5),
(276, 3, 5),
(276, 4, 5),
(277, 2, 5),
(277, 3, 5),
(277, 4, 5),
(278, 2, 5),
(278, 3, 5),
(278, 4, 5),
(279, 2, 5),
(279, 3, 5),
(279, 4, 5),
(280, 2, 5),
(280, 3, 5),
(280, 4, 5),
(281, 2, 5),
(281, 3, 5),
(281, 4, 5),
(282, 2, 5),
(282, 3, 5),
(282, 4, 5),
(283, 2, 5),
(283, 3, 5),
(283, 4, 5),
(284, 2, 5),
(284, 3, 5),
(284, 4, 5),
(285, 2, 5),
(285, 3, 5),
(285, 4, 5),
(286, 2, 5),
(286, 3, 5),
(286, 4, 5),
(287, 2, 5),
(287, 3, 5),
(287, 4, 5),
(288, 2, 5),
(288, 3, 5),
(288, 4, 5),
(289, 2, 5),
(289, 3, 5),
(289, 4, 5),
(290, 2, 5),
(290, 3, 5),
(290, 4, 5),
(291, 2, 5),
(291, 3, 5),
(291, 4, 5),
(292, 2, 5),
(292, 3, 5),
(292, 4, 5),
(293, 2, 5),
(293, 3, 5),
(293, 4, 5),
(294, 2, 5),
(294, 3, 5),
(294, 4, 5),
(295, 2, 5),
(295, 3, 5),
(295, 4, 5),
(296, 2, 5),
(296, 3, 5),
(296, 4, 5),
(297, 2, 5),
(297, 3, 5),
(297, 4, 5),
(298, 2, 5),
(298, 3, 5),
(298, 4, 5),
(299, 2, 5),
(299, 3, 5),
(299, 4, 5),
(300, 2, 5),
(300, 3, 5),
(300, 4, 5),
(301, 2, 5),
(301, 3, 5),
(301, 4, 5),
(302, 2, 5),
(302, 3, 5),
(302, 4, 5),
(303, 2, 5),
(303, 3, 5),
(303, 4, 5),
(304, 2, 5),
(304, 3, 5),
(304, 4, 5),
(305, 2, 5),
(305, 3, 5),
(305, 4, 5),
(306, 2, 5),
(306, 3, 5),
(306, 4, 5),
(307, 2, 5),
(307, 3, 5),
(307, 4, 5),
(308, 2, 5),
(308, 3, 5),
(308, 4, 5),
(309, 2, 5),
(309, 4, 5),
(310, 2, 5),
(310, 4, 5),
(311, 2, 5),
(311, 3, 5),
(311, 4, 5),
(312, 2, 5),
(312, 3, 5),
(312, 4, 5),
(313, 2, 5),
(313, 3, 5),
(313, 4, 5),
(314, 2, 5),
(314, 3, 5),
(314, 4, 5),
(315, 2, 5),
(315, 3, 5),
(315, 4, 5),
(316, 2, 5),
(316, 3, 5),
(316, 4, 5),
(317, 2, 5),
(317, 3, 5),
(317, 4, 5),
(318, 2, 5),
(318, 3, 5),
(318, 4, 5),
(319, 2, 5),
(319, 3, 5),
(319, 4, 5),
(320, 2, 5),
(320, 3, 5),
(320, 4, 5),
(321, 2, 5),
(321, 3, 5),
(321, 4, 5),
(322, 2, 5),
(322, 3, 5),
(322, 4, 5),
(323, 2, 5),
(323, 3, 5),
(323, 4, 5),
(324, 2, 5),
(324, 3, 5),
(324, 4, 5),
(325, 2, 5),
(325, 3, 5),
(325, 4, 5),
(326, 2, 5),
(326, 3, 5),
(326, 4, 5),
(327, 4, 5),
(328, 4, 5),
(329, 2, 5),
(329, 3, 5),
(329, 4, 5),
(330, 2, 5),
(330, 3, 5),
(330, 4, 5),
(331, 2, 5),
(331, 3, 5),
(331, 4, 5),
(332, 2, 5),
(332, 3, 5),
(332, 4, 5),
(333, 2, 5),
(333, 3, 5),
(333, 4, 5),
(334, 2, 5),
(334, 3, 5),
(334, 4, 5),
(335, 2, 5),
(335, 3, 5),
(335, 4, 5),
(336, 2, 5),
(336, 3, 5),
(336, 4, 5),
(337, 2, 5),
(337, 3, 5),
(337, 4, 5),
(338, 2, 5),
(338, 3, 5),
(338, 4, 5),
(339, 2, 5),
(339, 3, 5),
(339, 4, 5),
(340, 2, 5),
(340, 3, 5),
(340, 4, 5),
(341, 2, 5),
(341, 3, 5),
(341, 4, 5),
(342, 2, 5),
(342, 3, 5),
(342, 4, 5),
(343, 2, 5),
(343, 3, 5),
(343, 4, 5),
(344, 2, 5),
(344, 4, 5),
(345, 2, 5),
(345, 3, 5),
(345, 4, 5),
(346, 2, 5),
(346, 3, 5),
(346, 4, 5),
(347, 2, 5),
(347, 3, 5),
(347, 4, 5),
(348, 2, 5),
(348, 3, 5),
(348, 4, 5),
(349, 2, 5),
(349, 3, 5),
(349, 4, 5),
(350, 2, 5),
(351, 2, 5),
(351, 3, 5),
(351, 4, 5),
(352, 2, 5),
(352, 3, 5),
(352, 4, 5),
(353, 2, 5),
(354, 2, 5),
(354, 3, 5),
(355, 2, 5),
(355, 3, 5),
(356, 2, 5),
(356, 3, 5),
(357, 2, 5),
(357, 3, 5),
(358, 2, 5),
(358, 3, 5),
(358, 4, 5),
(359, 2, 5),
(359, 3, 5),
(359, 4, 5),
(360, 2, 5),
(360, 3, 5),
(360, 4, 5),
(361, 2, 5),
(361, 3, 5),
(361, 4, 5),
(362, 2, 5),
(362, 3, 5),
(362, 4, 5),
(363, 2, 5),
(363, 3, 5),
(363, 4, 5),
(364, 2, 5),
(364, 3, 5),
(364, 4, 5),
(365, 2, 5),
(365, 3, 5),
(365, 4, 5),
(366, 2, 5),
(366, 3, 5),
(366, 4, 5),
(367, 2, 5),
(367, 3, 5),
(367, 4, 5),
(368, 2, 5),
(368, 3, 5),
(368, 4, 5),
(369, 2, 5),
(369, 3, 5),
(369, 4, 5),
(370, 2, 5),
(370, 3, 5),
(370, 4, 5),
(371, 2, 5),
(371, 3, 5),
(371, 4, 5),
(372, 2, 5),
(372, 3, 5),
(372, 4, 5),
(373, 2, 5),
(373, 3, 5),
(373, 4, 5),
(374, 2, 5),
(374, 3, 5),
(374, 4, 5),
(375, 2, 5),
(375, 3, 5),
(375, 4, 5),
(376, 2, 5),
(376, 4, 5),
(377, 2, 5),
(377, 3, 5),
(377, 4, 5),
(378, 2, 5),
(378, 3, 5),
(378, 4, 5),
(379, 2, 5),
(379, 3, 5),
(379, 4, 5),
(380, 2, 5),
(380, 3, 5),
(380, 4, 5),
(381, 2, 5),
(381, 3, 5),
(381, 4, 5),
(382, 2, 5),
(382, 3, 5),
(382, 4, 5),
(383, 2, 5),
(383, 3, 5),
(383, 4, 5),
(384, 2, 5),
(384, 3, 5),
(384, 4, 5),
(385, 2, 5),
(385, 3, 5),
(385, 4, 5),
(386, 2, 5),
(386, 3, 5),
(386, 4, 5),
(387, 4, 5),
(388, 4, 5),
(389, 4, 5),
(390, 4, 5),
(391, 4, 5),
(392, 4, 5),
(393, 4, 5),
(394, 4, 5),
(395, 4, 5),
(396, 4, 5),
(397, 4, 5),
(398, 4, 5),
(399, 4, 5),
(400, 4, 5),
(401, 4, 5),
(402, 4, 5),
(403, 4, 5),
(404, 4, 5),
(405, 4, 5),
(406, 4, 5),
(407, 4, 5),
(408, 4, 5),
(409, 4, 5),
(410, 4, 5),
(411, 4, 5),
(412, 4, 5),
(413, 4, 5),
(414, 4, 5),
(415, 4, 5),
(416, 4, 5),
(417, 4, 5),
(418, 4, 5),
(419, 4, 5),
(420, 4, 5),
(421, 2, 5),
(421, 3, 5),
(421, 4, 5),
(422, 2, 5),
(422, 3, 5),
(422, 4, 5),
(423, 2, 5),
(423, 3, 5),
(423, 4, 5),
(424, 2, 5),
(424, 3, 5),
(424, 4, 5),
(425, 2, 5),
(425, 3, 5),
(425, 4, 5),
(426, 2, 5),
(426, 3, 5),
(426, 4, 5),
(427, 2, 5),
(427, 3, 5),
(427, 4, 5),
(428, 2, 5),
(428, 3, 5),
(428, 4, 5),
(429, 2, 5),
(429, 3, 5),
(429, 4, 5),
(430, 2, 5),
(430, 3, 5),
(430, 4, 5),
(431, 2, 5),
(431, 3, 5),
(431, 4, 5),
(432, 2, 5),
(432, 3, 5),
(432, 4, 5),
(433, 2, 5),
(433, 3, 5),
(433, 4, 5),
(434, 2, 5),
(434, 3, 5),
(434, 4, 5),
(435, 2, 5),
(435, 3, 5),
(435, 4, 5),
(436, 2, 5),
(436, 3, 5),
(436, 4, 5),
(437, 2, 5),
(437, 3, 5),
(437, 4, 5),
(438, 2, 5),
(438, 3, 5),
(438, 4, 5),
(439, 2, 5),
(439, 3, 5),
(439, 4, 5),
(440, 2, 5),
(440, 3, 5),
(440, 4, 5),
(441, 2, 5),
(441, 3, 5),
(441, 4, 5),
(442, 2, 5),
(442, 3, 5),
(442, 4, 5),
(443, 2, 5),
(443, 3, 5),
(443, 4, 5),
(444, 2, 5),
(444, 3, 5),
(444, 4, 5);

-- --------------------------------------------------------

--
-- Table structure for table `permission_types`
--

DROP TABLE IF EXISTS `permission_types`;
CREATE TABLE IF NOT EXISTS `permission_types` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permission_types`
--

INSERT INTO `permission_types` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'added', NULL, NULL),
(2, 'owned', NULL, NULL),
(3, 'both', NULL, NULL),
(4, 'all', NULL, NULL),
(5, 'none', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `claims` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `claims`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'woliapitoken', '00835865ab460dd5f96d031c0d3d0407f2e5d08c957cf42dc11dce0c8c7a4cb5', '[\"*\"]', NULL, '2026-01-14 08:18:42', '2027-01-14 08:14:51', '2026-01-14 08:14:51', '2026-01-14 08:18:42'),
(2, 'App\\Models\\User', 1, 'woli', '03b5ea00d2fd13b60e42c789f893416fb75ae0e467903d4f3e82d29a235024d9', '[\"*\"]', NULL, NULL, '2026-07-13 08:15:22', '2026-01-14 08:15:22', '2026-01-14 08:15:22');

-- --------------------------------------------------------

--
-- Table structure for table `pinned`
--

DROP TABLE IF EXISTS `pinned`;
CREATE TABLE IF NOT EXISTS `pinned` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `project_id` int UNSIGNED DEFAULT NULL,
  `task_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pinned_company_id_foreign` (`company_id`),
  KEY `pinned_project_id_foreign` (`project_id`),
  KEY `pinned_task_id_foreign` (`task_id`),
  KEY `pinned_user_id_foreign` (`user_id`),
  KEY `pinned_added_by_foreign` (`added_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pipeline_stages`
--

DROP TABLE IF EXISTS `pipeline_stages`;
CREATE TABLE IF NOT EXISTS `pipeline_stages` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `lead_pipeline_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `priority` int NOT NULL DEFAULT '0',
  `default` tinyint(1) NOT NULL DEFAULT '0',
  `label_color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#ff0000',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pipeline_stages_company_id_foreign` (`company_id`),
  KEY `pipeline_stages_lead_pipeline_id_foreign` (`lead_pipeline_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pipeline_stages`
--

INSERT INTO `pipeline_stages` (`id`, `company_id`, `lead_pipeline_id`, `name`, `slug`, `priority`, `default`, `label_color`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Generated', 'generated', 1, 1, '#FFD700', NULL, NULL),
(2, 1, 1, 'Qualified', 'qualified', 2, 0, '#009EFF', NULL, NULL),
(3, 1, 1, 'Initial Contact', 'initial-contact', 3, 0, '#00CED1', NULL, NULL),
(4, 1, 1, 'Schedule Appointment', 'schedule-appointment', 4, 0, '#32CD32', NULL, NULL),
(5, 1, 1, 'Proposal Sent', 'proposal-sent', 5, 0, '#FFA07A', NULL, NULL),
(6, 1, 1, 'Win', 'win', 6, 0, '#1FAE07', NULL, NULL),
(7, 1, 1, 'Lost', 'lost', 7, 0, '#DB1313', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
CREATE TABLE IF NOT EXISTS `products` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `purchase_price` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purchase_information` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `track_inventory` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `sales_description` longtext COLLATE utf8mb4_unicode_ci,
  `purchase_description` longtext COLLATE utf8mb4_unicode_ci,
  `opening_stock` int DEFAULT NULL,
  `rate_per_unit` double DEFAULT NULL,
  `taxes` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `allow_purchase` tinyint(1) NOT NULL DEFAULT '0',
  `downloadable` tinyint(1) NOT NULL DEFAULT '0',
  `downloadable_file` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `category_id` bigint UNSIGNED DEFAULT NULL,
  `sub_category_id` bigint UNSIGNED DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `hsn_sac_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `default_image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` enum('goods','service') COLLATE utf8mb4_unicode_ci DEFAULT 'goods',
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `unit_id` bigint UNSIGNED DEFAULT NULL,
  `sku` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `products_company_id_foreign` (`company_id`),
  KEY `products_category_id_foreign` (`category_id`),
  KEY `products_sub_category_id_foreign` (`sub_category_id`),
  KEY `products_added_by_foreign` (`added_by`),
  KEY `products_last_updated_by_foreign` (`last_updated_by`),
  KEY `products_unit_id_foreign` (`unit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `company_id`, `name`, `price`, `purchase_price`, `purchase_information`, `track_inventory`, `sales_description`, `purchase_description`, `opening_stock`, `rate_per_unit`, `taxes`, `allow_purchase`, `downloadable`, `downloadable_file`, `description`, `category_id`, `sub_category_id`, `added_by`, `last_updated_by`, `hsn_sac_code`, `default_image`, `type`, `status`, `created_at`, `updated_at`, `unit_id`, `sku`) VALUES
(1, 1, 'Research Title', '10000', NULL, '0', '0', NULL, NULL, NULL, NULL, NULL, 1, 0, NULL, 'Perfect for getting started with your research project.', 1, NULL, NULL, NULL, NULL, NULL, 'goods', 'active', '2026-01-14 18:54:21', '2026-01-14 18:54:21', 2, NULL),
(2, 1, 'Objectives', '30000', NULL, '0', '0', NULL, NULL, NULL, NULL, NULL, 1, 0, NULL, 'Comprehensive consultation for research objectives.', 1, NULL, NULL, NULL, NULL, NULL, 'goods', 'active', '2026-01-14 18:54:21', '2026-01-14 18:54:21', 2, NULL),
(3, 1, 'Full Package', '55000', NULL, '0', '0', NULL, NULL, NULL, NULL, NULL, 1, 0, NULL, 'Complete research consultation package.', 1, NULL, NULL, NULL, NULL, NULL, 'goods', 'active', '2026-01-14 18:54:21', '2026-01-14 18:54:21', 2, NULL),
(4, 1, 'Research Title Development', '150000', NULL, '0', '0', NULL, NULL, NULL, NULL, NULL, 1, 0, NULL, 'A compelling research title is the foundation of any successful academic project. Our expert team crafts titles that are Clear and concise.', 2, NULL, NULL, NULL, NULL, NULL, 'goods', 'active', '2026-01-14 18:54:21', '2026-01-14 18:54:21', 2, NULL),
(5, 1, 'Research Objectives Formulation', '250000', NULL, '0', '0', NULL, NULL, NULL, NULL, NULL, 1, 0, NULL, 'Well-defined research objectives provide clear direction for your study. Our experts create objectives that are Specific and measurable.', 2, NULL, NULL, NULL, NULL, NULL, 'goods', 'active', '2026-01-14 18:54:21', '2026-01-14 18:54:21', 2, NULL),
(6, 1, 'Problem Statement Development', '120000', NULL, '0', '0', NULL, NULL, NULL, NULL, NULL, 1, 0, NULL, 'A strong problem statement establishes the significance of your research. We develop statements that clearly define the research problem.', 2, NULL, NULL, NULL, NULL, NULL, 'goods', 'active', '2026-01-14 18:54:21', '2026-01-14 18:54:21', 2, NULL),
(7, 1, 'Researchs', '5900', '5000', '1', '', NULL, NULL, NULL, NULL, NULL, 1, 1, 'b9ddaa3f3375e581fbeb45ffc4bd568e.png', '', 2, NULL, 1, 1, NULL, NULL, 'service', 'active', '2026-01-14 20:14:54', '2026-01-14 20:16:02', 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_category`
--

DROP TABLE IF EXISTS `product_category`;
CREATE TABLE IF NOT EXISTS `product_category` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `category_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_category_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_category`
--

INSERT INTO `product_category` (`id`, `company_id`, `category_name`, `created_at`, `updated_at`) VALUES
(1, 1, 'Consultation', '2026-01-14 18:54:21', '2026-01-14 18:54:21'),
(2, 1, 'Services', '2026-01-14 18:54:21', '2026-01-14 18:54:21');

-- --------------------------------------------------------

--
-- Table structure for table `product_files`
--

DROP TABLE IF EXISTS `product_files`;
CREATE TABLE IF NOT EXISTS `product_files` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `product_id` int UNSIGNED NOT NULL,
  `filename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hashname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `default_status` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `product_files_product_id_foreign` (`product_id`),
  KEY `product_files_added_by_foreign` (`added_by`),
  KEY `product_files_last_updated_by_foreign` (`last_updated_by`),
  KEY `product_files_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_sub_category`
--

DROP TABLE IF EXISTS `product_sub_category`;
CREATE TABLE IF NOT EXISTS `product_sub_category` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `category_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_sub_category_company_id_foreign` (`company_id`),
  KEY `product_sub_category_category_id_foreign` (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

DROP TABLE IF EXISTS `projects`;
CREATE TABLE IF NOT EXISTS `projects` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `project_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `project_short_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `project_summary` longtext COLLATE utf8mb4_unicode_ci,
  `project_admin` int UNSIGNED DEFAULT NULL,
  `start_date` date NOT NULL,
  `deadline` date DEFAULT NULL,
  `notes` longtext COLLATE utf8mb4_unicode_ci,
  `category_id` int UNSIGNED DEFAULT NULL,
  `client_id` int UNSIGNED DEFAULT NULL,
  `team_id` int UNSIGNED DEFAULT NULL,
  `feedback` mediumtext COLLATE utf8mb4_unicode_ci,
  `manual_timelog` enum('enable','disable') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'disable',
  `client_view_task` enum('enable','disable') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'disable',
  `allow_client_notification` enum('enable','disable') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'disable',
  `completion_percent` tinyint NOT NULL,
  `calculate_task_progress` enum('manual','task_completion','project_total_time','project_deadline') COLLATE utf8mb4_unicode_ci DEFAULT 'manual',
  `project_budget` double(20,2) DEFAULT NULL,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `hours_allocated` double(8,2) DEFAULT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'in progress',
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `hash` text COLLATE utf8mb4_unicode_ci,
  `public` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `enable_miroboard` tinyint(1) NOT NULL DEFAULT '0',
  `miro_board_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `client_access` tinyint(1) NOT NULL DEFAULT '0',
  `public_taskboard` enum('enable','disable') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'enable',
  `public_gantt_chart` enum('enable','disable') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'enable',
  `need_approval_by_admin` enum('0','1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `projects_company_id_foreign` (`company_id`),
  KEY `projects_project_admin_foreign` (`project_admin`),
  KEY `projects_category_id_foreign` (`category_id`),
  KEY `projects_client_id_foreign` (`client_id`),
  KEY `projects_team_id_foreign` (`team_id`),
  KEY `projects_currency_id_foreign` (`currency_id`),
  KEY `projects_added_by_foreign` (`added_by`),
  KEY `projects_last_updated_by_foreign` (`last_updated_by`),
  KEY `projects_deleted_at_index` (`deleted_at`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`id`, `company_id`, `project_name`, `project_short_code`, `project_summary`, `project_admin`, `start_date`, `deadline`, `notes`, `category_id`, `client_id`, `team_id`, `feedback`, `manual_timelog`, `client_view_task`, `allow_client_notification`, `completion_percent`, `calculate_task_progress`, `project_budget`, `currency_id`, `hours_allocated`, `status`, `added_by`, `last_updated_by`, `hash`, `public`, `created_at`, `updated_at`, `deleted_at`, `enable_miroboard`, `miro_board_id`, `client_access`, `public_taskboard`, `public_gantt_chart`, `need_approval_by_admin`) VALUES
(1, 1, 'dghgdhgd', 'ytetytr', '<p>SDHGHDSYJS</p>', NULL, '2026-01-17', '2026-01-30', '<p>CBNNNBCBN</p>', 2, 2, NULL, NULL, 'disable', 'disable', 'disable', 0, '', NULL, 1, NULL, 'in progress', 1, 1, 'd727cd39f85600b8817f3fdf344c0052', 1, '2026-01-17 09:41:37', '2026-01-17 09:41:37', NULL, 0, NULL, 0, 'enable', 'enable', '0');

-- --------------------------------------------------------

--
-- Table structure for table `project_activity`
--

DROP TABLE IF EXISTS `project_activity`;
CREATE TABLE IF NOT EXISTS `project_activity` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `project_id` int UNSIGNED NOT NULL,
  `activity` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_activity_project_id_foreign` (`project_id`),
  KEY `project_activity_created_at_index` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `project_activity`
--

INSERT INTO `project_activity` (`id`, `project_id`, `activity`, `created_at`, `updated_at`) VALUES
(1, 1, 'messages.addedAsNewProject', '2026-01-17 09:41:41', '2026-01-17 09:41:41');

-- --------------------------------------------------------

--
-- Table structure for table `project_category`
--

DROP TABLE IF EXISTS `project_category`;
CREATE TABLE IF NOT EXISTS `project_category` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `category_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_category_company_id_foreign` (`company_id`),
  KEY `project_category_added_by_foreign` (`added_by`),
  KEY `project_category_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `project_category`
--

INSERT INTO `project_category` (`id`, `company_id`, `category_name`, `added_by`, `last_updated_by`, `created_at`, `updated_at`) VALUES
(1, 1, 'BRT', 1, 1, '2026-01-17 09:41:09', '2026-01-17 09:41:09'),
(2, 1, 'BRT', 1, 1, '2026-01-17 09:41:12', '2026-01-17 09:41:12');

-- --------------------------------------------------------

--
-- Table structure for table `project_departments`
--

DROP TABLE IF EXISTS `project_departments`;
CREATE TABLE IF NOT EXISTS `project_departments` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `project_id` int UNSIGNED NOT NULL,
  `team_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_departments_project_id_foreign` (`project_id`),
  KEY `project_departments_team_id_foreign` (`team_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `project_departments`
--

INSERT INTO `project_departments` (`id`, `project_id`, `team_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '2026-01-17 09:41:41', '2026-01-17 09:41:41');

-- --------------------------------------------------------

--
-- Table structure for table `project_files`
--

DROP TABLE IF EXISTS `project_files`;
CREATE TABLE IF NOT EXISTS `project_files` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `project_id` int UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `google_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dropbox_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` text COLLATE utf8mb4_unicode_ci,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_files_company_id_foreign` (`company_id`),
  KEY `project_files_user_id_foreign` (`user_id`),
  KEY `project_files_project_id_foreign` (`project_id`),
  KEY `project_files_added_by_foreign` (`added_by`),
  KEY `project_files_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_labels`
--

DROP TABLE IF EXISTS `project_labels`;
CREATE TABLE IF NOT EXISTS `project_labels` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `label_id` int UNSIGNED NOT NULL,
  `project_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_labels_label_id_foreign` (`label_id`),
  KEY `project_tags_project_id_foreign` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_label_list`
--

DROP TABLE IF EXISTS `project_label_list`;
CREATE TABLE IF NOT EXISTS `project_label_list` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `label_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `color` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_label_list_company_id_foreign` (`company_id`),
  KEY `project_labels_added_by_foreign` (`added_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_members`
--

DROP TABLE IF EXISTS `project_members`;
CREATE TABLE IF NOT EXISTS `project_members` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `project_id` int UNSIGNED NOT NULL,
  `hourly_rate` double NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_members_user_id_foreign` (`user_id`),
  KEY `project_members_project_id_foreign` (`project_id`),
  KEY `project_members_added_by_foreign` (`added_by`),
  KEY `project_members_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_milestones`
--

DROP TABLE IF EXISTS `project_milestones`;
CREATE TABLE IF NOT EXISTS `project_milestones` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `project_id` int UNSIGNED DEFAULT NULL,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `milestone_title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `summary` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `cost` double(16,2) NOT NULL,
  `status` enum('complete','incomplete') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'incomplete',
  `add_to_budget` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `invoice_created` tinyint(1) NOT NULL,
  `invoice_id` int DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_milestones_project_id_foreign` (`project_id`),
  KEY `project_milestones_currency_id_foreign` (`currency_id`),
  KEY `project_milestones_added_by_foreign` (`added_by`),
  KEY `project_milestones_last_updated_by_foreign` (`last_updated_by`),
  KEY `project_milestones_company_id_index` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_notes`
--

DROP TABLE IF EXISTS `project_notes`;
CREATE TABLE IF NOT EXISTS `project_notes` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `project_id` int UNSIGNED DEFAULT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` tinyint(1) NOT NULL DEFAULT '0',
  `client_id` int UNSIGNED DEFAULT NULL,
  `is_client_show` tinyint(1) NOT NULL DEFAULT '0',
  `ask_password` tinyint(1) NOT NULL DEFAULT '0',
  `details` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_notes_project_id_foreign` (`project_id`),
  KEY `project_notes_client_id_foreign` (`client_id`),
  KEY `project_notes_added_by_foreign` (`added_by`),
  KEY `project_notes_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `project_notes`
--

INSERT INTO `project_notes` (`id`, `project_id`, `title`, `type`, `client_id`, `is_client_show`, `ask_password`, `details`, `added_by`, `last_updated_by`, `created_at`, `updated_at`) VALUES
(1, 1, 'Note', 0, 2, 0, 0, '<p>CBNNNBCBN</p>', 1, 1, '2026-01-17 09:41:41', '2026-01-17 09:41:41');

-- --------------------------------------------------------

--
-- Table structure for table `project_ratings`
--

DROP TABLE IF EXISTS `project_ratings`;
CREATE TABLE IF NOT EXISTS `project_ratings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `project_id` int UNSIGNED NOT NULL,
  `rating` double NOT NULL DEFAULT '0',
  `comment` text COLLATE utf8mb4_unicode_ci,
  `user_id` int UNSIGNED NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_ratings_project_id_foreign` (`project_id`),
  KEY `project_ratings_user_id_foreign` (`user_id`),
  KEY `project_ratings_added_by_foreign` (`added_by`),
  KEY `project_ratings_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_roadmap_settings`
--

DROP TABLE IF EXISTS `project_roadmap_settings`;
CREATE TABLE IF NOT EXISTS `project_roadmap_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `purchase_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supported_until` timestamp NULL DEFAULT NULL,
  `purchased_on` timestamp NULL DEFAULT NULL,
  `license_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notify_update` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `project_roadmap_settings`
--

INSERT INTO `project_roadmap_settings` (`id`, `purchase_code`, `supported_until`, `purchased_on`, `license_type`, `notify_update`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, NULL, NULL, 1, '2026-01-13 22:06:44', '2026-01-13 22:06:44');

-- --------------------------------------------------------

--
-- Table structure for table `project_settings`
--

DROP TABLE IF EXISTS `project_settings`;
CREATE TABLE IF NOT EXISTS `project_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `send_reminder` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL,
  `remind_time` int NOT NULL,
  `remind_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remind_to` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '["admins","members"]',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `project_settings`
--

INSERT INTO `project_settings` (`id`, `company_id`, `send_reminder`, `remind_time`, `remind_type`, `remind_to`, `created_at`, `updated_at`) VALUES
(1, 1, 'no', 5, 'days', '[\"admins\",\"members\"]', '2026-01-13 19:47:02', '2026-01-13 19:47:02');

-- --------------------------------------------------------

--
-- Table structure for table `project_status_settings`
--

DROP TABLE IF EXISTS `project_status_settings`;
CREATE TABLE IF NOT EXISTS `project_status_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `status_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alias` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL,
  `default_status` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_status_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `project_status_settings`
--

INSERT INTO `project_status_settings` (`id`, `company_id`, `status_name`, `alias`, `color`, `status`, `default_status`, `created_at`, `updated_at`) VALUES
(1, 1, 'in progress', 'in progress', '#00b5ff', 'active', '1', NULL, NULL),
(2, 1, 'not started', 'not started', '#616e80', 'active', '0', NULL, NULL),
(3, 1, 'on hold', 'on hold', '#f5c308', 'active', '0', NULL, NULL),
(4, 1, 'canceled', 'canceled', '#d21010', 'active', '0', NULL, NULL),
(5, 1, 'finished', 'finished', '#679c0d', 'active', '0', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `project_sub_categories`
--

DROP TABLE IF EXISTS `project_sub_categories`;
CREATE TABLE IF NOT EXISTS `project_sub_categories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `category_id` int UNSIGNED NOT NULL,
  `category_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `client_sub_categories_category_id_foreign` (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_templates`
--

DROP TABLE IF EXISTS `project_templates`;
CREATE TABLE IF NOT EXISTS `project_templates` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `project_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` int UNSIGNED DEFAULT NULL,
  `sub_category_id` bigint UNSIGNED DEFAULT NULL,
  `client_id` int UNSIGNED DEFAULT NULL,
  `project_summary` mediumtext COLLATE utf8mb4_unicode_ci,
  `notes` longtext COLLATE utf8mb4_unicode_ci,
  `feedback` mediumtext COLLATE utf8mb4_unicode_ci,
  `client_view_task` enum('enable','disable') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'disable',
  `allow_client_notification` enum('enable','disable') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'disable',
  `manual_timelog` enum('enable','disable') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'disable',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `added_by` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `project_templates_company_id_foreign` (`company_id`),
  KEY `project_templates_category_id_foreign` (`category_id`),
  KEY `project_templates_client_id_foreign` (`client_id`),
  KEY `project_templates_sub_category_id_foreign` (`sub_category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_template_members`
--

DROP TABLE IF EXISTS `project_template_members`;
CREATE TABLE IF NOT EXISTS `project_template_members` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `project_template_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_template_members_user_id_foreign` (`user_id`),
  KEY `project_template_members_project_template_id_foreign` (`project_template_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_template_milestone`
--

DROP TABLE IF EXISTS `project_template_milestone`;
CREATE TABLE IF NOT EXISTS `project_template_milestone` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `project_template_id` int UNSIGNED DEFAULT NULL,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `milestone_title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `summary` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `cost` double(30,2) NOT NULL,
  `status` enum('complete','incomplete') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'incomplete',
  `add_to_budget` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `invoice_created` tinyint(1) NOT NULL,
  `invoice_id` int DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_milestones_company_id_index` (`company_id`),
  KEY `project_milestones_project_id_foreign` (`project_template_id`),
  KEY `project_milestones_currency_id_foreign` (`currency_id`),
  KEY `project_milestones_added_by_foreign` (`added_by`),
  KEY `project_milestones_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_template_sub_tasks`
--

DROP TABLE IF EXISTS `project_template_sub_tasks`;
CREATE TABLE IF NOT EXISTS `project_template_sub_tasks` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `project_template_task_id` int UNSIGNED NOT NULL,
  `title` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` datetime DEFAULT NULL,
  `due_date` datetime DEFAULT NULL,
  `status` enum('incomplete','complete') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'incomplete',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_template_sub_tasks_project_template_task_id_foreign` (`project_template_task_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_template_tasks`
--

DROP TABLE IF EXISTS `project_template_tasks`;
CREATE TABLE IF NOT EXISTS `project_template_tasks` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `heading` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` mediumtext COLLATE utf8mb4_unicode_ci,
  `project_template_id` int UNSIGNED NOT NULL,
  `milestone_id` int UNSIGNED DEFAULT NULL,
  `priority` enum('low','medium','high') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'medium',
  `task_labels` text COLLATE utf8mb4_unicode_ci,
  `project_template_task_category_id` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_template_tasks_project_template_id_foreign` (`project_template_id`),
  KEY `project_template_tasks_project_template_task_category_id_foreign` (`project_template_task_category_id`),
  KEY `tasks_milestone_id_foreign` (`milestone_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_template_task_users`
--

DROP TABLE IF EXISTS `project_template_task_users`;
CREATE TABLE IF NOT EXISTS `project_template_task_users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `project_template_task_id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_template_task_users_project_template_task_id_foreign` (`project_template_task_id`),
  KEY `project_template_task_users_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_time_logs`
--

DROP TABLE IF EXISTS `project_time_logs`;
CREATE TABLE IF NOT EXISTS `project_time_logs` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `project_id` int UNSIGNED DEFAULT NULL,
  `task_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `start_time` datetime NOT NULL,
  `end_time` datetime DEFAULT NULL,
  `memo` text COLLATE utf8mb4_unicode_ci,
  `total_hours` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_minutes` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `edited_by_user` int UNSIGNED DEFAULT NULL,
  `hourly_rate` int NOT NULL,
  `earnings` double NOT NULL,
  `approved` tinyint(1) NOT NULL DEFAULT '1',
  `approved_by` int UNSIGNED DEFAULT NULL,
  `invoice_id` int UNSIGNED DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `total_break_minutes` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `weekly_timesheet_id` bigint UNSIGNED DEFAULT NULL,
  `rejected` tinyint(1) NOT NULL DEFAULT '0',
  `rejected_by` int UNSIGNED DEFAULT NULL,
  `rejected_at` datetime DEFAULT NULL,
  `reject_reason` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `project_time_logs_company_id_foreign` (`company_id`),
  KEY `project_time_logs_project_id_foreign` (`project_id`),
  KEY `project_time_logs_task_id_foreign` (`task_id`),
  KEY `project_time_logs_user_id_foreign` (`user_id`),
  KEY `project_time_logs_start_time_index` (`start_time`),
  KEY `project_time_logs_end_time_index` (`end_time`),
  KEY `project_time_logs_edited_by_user_foreign` (`edited_by_user`),
  KEY `project_time_logs_approved_by_foreign` (`approved_by`),
  KEY `project_time_logs_invoice_id_foreign` (`invoice_id`),
  KEY `project_time_logs_added_by_foreign` (`added_by`),
  KEY `project_time_logs_last_updated_by_foreign` (`last_updated_by`),
  KEY `project_time_logs_weekly_timesheet_id_foreign` (`weekly_timesheet_id`),
  KEY `project_time_logs_rejected_by_foreign` (`rejected_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_time_log_breaks`
--

DROP TABLE IF EXISTS `project_time_log_breaks`;
CREATE TABLE IF NOT EXISTS `project_time_log_breaks` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `project_time_log_id` int UNSIGNED DEFAULT NULL,
  `start_time` datetime NOT NULL,
  `end_time` datetime DEFAULT NULL,
  `reason` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_hours` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_minutes` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_time_log_breaks_company_id_foreign` (`company_id`),
  KEY `project_time_log_breaks_project_time_log_id_foreign` (`project_time_log_id`),
  KEY `project_time_log_breaks_start_time_index` (`start_time`),
  KEY `project_time_log_breaks_end_time_index` (`end_time`),
  KEY `project_time_log_breaks_added_by_foreign` (`added_by`),
  KEY `project_time_log_breaks_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_user_notes`
--

DROP TABLE IF EXISTS `project_user_notes`;
CREATE TABLE IF NOT EXISTS `project_user_notes` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `project_note_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_user_notes_user_id_foreign` (`user_id`),
  KEY `project_user_notes_project_note_id_foreign` (`project_note_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `promotions`
--

DROP TABLE IF EXISTS `promotions`;
CREATE TABLE IF NOT EXISTS `promotions` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `employee_id` int UNSIGNED DEFAULT NULL,
  `date` date DEFAULT NULL,
  `previous_designation_id` bigint UNSIGNED DEFAULT NULL,
  `current_designation_id` bigint UNSIGNED DEFAULT NULL,
  `send_notification` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `previous_department_id` int UNSIGNED DEFAULT NULL,
  `current_department_id` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_send` tinyint NOT NULL DEFAULT '1',
  `promotion` tinyint NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `promotions_company_id_foreign` (`company_id`),
  KEY `promotions_employee_id_foreign` (`employee_id`),
  KEY `promotions_previous_designation_id_foreign` (`previous_designation_id`),
  KEY `promotions_current_designation_id_foreign` (`current_designation_id`),
  KEY `promotions_previous_department_id_foreign` (`previous_department_id`),
  KEY `promotions_current_department_id_foreign` (`current_department_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `proposals`
--

DROP TABLE IF EXISTS `proposals`;
CREATE TABLE IF NOT EXISTS `proposals` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `proposal_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `original_proposal_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_id` int UNSIGNED DEFAULT NULL,
  `deal_id` bigint UNSIGNED DEFAULT NULL,
  `valid_till` date NOT NULL,
  `sub_total` double(16,2) NOT NULL,
  `total` double(16,2) NOT NULL,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `discount_type` enum('percent','fixed') COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount` double NOT NULL,
  `invoice_convert` tinyint(1) NOT NULL DEFAULT '0',
  `status` enum('declined','accepted','waiting') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'waiting',
  `note` mediumtext COLLATE utf8mb4_unicode_ci,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `client_comment` text COLLATE utf8mb4_unicode_ci,
  `signature_approval` tinyint(1) NOT NULL DEFAULT '1',
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `hash` text COLLATE utf8mb4_unicode_ci,
  `calculate_tax` enum('after_discount','before_discount') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'after_discount',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `last_viewed` timestamp NULL DEFAULT NULL,
  `ip_address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `send_status` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `proposals_company_id_foreign` (`company_id`),
  KEY `proposals_currency_id_foreign` (`currency_id`),
  KEY `proposals_added_by_foreign` (`added_by`),
  KEY `proposals_last_updated_by_foreign` (`last_updated_by`),
  KEY `proposals_deal_id_foreign` (`deal_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `proposal_items`
--

DROP TABLE IF EXISTS `proposal_items`;
CREATE TABLE IF NOT EXISTS `proposal_items` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `proposal_id` int UNSIGNED NOT NULL,
  `item_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('item','discount','tax') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'item',
  `quantity` double(16,2) NOT NULL,
  `unit_price` double(16,2) NOT NULL,
  `amount` double(16,2) NOT NULL,
  `item_summary` text COLLATE utf8mb4_unicode_ci,
  `taxes` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hsn_sac_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `unit_id` bigint UNSIGNED DEFAULT NULL,
  `product_id` int UNSIGNED DEFAULT NULL,
  `field_order` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `proposal_items_proposal_id_foreign` (`proposal_id`),
  KEY `proposal_items_unit_id_foreign` (`unit_id`),
  KEY `proposal_items_product_id_foreign` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `proposal_item_images`
--

DROP TABLE IF EXISTS `proposal_item_images`;
CREATE TABLE IF NOT EXISTS `proposal_item_images` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `proposal_item_id` int UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `proposal_item_images_proposal_item_id_foreign` (`proposal_item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `proposal_signs`
--

DROP TABLE IF EXISTS `proposal_signs`;
CREATE TABLE IF NOT EXISTS `proposal_signs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `proposal_id` int UNSIGNED NOT NULL,
  `full_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `signature` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `proposal_signs_proposal_id_foreign` (`proposal_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `proposal_templates`
--

DROP TABLE IF EXISTS `proposal_templates`;
CREATE TABLE IF NOT EXISTS `proposal_templates` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sub_total` double NOT NULL,
  `total` double NOT NULL,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `discount_type` enum('percent','fixed') COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount` double NOT NULL,
  `invoice_convert` tinyint(1) NOT NULL DEFAULT '0',
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `client_comment` text COLLATE utf8mb4_unicode_ci,
  `signature_approval` tinyint(1) NOT NULL DEFAULT '1',
  `hash` text COLLATE utf8mb4_unicode_ci,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `proposal_templates_company_id_foreign` (`company_id`),
  KEY `proposal_templates_added_by_foreign` (`added_by`),
  KEY `proposal_templates_last_updated_by_foreign` (`last_updated_by`),
  KEY `proposal_templates_currency_id_foreign` (`currency_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `proposal_template_items`
--

DROP TABLE IF EXISTS `proposal_template_items`;
CREATE TABLE IF NOT EXISTS `proposal_template_items` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `proposal_template_id` bigint UNSIGNED NOT NULL,
  `hsn_sac_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('item','discount','tax') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'item',
  `quantity` double NOT NULL,
  `unit_price` double NOT NULL,
  `amount` double NOT NULL,
  `item_summary` text COLLATE utf8mb4_unicode_ci,
  `taxes` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `unit_id` bigint UNSIGNED DEFAULT NULL,
  `product_id` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `proposal_template_items_company_id_foreign` (`company_id`),
  KEY `proposal_template_items_proposal_template_id_foreign` (`proposal_template_id`),
  KEY `proposal_template_items_unit_id_foreign` (`unit_id`),
  KEY `proposal_template_items_product_id_foreign` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `proposal_template_item_images`
--

DROP TABLE IF EXISTS `proposal_template_item_images`;
CREATE TABLE IF NOT EXISTS `proposal_template_item_images` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `proposal_template_item_id` int UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `proposal_template_item_images_company_id_foreign` (`company_id`),
  KEY `proposal_template_item_images_proposal_template_item_id_foreign` (`proposal_template_item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_bills`
--

DROP TABLE IF EXISTS `purchase_bills`;
CREATE TABLE IF NOT EXISTS `purchase_bills` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `purchase_bill_number` int NOT NULL,
  `purchase_vendor_id` int UNSIGNED NOT NULL,
  `bill_date` date DEFAULT NULL,
  `purchase_order_id` int UNSIGNED DEFAULT NULL,
  `discount` double(16,2) NOT NULL DEFAULT '0.00',
  `sub_total` double(16,2) NOT NULL DEFAULT '0.00',
  `total` double(16,2) NOT NULL DEFAULT '0.00',
  `discount_type` enum('percent','fixed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'percent',
  `status` enum('draft','open','paid','partially_paid') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `note` text COLLATE utf8mb4_unicode_ci,
  `credit_note` tinyint(1) NOT NULL DEFAULT '0',
  `due_amount` double(8,2) NOT NULL DEFAULT '0.00',
  `added_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_bills_company_id_foreign` (`company_id`),
  KEY `purchase_bills_purchase_vendor_id_foreign` (`purchase_vendor_id`),
  KEY `purchase_bills_purchase_order_id_foreign` (`purchase_order_id`),
  KEY `purchase_bills_added_by_foreign` (`added_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_bill_histories`
--

DROP TABLE IF EXISTS `purchase_bill_histories`;
CREATE TABLE IF NOT EXISTS `purchase_bill_histories` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `purchase_vendor_id` int UNSIGNED DEFAULT NULL,
  `purchase_bill_id` int UNSIGNED DEFAULT NULL,
  `purchase_order_id` int UNSIGNED DEFAULT NULL,
  `purchase_order` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` int DEFAULT NULL,
  `bill_date` date DEFAULT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `label` text COLLATE utf8mb4_unicode_ci,
  `details` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_bill_histories_company_id_foreign` (`company_id`),
  KEY `purchase_bill_histories_purchase_vendor_id_foreign` (`purchase_vendor_id`),
  KEY `purchase_bill_histories_purchase_bill_id_foreign` (`purchase_bill_id`),
  KEY `purchase_bill_histories_purchase_order_id_foreign` (`purchase_order_id`),
  KEY `purchase_bill_histories_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_inventory_adjustment`
--

DROP TABLE IF EXISTS `purchase_inventory_adjustment`;
CREATE TABLE IF NOT EXISTS `purchase_inventory_adjustment` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `reason_id` int UNSIGNED DEFAULT NULL,
  `type` enum('quantity','value') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'quantity',
  `date` date DEFAULT NULL,
  `default_image` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_inventory_adjustment_company_id_foreign` (`company_id`),
  KEY `purchase_inventory_adjustment_reason_id_foreign` (`reason_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_inventory_files`
--

DROP TABLE IF EXISTS `purchase_inventory_files`;
CREATE TABLE IF NOT EXISTS `purchase_inventory_files` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `inventory_id` int UNSIGNED DEFAULT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `google_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dropbox_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` text COLLATE utf8mb4_unicode_ci,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_inventory_files_company_id_foreign` (`company_id`),
  KEY `purchase_inventory_files_inventory_id_foreign` (`inventory_id`),
  KEY `project_files_added_by_foreign` (`added_by`),
  KEY `project_files_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_inventory_histories`
--

DROP TABLE IF EXISTS `purchase_inventory_histories`;
CREATE TABLE IF NOT EXISTS `purchase_inventory_histories` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `inventory_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `product_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `net_quantity` double(16,2) DEFAULT NULL,
  `quantity_adjustment` int DEFAULT '0',
  `changed_value` double(16,2) DEFAULT '0.00',
  `adjusted_value` double(16,2) DEFAULT '0.00',
  `purchase_inventory_files_id` int UNSIGNED DEFAULT NULL,
  `label` text COLLATE utf8mb4_unicode_ci,
  `details` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_inventory_histories_company_id_foreign` (`company_id`),
  KEY `purchase_inventory_histories_inventory_id_foreign` (`inventory_id`),
  KEY `purchase_inventory_histories_user_id_foreign` (`user_id`),
  KEY `purchase_inventory_histories_purchase_inventory_files_id_foreign` (`purchase_inventory_files_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_items`
--

DROP TABLE IF EXISTS `purchase_items`;
CREATE TABLE IF NOT EXISTS `purchase_items` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `purchase_order_id` int UNSIGNED DEFAULT NULL,
  `unit_id` bigint UNSIGNED DEFAULT NULL,
  `product_id` int UNSIGNED DEFAULT NULL,
  `item_name` varchar(256) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item_summary` text COLLATE utf8mb4_unicode_ci,
  `type` enum('item','discount','tax') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'item',
  `quantity` double(16,2) NOT NULL DEFAULT '0.00',
  `unit_price` double(16,2) NOT NULL DEFAULT '0.00',
  `amount` double(16,2) NOT NULL DEFAULT '0.00',
  `hsn_sac_code` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_items_company_id_foreign` (`company_id`),
  KEY `purchase_items_purchase_order_id_foreign` (`purchase_order_id`),
  KEY `purchase_items_unit_id_foreign` (`unit_id`),
  KEY `purchase_items_product_id_foreign` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_item_images`
--

DROP TABLE IF EXISTS `purchase_item_images`;
CREATE TABLE IF NOT EXISTS `purchase_item_images` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `purchase_item_id` int UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_item_images_purchase_item_id_foreign` (`purchase_item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_item_taxes`
--

DROP TABLE IF EXISTS `purchase_item_taxes`;
CREATE TABLE IF NOT EXISTS `purchase_item_taxes` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `purchase_order_id` int UNSIGNED DEFAULT NULL,
  `purchase_item_id` int UNSIGNED DEFAULT NULL,
  `tax_id` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_item_taxes_purchase_order_id_foreign` (`purchase_order_id`),
  KEY `purchase_item_taxes_purchase_item_id_foreign` (`purchase_item_id`),
  KEY `purchase_item_taxes_tax_id_foreign` (`tax_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_management_settings`
--

DROP TABLE IF EXISTS `purchase_management_settings`;
CREATE TABLE IF NOT EXISTS `purchase_management_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `purchase_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supported_until` timestamp NULL DEFAULT NULL,
  `purchased_on` timestamp NULL DEFAULT NULL,
  `license_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notify_update` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_management_settings`
--

INSERT INTO `purchase_management_settings` (`id`, `purchase_code`, `supported_until`, `purchased_on`, `license_type`, `notify_update`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, NULL, NULL, 1, '2026-01-14 05:59:17', '2026-01-14 05:59:17');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_notification_settings`
--

DROP TABLE IF EXISTS `purchase_notification_settings`;
CREATE TABLE IF NOT EXISTS `purchase_notification_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `setting_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `send_email` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_notification_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_notification_settings`
--

INSERT INTO `purchase_notification_settings` (`id`, `company_id`, `slug`, `setting_name`, `send_email`, `created_at`, `updated_at`) VALUES
(1, 1, 'new-purchase-order', 'New Purchase Order', 'yes', '2026-01-14 05:59:14', '2026-01-14 05:59:14'),
(2, 1, 'new-purchase-bill', 'New Purchase Bill', 'yes', '2026-01-14 05:59:14', '2026-01-14 05:59:14'),
(3, 1, 'admin-new-vendor-payment', 'Admin New Vendor Payment', 'yes', '2026-01-14 05:59:14', '2026-01-14 05:59:14'),
(4, 1, 'update-new-vendor-payment', 'Update New Vendor Payment', 'yes', '2026-01-14 05:59:14', '2026-01-14 05:59:14'),
(5, 1, 'vendor-credit', 'Vendor Credit', 'yes', '2026-01-14 05:59:14', '2026-01-14 05:59:14'),
(6, 1, 'new-purchase-inventory', 'New Purchase Inventory', 'yes', '2026-01-14 05:59:14', '2026-01-14 05:59:14');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_orders`
--

DROP TABLE IF EXISTS `purchase_orders`;
CREATE TABLE IF NOT EXISTS `purchase_orders` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `purchase_order_number` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vendor_id` int UNSIGNED DEFAULT NULL,
  `bank_account_id` int UNSIGNED DEFAULT NULL,
  `address_id` bigint UNSIGNED DEFAULT NULL,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `default_currency_id` int UNSIGNED DEFAULT NULL,
  `exchange_rate` double(16,2) DEFAULT NULL,
  `purchase_date` date DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `expected_delivery_date` date DEFAULT NULL,
  `discount` double(16,2) NOT NULL DEFAULT '0.00',
  `sub_total` double(16,2) NOT NULL DEFAULT '0.00',
  `total` double(16,2) NOT NULL DEFAULT '0.00',
  `discount_type` enum('percent','fixed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'percent',
  `send_status` tinyint(1) DEFAULT '0',
  `purchase_status` enum('draft','open','issued','accepted','rejected','canceled','closed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `billed_status` enum('billed','unbilled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unbilled',
  `delivery_status` enum('delivered','delivery_failed','in_transaction','not_started') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'not_started',
  `calculate_tax` enum('after_discount','before_discount') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'after_discount',
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_orders_company_id_foreign` (`company_id`),
  KEY `purchase_orders_vendor_id_foreign` (`vendor_id`),
  KEY `purchase_orders_bank_account_id_foreign` (`bank_account_id`),
  KEY `purchase_orders_address_id_foreign` (`address_id`),
  KEY `purchase_orders_currency_id_foreign` (`currency_id`),
  KEY `purchase_orders_default_currency_id_foreign` (`default_currency_id`),
  KEY `purchase_orders_added_by_foreign` (`added_by`),
  KEY `purchase_orders_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_order_files`
--

DROP TABLE IF EXISTS `purchase_order_files`;
CREATE TABLE IF NOT EXISTS `purchase_order_files` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `purchase_order_id` int UNSIGNED NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `filename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hashname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_files_invoice_id_foreign` (`purchase_order_id`),
  KEY `purchase_files_added_by_foreign` (`added_by`),
  KEY `purchase_files_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_order_histories`
--

DROP TABLE IF EXISTS `purchase_order_histories`;
CREATE TABLE IF NOT EXISTS `purchase_order_histories` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `purchase_vendor_id` int UNSIGNED DEFAULT NULL,
  `purchase_order_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `label` text COLLATE utf8mb4_unicode_ci,
  `details` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_order_histories_company_id_foreign` (`company_id`),
  KEY `purchase_order_histories_purchase_vendor_id_foreign` (`purchase_vendor_id`),
  KEY `purchase_order_histories_purchase_order_id_foreign` (`purchase_order_id`),
  KEY `purchase_order_histories_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_order_settings`
--

DROP TABLE IF EXISTS `purchase_order_settings`;
CREATE TABLE IF NOT EXISTS `purchase_order_settings` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `purchase_prefix` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT 'PO',
  `purchase_number_separator` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT '#',
  `purchase_number_digit` int DEFAULT '3',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_order_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_payment_bills`
--

DROP TABLE IF EXISTS `purchase_payment_bills`;
CREATE TABLE IF NOT EXISTS `purchase_payment_bills` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `purchase_vendor_payment_id` int UNSIGNED DEFAULT NULL,
  `purchase_vendor_id` int UNSIGNED DEFAULT NULL,
  `purchase_bill_id` int UNSIGNED DEFAULT NULL,
  `purchase_vendor_credits_id` int UNSIGNED DEFAULT NULL,
  `gateway` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_paid` double(16,2) DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_payment_bills_purchase_vendor_payment_id_foreign` (`purchase_vendor_payment_id`),
  KEY `purchase_payment_bills_purchase_vendor_id_foreign` (`purchase_vendor_id`),
  KEY `purchase_payment_bills_purchase_bill_id_foreign` (`purchase_bill_id`),
  KEY `purchase_payment_bills_purchase_vendor_credits_id_foreign` (`purchase_vendor_credits_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_payment_histories`
--

DROP TABLE IF EXISTS `purchase_payment_histories`;
CREATE TABLE IF NOT EXISTS `purchase_payment_histories` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `purchase_vendor_id` int UNSIGNED DEFAULT NULL,
  `purchase_payment_id` int UNSIGNED DEFAULT NULL,
  `purchase_order_id` int UNSIGNED DEFAULT NULL,
  `purchase_order` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purchase_bill_id` int UNSIGNED DEFAULT NULL,
  `amount` double(16,2) DEFAULT '0.00',
  `user_id` int UNSIGNED DEFAULT NULL,
  `details` text COLLATE utf8mb4_unicode_ci,
  `label` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_payment_histories_company_id_foreign` (`company_id`),
  KEY `purchase_payment_histories_purchase_vendor_id_foreign` (`purchase_vendor_id`),
  KEY `purchase_payment_histories_purchase_payment_id_foreign` (`purchase_payment_id`),
  KEY `purchase_payment_histories_purchase_order_id_foreign` (`purchase_order_id`),
  KEY `purchase_payment_histories_purchase_bill_id_foreign` (`purchase_bill_id`),
  KEY `purchase_payment_histories_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_product_histories`
--

DROP TABLE IF EXISTS `purchase_product_histories`;
CREATE TABLE IF NOT EXISTS `purchase_product_histories` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `purchase_product_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `label` text COLLATE utf8mb4_unicode_ci,
  `details` text COLLATE utf8mb4_unicode_ci,
  `type` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_product_histories_company_id_foreign` (`company_id`),
  KEY `purchase_product_histories_purchase_product_id_foreign` (`purchase_product_id`),
  KEY `purchase_product_histories_user_id_foreign` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_product_histories`
--

INSERT INTO `purchase_product_histories` (`id`, `company_id`, `purchase_product_id`, `user_id`, `label`, `details`, `type`, `created_at`, `updated_at`) VALUES
(1, 1, 7, 1, 'Created', 'productCreated', 'service', '2026-01-14 20:14:54', '2026-01-14 20:14:54'),
(2, 1, 7, 1, 'Updated', 'productUpdated', 'service', '2026-01-14 20:16:02', '2026-01-14 20:16:02');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_settings`
--

DROP TABLE IF EXISTS `purchase_settings`;
CREATE TABLE IF NOT EXISTS `purchase_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `purchase_order_prefix` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PO',
  `purchase_order_number_separator` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#',
  `purchase_order_number_digit` int NOT NULL DEFAULT '3',
  `bill_prefix` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PO',
  `bill_number_separator` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#',
  `bill_number_digit` int NOT NULL DEFAULT '3',
  `vendor_credit_prefix` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'VC',
  `vendor_credit_number_seprator` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#',
  `vendor_credit_number_digit` int NOT NULL DEFAULT '3',
  `purchase_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_settings`
--

INSERT INTO `purchase_settings` (`id`, `company_id`, `purchase_order_prefix`, `purchase_order_number_separator`, `purchase_order_number_digit`, `bill_prefix`, `bill_number_separator`, `bill_number_digit`, `vendor_credit_prefix`, `vendor_credit_number_seprator`, `vendor_credit_number_digit`, `purchase_code`, `created_at`, `updated_at`) VALUES
(1, 1, 'PO', '#', 3, 'PO', '#', 3, 'VC', '#', 3, NULL, '2026-01-14 05:59:14', '2026-01-14 05:59:14');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_stock_adjustments`
--

DROP TABLE IF EXISTS `purchase_stock_adjustments`;
CREATE TABLE IF NOT EXISTS `purchase_stock_adjustments` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `inventory_id` int UNSIGNED DEFAULT NULL,
  `product_id` int UNSIGNED DEFAULT NULL,
  `reason_id` int UNSIGNED DEFAULT NULL,
  `type` enum('quantity','value') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'quantity',
  `date` date DEFAULT NULL,
  `reference_number` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `net_quantity` double(16,2) DEFAULT NULL,
  `quantity_adjustment` int DEFAULT '0',
  `description` text COLLATE utf8mb4_unicode_ci,
  `status` enum('draft','converted') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `changed_value` double(16,2) DEFAULT '0.00',
  `adjusted_value` double(16,2) DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_stock_adjustments_company_id_foreign` (`company_id`),
  KEY `purchase_stock_adjustments_inventory_id_foreign` (`inventory_id`),
  KEY `purchase_stock_adjustments_product_id_foreign` (`product_id`),
  KEY `purchase_stock_adjustments_reason_id_foreign` (`reason_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_stock_adjustment_reasons`
--

DROP TABLE IF EXISTS `purchase_stock_adjustment_reasons`;
CREATE TABLE IF NOT EXISTS `purchase_stock_adjustment_reasons` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(256) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_stock_adjustment_reasons_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_vendors`
--

DROP TABLE IF EXISTS `purchase_vendors`;
CREATE TABLE IF NOT EXISTS `purchase_vendors` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `primary_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `company_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `website` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `opening_balance` double DEFAULT NULL,
  `billing_address` varchar(256) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_address` varchar(256) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_vendors_currency_id_foreign` (`currency_id`),
  KEY `purchase_vendors_added_by_foreign` (`added_by`),
  KEY `purchase_vendors_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_vendor_contacts`
--

DROP TABLE IF EXISTS `purchase_vendor_contacts`;
CREATE TABLE IF NOT EXISTS `purchase_vendor_contacts` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `purchase_vendor_id` int UNSIGNED NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_vendor_contacts_company_id_foreign` (`company_id`),
  KEY `purchase_vendor_contacts_purchase_vendor_id_foreign` (`purchase_vendor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_vendor_credits`
--

DROP TABLE IF EXISTS `purchase_vendor_credits`;
CREATE TABLE IF NOT EXISTS `purchase_vendor_credits` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `vendor_id` int UNSIGNED DEFAULT NULL,
  `credit_note_no` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `credit_date` date DEFAULT NULL,
  `currency_id` int UNSIGNED NOT NULL,
  `sub_total` double(16,2) NOT NULL,
  `discount` double NOT NULL DEFAULT '0',
  `discount_type` enum('percent','fixed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'percent',
  `total` double(16,2) NOT NULL,
  `status` enum('open','closed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `hash` text COLLATE utf8mb4_unicode_ci,
  `calculate_tax` enum('after_discount','before_discount') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'after_discount',
  `note` text COLLATE utf8mb4_unicode_ci,
  `send_status` tinyint(1) NOT NULL DEFAULT '1',
  `product_id` int UNSIGNED DEFAULT NULL,
  `bill_id` int UNSIGNED DEFAULT NULL,
  `payment_id` int UNSIGNED DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_vendor_credits_company_id_foreign` (`company_id`),
  KEY `purchase_vendor_credits_vendor_id_foreign` (`vendor_id`),
  KEY `purchase_vendor_credits_currency_id_foreign` (`currency_id`),
  KEY `purchase_vendor_credits_product_id_foreign` (`product_id`),
  KEY `purchase_vendor_credits_bill_id_foreign` (`bill_id`),
  KEY `purchase_vendor_credits_payment_id_foreign` (`payment_id`),
  KEY `purchase_vendor_credits_added_by_foreign` (`added_by`),
  KEY `purchase_vendor_credits_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_vendor_credit_histories`
--

DROP TABLE IF EXISTS `purchase_vendor_credit_histories`;
CREATE TABLE IF NOT EXISTS `purchase_vendor_credit_histories` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `purchase_credit_id` int UNSIGNED DEFAULT NULL,
  `purchase_vendor_id` int UNSIGNED DEFAULT NULL,
  `amount` int DEFAULT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `label` text COLLATE utf8mb4_unicode_ci,
  `details` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_vendor_credit_histories_company_id_foreign` (`company_id`),
  KEY `purchase_vendor_credit_histories_purchase_credit_id_foreign` (`purchase_credit_id`),
  KEY `purchase_vendor_credit_histories_purchase_vendor_id_foreign` (`purchase_vendor_id`),
  KEY `purchase_vendor_credit_histories_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_vendor_credit_item_images`
--

DROP TABLE IF EXISTS `purchase_vendor_credit_item_images`;
CREATE TABLE IF NOT EXISTS `purchase_vendor_credit_item_images` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `vendor_item_id` int UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_vendor_item_images_vendor_item_id_foreign` (`vendor_item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_vendor_histories`
--

DROP TABLE IF EXISTS `purchase_vendor_histories`;
CREATE TABLE IF NOT EXISTS `purchase_vendor_histories` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `purchase_vendor_id` int UNSIGNED DEFAULT NULL,
  `purchase_vendor_notes_id` int UNSIGNED DEFAULT NULL,
  `purchase_vendor_contact_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `details` text COLLATE utf8mb4_unicode_ci,
  `label` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_vendor_histories_company_id_foreign` (`company_id`),
  KEY `purchase_vendor_histories_purchase_vendor_id_foreign` (`purchase_vendor_id`),
  KEY `purchase_vendor_histories_purchase_vendor_notes_id_foreign` (`purchase_vendor_notes_id`),
  KEY `purchase_vendor_histories_purchase_vendor_contact_id_foreign` (`purchase_vendor_contact_id`),
  KEY `purchase_vendor_histories_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_vendor_items`
--

DROP TABLE IF EXISTS `purchase_vendor_items`;
CREATE TABLE IF NOT EXISTS `purchase_vendor_items` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `credit_id` int UNSIGNED DEFAULT NULL,
  `item_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item_summary` text COLLATE utf8mb4_unicode_ci,
  `type` enum('item','discount','tax') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'item',
  `quantity` double(16,2) NOT NULL,
  `unit_price` double(16,2) NOT NULL,
  `amount` double(16,2) NOT NULL,
  `taxes` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_id` int UNSIGNED DEFAULT NULL,
  `unit_id` bigint UNSIGNED DEFAULT NULL,
  `hsn_sac_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_vendor_items_credit_id_foreign` (`credit_id`),
  KEY `purchase_vendor_items_product_id_foreign` (`product_id`),
  KEY `purchase_vendor_items_unit_id_foreign` (`unit_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_vendor_notes`
--

DROP TABLE IF EXISTS `purchase_vendor_notes`;
CREATE TABLE IF NOT EXISTS `purchase_vendor_notes` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `purchase_vendor_id` int UNSIGNED NOT NULL,
  `note_title` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `note_type` tinyint(1) NOT NULL DEFAULT '0',
  `note_details` text COLLATE utf8mb4_unicode_ci,
  `ask_password` tinyint(1) NOT NULL DEFAULT '0',
  `member_id` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_vendor_notes_purchase_vendor_id_foreign` (`purchase_vendor_id`),
  KEY `purchase_vendor_notes_member_id_foreign` (`member_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_vendor_payments`
--

DROP TABLE IF EXISTS `purchase_vendor_payments`;
CREATE TABLE IF NOT EXISTS `purchase_vendor_payments` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED NOT NULL,
  `purchase_vendor_id` int UNSIGNED NOT NULL,
  `payment_date` date DEFAULT NULL,
  `vendor_credit_id` int UNSIGNED DEFAULT NULL,
  `bank_account_id` int UNSIGNED DEFAULT NULL,
  `received_payment` double NOT NULL,
  `status` enum('complete','pending','failed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'complete',
  `excess_payment` double NOT NULL,
  `paid_on` datetime DEFAULT NULL,
  `notify_vendor` tinyint(1) DEFAULT '0',
  `internal_note` text COLLATE utf8mb4_unicode_ci,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_vendor_payments_company_id_foreign` (`company_id`),
  KEY `purchase_vendor_payments_purchase_vendor_id_foreign` (`purchase_vendor_id`),
  KEY `purchase_vendor_payments_bank_account_id_foreign` (`bank_account_id`),
  KEY `purchase_vendor_payments_added_by_foreign` (`added_by`),
  KEY `purchase_vendor_payments_last_updated_by_foreign` (`last_updated_by`),
  KEY `purchase_vendor_credits_id_foreign` (`vendor_credit_id`),
  KEY `purchase_vendor_payments_paid_on_index` (`paid_on`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_vendor_user_notes`
--

DROP TABLE IF EXISTS `purchase_vendor_user_notes`;
CREATE TABLE IF NOT EXISTS `purchase_vendor_user_notes` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `vendor_note_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_vendor_user_notes_company_id_foreign` (`company_id`),
  KEY `purchase_vendor_user_notes_user_id_foreign` (`user_id`),
  KEY `purchase_vendor_user_notes_vendor_note_id_foreign` (`vendor_note_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purpose_consent`
--

DROP TABLE IF EXISTS `purpose_consent`;
CREATE TABLE IF NOT EXISTS `purpose_consent` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purpose_consent_leads`
--

DROP TABLE IF EXISTS `purpose_consent_leads`;
CREATE TABLE IF NOT EXISTS `purpose_consent_leads` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `deal_id` bigint UNSIGNED DEFAULT NULL,
  `purpose_consent_id` int UNSIGNED NOT NULL,
  `status` enum('agree','disagree') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'agree',
  `ip` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by_id` int UNSIGNED DEFAULT NULL,
  `additional_description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purpose_consent_leads_purpose_consent_id_foreign` (`purpose_consent_id`),
  KEY `purpose_consent_leads_updated_by_id_foreign` (`updated_by_id`),
  KEY `purpose_consent_leads_deal_id_foreign` (`deal_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purpose_consent_users`
--

DROP TABLE IF EXISTS `purpose_consent_users`;
CREATE TABLE IF NOT EXISTS `purpose_consent_users` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `client_id` int UNSIGNED NOT NULL,
  `purpose_consent_id` int UNSIGNED NOT NULL,
  `status` enum('agree','disagree') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'agree',
  `ip` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by_id` int UNSIGNED NOT NULL,
  `additional_description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purpose_consent_users_client_id_foreign` (`client_id`),
  KEY `purpose_consent_users_purpose_consent_id_foreign` (`purpose_consent_id`),
  KEY `purpose_consent_users_updated_by_id_foreign` (`updated_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pusher_settings`
--

DROP TABLE IF EXISTS `pusher_settings`;
CREATE TABLE IF NOT EXISTS `pusher_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `pusher_app_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pusher_app_key` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pusher_app_secret` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pusher_cluster` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `force_tls` tinyint(1) NOT NULL,
  `status` tinyint(1) NOT NULL,
  `taskboard` tinyint(1) NOT NULL DEFAULT '1',
  `messages` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pusher_settings`
--

INSERT INTO `pusher_settings` (`id`, `pusher_app_id`, `pusher_app_key`, `pusher_app_secret`, `pusher_cluster`, `force_tls`, `status`, `taskboard`, `messages`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, NULL, NULL, 0, 0, 1, 0, '2026-01-13 19:46:50', '2026-01-13 19:46:50');

-- --------------------------------------------------------

--
-- Table structure for table `push_notification_settings`
--

DROP TABLE IF EXISTS `push_notification_settings`;
CREATE TABLE IF NOT EXISTS `push_notification_settings` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `onesignal_app_id` text COLLATE utf8mb4_unicode_ci,
  `onesignal_rest_api_key` text COLLATE utf8mb4_unicode_ci,
  `notification_logo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `beams_push_status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'inactive',
  `instance_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `beam_secret` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `push_notification_settings`
--

INSERT INTO `push_notification_settings` (`id`, `onesignal_app_id`, `onesignal_rest_api_key`, `notification_logo`, `status`, `created_at`, `updated_at`, `beams_push_status`, `instance_id`, `beam_secret`) VALUES
(1, NULL, NULL, NULL, 'inactive', '2026-01-13 19:46:50', '2026-01-13 19:46:50', 'inactive', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `push_subscriptions`
--

DROP TABLE IF EXISTS `push_subscriptions`;
CREATE TABLE IF NOT EXISTS `push_subscriptions` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `endpoint` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `public_key` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auth_token` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `push_subscriptions_endpoint_company_id_unique` (`endpoint`,`company_id`),
  KEY `push_subscriptions_company_id_foreign` (`company_id`),
  KEY `push_subscriptions_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `qrcode`
--

DROP TABLE IF EXISTS `qrcode`;
CREATE TABLE IF NOT EXISTS `qrcode` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `qr_enable` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `qr_code_data`
--

DROP TABLE IF EXISTS `qr_code_data`;
CREATE TABLE IF NOT EXISTS `qr_code_data` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'text',
  `logo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo_size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '200',
  `margin` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `foreground_color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#000000',
  `background_color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#ffffff',
  `form_data` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `qr_code_data_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `qr_code_settings`
--

DROP TABLE IF EXISTS `qr_code_settings`;
CREATE TABLE IF NOT EXISTS `qr_code_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `purchase_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supported_until` timestamp NULL DEFAULT NULL,
  `purchased_on` timestamp NULL DEFAULT NULL,
  `notify_update` tinyint(1) NOT NULL DEFAULT '1',
  `license_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `qr_code_settings`
--

INSERT INTO `qr_code_settings` (`id`, `purchase_code`, `supported_until`, `purchased_on`, `notify_update`, `license_type`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, NULL, 1, NULL, '2026-01-14 06:03:37', '2026-01-14 06:03:37');

-- --------------------------------------------------------

--
-- Table structure for table `quick_books_settings`
--

DROP TABLE IF EXISTS `quick_books_settings`;
CREATE TABLE IF NOT EXISTS `quick_books_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `sandbox_client_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sandbox_client_secret` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_secret` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `access_token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `refresh_token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `realmid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sync_type` enum('one_way','two_way') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'one_way',
  `environment` enum('Development','Production') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Production',
  `status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `quick_books_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `quick_books_settings`
--

INSERT INTO `quick_books_settings` (`id`, `company_id`, `sandbox_client_id`, `sandbox_client_secret`, `client_id`, `client_secret`, `access_token`, `refresh_token`, `realmid`, `sync_type`, `environment`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, '', '', '', '', '', '', '', 'one_way', 'Production', 0, '2026-01-13 19:47:02', '2026-01-13 19:47:02');

-- --------------------------------------------------------

--
-- Table structure for table `quotations`
--

DROP TABLE IF EXISTS `quotations`;
CREATE TABLE IF NOT EXISTS `quotations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `business_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `sub_total` double(8,2) NOT NULL,
  `total` double(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `quotations_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quotation_items`
--

DROP TABLE IF EXISTS `quotation_items`;
CREATE TABLE IF NOT EXISTS `quotation_items` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `quotation_id` int UNSIGNED NOT NULL,
  `item_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL,
  `unit_price` int NOT NULL,
  `amount` double(8,2) NOT NULL,
  `hsn_sac_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `quotation_items_quotation_id_foreign` (`quotation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruiters`
--

DROP TABLE IF EXISTS `recruiters`;
CREATE TABLE IF NOT EXISTS `recruiters` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `status` enum('enabled','disabled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'enabled',
  `added_by` int UNSIGNED NOT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruiters_user_id_foreign` (`user_id`),
  KEY `recruiters_added_by_foreign` (`added_by`),
  KEY `recruiters_last_updated_by_foreign` (`last_updated_by`),
  KEY `recruiters_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recruiters`
--

INSERT INTO `recruiters` (`id`, `company_id`, `user_id`, `status`, `added_by`, `last_updated_by`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'enabled', 1, NULL, '2026-01-14 13:33:10', '2026-01-14 13:33:10');

-- --------------------------------------------------------

--
-- Table structure for table `recruit_applicant_notes`
--

DROP TABLE IF EXISTS `recruit_applicant_notes`;
CREATE TABLE IF NOT EXISTS `recruit_applicant_notes` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `recruit_job_application_id` int UNSIGNED NOT NULL,
  `note_text` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_applicant_notes_user_id_foreign` (`user_id`),
  KEY `recruit_applicant_notes_recruit_job_application_id_foreign` (`recruit_job_application_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_application_files`
--

DROP TABLE IF EXISTS `recruit_application_files`;
CREATE TABLE IF NOT EXISTS `recruit_application_files` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `recruit_job_application_id` int UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_application_files_added_by_foreign` (`added_by`),
  KEY `recruit_application_files_last_updated_by_foreign` (`last_updated_by`),
  KEY `recruit_application_files_recruit_job_application_id_foreign` (`recruit_job_application_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_application_skills`
--

DROP TABLE IF EXISTS `recruit_application_skills`;
CREATE TABLE IF NOT EXISTS `recruit_application_skills` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `recruit_job_application_id` int UNSIGNED NOT NULL,
  `recruit_skill_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_application_skills_recruit_job_application_id_foreign` (`recruit_job_application_id`),
  KEY `recruit_application_skills_recruit_skill_id_foreign` (`recruit_skill_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_application_status`
--

DROP TABLE IF EXISTS `recruit_application_status`;
CREATE TABLE IF NOT EXISTS `recruit_application_status` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `position` int NOT NULL,
  `recruit_application_status_category_id` bigint UNSIGNED DEFAULT NULL,
  `action` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ras_recruit_application_status_category_id_foreign` (`recruit_application_status_category_id`),
  KEY `recruit_application_status_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recruit_application_status`
--

INSERT INTO `recruit_application_status` (`id`, `company_id`, `status`, `slug`, `color`, `position`, `recruit_application_status_category_id`, `action`, `created_at`, `updated_at`) VALUES
(1, 1, 'applied', 'applied', '#2b2b2b', 1, 1, 'yes', '2026-01-13 22:03:41', '2026-01-13 22:03:41'),
(2, 1, 'phone screen', 'phone_screen', '#f1e52e', 2, 2, 'yes', '2026-01-13 22:03:41', '2026-01-13 22:03:41'),
(3, 1, 'interview', 'interview', '#3d8ee8', 3, 3, 'yes', '2026-01-13 22:03:41', '2026-01-13 22:03:41'),
(4, 1, 'hired', 'hired', '#32ac16', 4, 4, 'yes', '2026-01-13 22:03:41', '2026-01-13 22:03:41'),
(5, 1, 'rejected', 'rejected', '#ee1127', 5, 5, 'yes', '2026-01-13 22:03:41', '2026-01-13 22:03:41');

-- --------------------------------------------------------

--
-- Table structure for table `recruit_application_status_categories`
--

DROP TABLE IF EXISTS `recruit_application_status_categories`;
CREATE TABLE IF NOT EXISTS `recruit_application_status_categories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_application_status_categories_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recruit_application_status_categories`
--

INSERT INTO `recruit_application_status_categories` (`id`, `company_id`, `name`, `created_at`, `updated_at`) VALUES
(1, 1, 'applied', '2026-01-13 22:03:41', '2026-01-13 22:03:41'),
(2, 1, 'shortlist', '2026-01-13 22:03:41', '2026-01-13 22:03:41'),
(3, 1, 'interview', '2026-01-13 22:03:41', '2026-01-13 22:03:41'),
(4, 1, 'hired', '2026-01-13 22:03:41', '2026-01-13 22:03:41'),
(5, 1, 'rejected', '2026-01-13 22:03:41', '2026-01-13 22:03:41'),
(6, 1, 'others', '2026-01-13 22:03:41', '2026-01-13 22:03:41');

-- --------------------------------------------------------

--
-- Table structure for table `recruit_candidate_database`
--

DROP TABLE IF EXISTS `recruit_candidate_database`;
CREATE TABLE IF NOT EXISTS `recruit_candidate_database` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `recruit_job_id` bigint UNSIGNED NOT NULL,
  `location_id` bigint UNSIGNED NOT NULL,
  `Job_applied_on` date NOT NULL,
  `skills` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `job_application_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_candidate_database_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_candidate_follow_ups`
--

DROP TABLE IF EXISTS `recruit_candidate_follow_ups`;
CREATE TABLE IF NOT EXISTS `recruit_candidate_follow_ups` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `recruit_job_application_id` int UNSIGNED DEFAULT NULL,
  `remark` longtext COLLATE utf8mb4_unicode_ci,
  `next_follow_up_date` datetime DEFAULT NULL,
  `send_reminder` enum('yes','no') COLLATE utf8mb4_unicode_ci DEFAULT 'no',
  `remind_time` text COLLATE utf8mb4_unicode_ci,
  `remind_type` enum('minute','hour','day') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT 'incomplete',
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_candidate_follow_ups_recruit_job_application_id_foreign` (`recruit_job_application_id`),
  KEY `recruit_candidate_follow_ups_added_by_foreign` (`added_by`),
  KEY `recruit_candidate_follow_ups_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_custom_questions`
--

DROP TABLE IF EXISTS `recruit_custom_questions`;
CREATE TABLE IF NOT EXISTS `recruit_custom_questions` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `category` enum('job_application','job_offer') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'job_application',
  `question` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('enable','disable') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'disable',
  `type` enum('text','number','password','textarea','select','radio','date','checkbox','file') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'text',
  `required` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `values` varchar(5000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `column_priority` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_custom_questions_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_email_notification_settings`
--

DROP TABLE IF EXISTS `recruit_email_notification_settings`;
CREATE TABLE IF NOT EXISTS `recruit_email_notification_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `setting_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `send_email` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_email_notification_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recruit_email_notification_settings`
--

INSERT INTO `recruit_email_notification_settings` (`id`, `company_id`, `setting_name`, `send_email`, `slug`, `created_at`, `updated_at`) VALUES
(1, 1, 'New Job/Added by Admin', 'yes', 'new-jobadded-by-admin', '2026-01-13 22:03:42', '2026-01-15 05:19:28'),
(2, 1, 'New Job Application/Added by Admin', 'yes', 'new-job-applicationadded-by-admin', '2026-01-13 22:03:42', '2026-01-15 05:19:28'),
(3, 1, 'New Interview Schedule/Added by Admin', 'yes', 'new-interview-scheduleadded-by-admin', '2026-01-13 22:03:42', '2026-01-15 05:19:28'),
(4, 1, 'New Offer Letter/Added by Admin', 'yes', 'new-offer-letteradded-by-admin', '2026-01-13 22:03:42', '2026-01-15 05:19:28'),
(5, 1, 'Notification to Recruiter', 'yes', 'notification-to-recruiter', '2026-01-13 22:03:42', '2026-01-15 05:19:28');

-- --------------------------------------------------------

--
-- Table structure for table `recruit_footer_links`
--

DROP TABLE IF EXISTS `recruit_footer_links`;
CREATE TABLE IF NOT EXISTS `recruit_footer_links` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_footer_links_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_global_settings`
--

DROP TABLE IF EXISTS `recruit_global_settings`;
CREATE TABLE IF NOT EXISTS `recruit_global_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `purchase_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `license_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supported_until` timestamp NULL DEFAULT NULL,
  `purchased_on` timestamp NULL DEFAULT NULL,
  `notify_update` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recruit_global_settings`
--

INSERT INTO `recruit_global_settings` (`id`, `purchase_code`, `license_type`, `supported_until`, `purchased_on`, `notify_update`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, NULL, NULL, 1, '2026-01-13 22:03:18', '2026-01-13 22:03:18');

-- --------------------------------------------------------

--
-- Table structure for table `recruit_interview_comments`
--

DROP TABLE IF EXISTS `recruit_interview_comments`;
CREATE TABLE IF NOT EXISTS `recruit_interview_comments` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `recruit_interview_schedule_id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci,
  `candidate_comment` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_interview_comments_user_id_foreign` (`user_id`),
  KEY `recruit_interview_comments_recruit_interview_schedule_id_foreign` (`recruit_interview_schedule_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_interview_employees`
--

DROP TABLE IF EXISTS `recruit_interview_employees`;
CREATE TABLE IF NOT EXISTS `recruit_interview_employees` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `recruit_interview_schedule_id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `user_accept_status` enum('accept','refuse','waiting') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'waiting',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_interview_employees_user_id_foreign` (`user_id`),
  KEY `rie_recruit_interview_schedule_id_foreign` (`recruit_interview_schedule_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_interview_evaluations`
--

DROP TABLE IF EXISTS `recruit_interview_evaluations`;
CREATE TABLE IF NOT EXISTS `recruit_interview_evaluations` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `recruit_recommendation_status_id` int UNSIGNED DEFAULT NULL,
  `recruit_interview_schedule_id` int UNSIGNED DEFAULT NULL,
  `recruit_interview_stage_id` int UNSIGNED DEFAULT NULL,
  `recruit_job_application_id` int UNSIGNED DEFAULT NULL,
  `submitted_by` int UNSIGNED DEFAULT NULL,
  `details` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_interview_evaluations_submitted_by_foreign` (`submitted_by`),
  KEY `rie_recruit_recommendation_status_id_foreign` (`recruit_recommendation_status_id`),
  KEY `riev_recruit_interview_schedule_id_foreign` (`recruit_interview_schedule_id`),
  KEY `rie_recruit_interview_stage_id_foreign` (`recruit_interview_stage_id`),
  KEY `rie_recruit_job_application_id_foreign` (`recruit_job_application_id`),
  KEY `recruit_interview_evaluations_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_interview_files`
--

DROP TABLE IF EXISTS `recruit_interview_files`;
CREATE TABLE IF NOT EXISTS `recruit_interview_files` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `recruit_interview_schedule_id` int UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `google_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dropbox_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_interview_files_user_id_foreign` (`user_id`),
  KEY `recruit_interview_files_added_by_foreign` (`added_by`),
  KEY `recruit_interview_files_last_updated_by_foreign` (`last_updated_by`),
  KEY `rif_recruit_interview_schedule_id_foreign` (`recruit_interview_schedule_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_interview_histories`
--

DROP TABLE IF EXISTS `recruit_interview_histories`;
CREATE TABLE IF NOT EXISTS `recruit_interview_histories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `recruit_interview_schedule_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `recruit_interview_file_id` int UNSIGNED DEFAULT NULL,
  `details` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_interview_histories_user_id_foreign` (`user_id`),
  KEY `rih_recruit_interview_schedule_id_foreign` (`recruit_interview_schedule_id`),
  KEY `recruit_interview_histories_recruit_interview_file_id_foreign` (`recruit_interview_file_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_interview_schedules`
--

DROP TABLE IF EXISTS `recruit_interview_schedules`;
CREATE TABLE IF NOT EXISTS `recruit_interview_schedules` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `recruit_job_application_id` int UNSIGNED NOT NULL,
  `interview_type` enum('in person','video','phone') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'in person',
  `schedule_date` datetime DEFAULT NULL,
  `status` enum('rejected','hired','pending','canceled','completed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `user_accept_status` enum('accept','refuse','waiting') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'waiting',
  `meeting_id` int DEFAULT NULL,
  `video_type` enum('zoom','other') COLLATE utf8mb4_unicode_ci DEFAULT 'other',
  `remind_type_all` enum('day','hour','minute') COLLATE utf8mb4_unicode_ci NOT NULL,
  `notify_c` tinyint(1) NOT NULL DEFAULT '0',
  `remind_time_all` int DEFAULT NULL,
  `send_reminder_all` tinyint(1) NOT NULL DEFAULT '0',
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `other_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remarks` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `recruit_interview_stage_id` int UNSIGNED DEFAULT NULL,
  `parent_id` int UNSIGNED DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_interview_schedules_parent_id_foreign` (`parent_id`),
  KEY `recruit_interview_schedules_added_by_foreign` (`added_by`),
  KEY `recruit_interview_schedules_last_updated_by_foreign` (`last_updated_by`),
  KEY `recruit_interview_schedules_recruit_job_application_id_foreign` (`recruit_job_application_id`),
  KEY `recruit_interview_schedules_recruit_interview_stage_id_foreign` (`recruit_interview_stage_id`),
  KEY `recruit_interview_schedules_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_interview_stages`
--

DROP TABLE IF EXISTS `recruit_interview_stages`;
CREATE TABLE IF NOT EXISTS `recruit_interview_stages` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_interview_stages_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recruit_interview_stages`
--

INSERT INTO `recruit_interview_stages` (`id`, `company_id`, `name`, `created_at`, `updated_at`) VALUES
(1, 1, 'HR round', '2026-01-13 22:03:42', '2026-01-13 22:03:42'),
(2, 1, 'Technical round', '2026-01-13 22:03:42', '2026-01-13 22:03:42'),
(3, 1, 'Manager round', '2026-01-13 22:03:42', '2026-01-13 22:03:42');

-- --------------------------------------------------------

--
-- Table structure for table `recruit_jobboard_settings`
--

DROP TABLE IF EXISTS `recruit_jobboard_settings`;
CREATE TABLE IF NOT EXISTS `recruit_jobboard_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `recruit_application_status_id` int UNSIGNED NOT NULL,
  `collapsed` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_jobboard_settings_user_id_foreign` (`user_id`),
  KEY `recruit_jobboard_settings_recruit_application_status_id_foreign` (`recruit_application_status_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recruit_jobboard_settings`
--

INSERT INTO `recruit_jobboard_settings` (`id`, `user_id`, `recruit_application_status_id`, `collapsed`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 0, '2026-01-13 22:03:42', '2026-01-13 22:03:42'),
(2, 1, 2, 0, '2026-01-13 22:03:42', '2026-01-13 22:03:42'),
(3, 1, 3, 0, '2026-01-13 22:03:42', '2026-01-13 22:03:42'),
(4, 1, 4, 0, '2026-01-13 22:03:42', '2026-01-13 22:03:42'),
(5, 1, 5, 0, '2026-01-13 22:03:42', '2026-01-13 22:03:42');

-- --------------------------------------------------------

--
-- Table structure for table `recruit_jobs`
--

DROP TABLE IF EXISTS `recruit_jobs`;
CREATE TABLE IF NOT EXISTS `recruit_jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `title` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `recruit_job_type_id` bigint UNSIGNED DEFAULT NULL,
  `job_description` longtext COLLATE utf8mb4_unicode_ci,
  `total_positions` int NOT NULL,
  `remaining_openings` int NOT NULL,
  `department_id` int UNSIGNED DEFAULT NULL,
  `recruiter_id` int NOT NULL,
  `job_type` enum('part time','full time') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'full time',
  `start_date` datetime NOT NULL,
  `end_date` datetime DEFAULT NULL,
  `status` enum('open','closed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `currency_id` int UNSIGNED DEFAULT NULL,
  `recruit_job_category_id` int UNSIGNED DEFAULT NULL,
  `recruit_job_sub_category_id` int UNSIGNED DEFAULT NULL,
  `remote_job` enum('yes','no') COLLATE utf8mb4_unicode_ci DEFAULT 'no',
  `disclose_salary` enum('yes','no') COLLATE utf8mb4_unicode_ci DEFAULT 'no',
  `meta_details` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_photo_require` tinyint(1) NOT NULL DEFAULT '0',
  `is_resume_require` tinyint(1) NOT NULL DEFAULT '0',
  `is_dob_require` tinyint(1) NOT NULL DEFAULT '0',
  `is_gender_require` tinyint(1) NOT NULL DEFAULT '0',
  `recruit_work_experience_id` bigint UNSIGNED DEFAULT NULL,
  `pay_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_amount` double NOT NULL,
  `end_amount` double DEFAULT NULL,
  `pay_according` enum('hour','day','week','month','year') COLLATE utf8mb4_unicode_ci NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_jobs_added_by_foreign` (`added_by`),
  KEY `recruit_jobs_last_updated_by_foreign` (`last_updated_by`),
  KEY `recruit_jobs_currency_id_foreign` (`currency_id`),
  KEY `recruit_jobs_company_id_foreign` (`company_id`),
  KEY `recruit_jobs_recruit_work_experience_id_foreign` (`recruit_work_experience_id`),
  KEY `recruit_jobs_department_id_foreign` (`department_id`),
  KEY `recruit_jobs_recruit_job_category_id_foreign` (`recruit_job_category_id`),
  KEY `recruit_jobs_recruit_job_sub_category_id_foreign` (`recruit_job_sub_category_id`),
  KEY `recruit_jobs_recruit_job_type_id_foreign` (`recruit_job_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recruit_jobs`
--

INSERT INTO `recruit_jobs` (`id`, `company_id`, `title`, `slug`, `recruit_job_type_id`, `job_description`, `total_positions`, `remaining_openings`, `department_id`, `recruiter_id`, `job_type`, `start_date`, `end_date`, `status`, `currency_id`, `recruit_job_category_id`, `recruit_job_sub_category_id`, `remote_job`, `disclose_salary`, `meta_details`, `is_photo_require`, `is_resume_require`, `is_dob_require`, `is_gender_require`, `recruit_work_experience_id`, `pay_type`, `start_amount`, `end_amount`, `pay_according`, `added_by`, `last_updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'Vibe coding', 'vibe-coding', 1, '<p>trtyyttrrtrdtjjjjj</p>', 5, 5, 1, 1, 'full time', '2026-01-14 00:00:00', '2026-01-30 00:00:00', 'open', 1, 1, 1, 'no', 'no', '{\"title\":\"Vibe coding\",\"description\":\"trtyyttrrtrdtjjjjj\"}', 1, 1, 1, 1, 2, 'Starting', 50000, NULL, 'month', 1, 1, '2026-01-14 13:36:51', '2026-01-14 13:36:51', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `recruit_job_addresses`
--

DROP TABLE IF EXISTS `recruit_job_addresses`;
CREATE TABLE IF NOT EXISTS `recruit_job_addresses` (
  `recruit_job_id` bigint UNSIGNED NOT NULL,
  `company_address_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  KEY `recruit_job_addresses_recruit_job_id_foreign` (`recruit_job_id`),
  KEY `recruit_job_addresses_company_address_id_foreign` (`company_address_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recruit_job_addresses`
--

INSERT INTO `recruit_job_addresses` (`recruit_job_id`, `company_address_id`, `created_at`, `updated_at`) VALUES
(1, 1, '2026-01-14 13:36:51', '2026-01-14 13:36:51');

-- --------------------------------------------------------

--
-- Table structure for table `recruit_job_alerts`
--

DROP TABLE IF EXISTS `recruit_job_alerts`;
CREATE TABLE IF NOT EXISTS `recruit_job_alerts` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `recruit_work_experience_id` bigint UNSIGNED DEFAULT NULL,
  `recruit_job_type_id` bigint UNSIGNED DEFAULT NULL,
  `recruit_job_category_id` int UNSIGNED NOT NULL,
  `location_id` bigint UNSIGNED DEFAULT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_job_alerts_company_id_foreign` (`company_id`),
  KEY `recruit_job_alerts_recruit_work_experience_id_foreign` (`recruit_work_experience_id`),
  KEY `recruit_job_alerts_recruit_job_type_id_foreign` (`recruit_job_type_id`),
  KEY `recruit_job_alerts_recruit_job_category_id_foreign` (`recruit_job_category_id`),
  KEY `recruit_job_alerts_location_id_foreign` (`location_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_job_applications`
--

DROP TABLE IF EXISTS `recruit_job_applications`;
CREATE TABLE IF NOT EXISTS `recruit_job_applications` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `full_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `gender` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_experience` enum('fresher','0-1','1-2','2-3','3-4','4-5','5-6','6-7','7-8','8-9','9-10','10-11','11-12','12-13','13-14','over-15') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `current_location` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `current_ctc` double DEFAULT NULL,
  `currenct_ctc_rate` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expected_ctc` double DEFAULT NULL,
  `expected_ctc_rate` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notice_period` enum('15','30','45','60','75','90','over-90') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `photo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `resume` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `column_priority` int DEFAULT NULL,
  `remark` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rejection_remark` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cover_letter` mediumtext COLLATE utf8mb4_unicode_ci,
  `job_type` enum('part time','full time','internship') COLLATE utf8mb4_unicode_ci DEFAULT 'full time',
  `recruit_job_id` bigint UNSIGNED NOT NULL,
  `recruit_application_status_id` int UNSIGNED DEFAULT NULL,
  `location_id` bigint UNSIGNED NOT NULL,
  `application_sources` enum('careerWebsite','addedByUser') COLLATE utf8mb4_unicode_ci NOT NULL,
  `application_source_id` int UNSIGNED DEFAULT NULL,
  `recruit_job_file_id` int UNSIGNED DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_job_applications_location_id_foreign` (`location_id`),
  KEY `recruit_job_applications_added_by_foreign` (`added_by`),
  KEY `recruit_job_applications_last_updated_by_foreign` (`last_updated_by`),
  KEY `recruit_job_applications_recruit_job_id_foreign` (`recruit_job_id`),
  KEY `recruit_job_applications_recruit_application_status_id_foreign` (`recruit_application_status_id`),
  KEY `recruit_job_applications_application_source_id_foreign` (`application_source_id`),
  KEY `recruit_job_applications_recruit_job_file_id_foreign` (`recruit_job_file_id`),
  KEY `recruit_job_applications_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_job_categories`
--

DROP TABLE IF EXISTS `recruit_job_categories`;
CREATE TABLE IF NOT EXISTS `recruit_job_categories` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `category_name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_job_categories_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recruit_job_categories`
--

INSERT INTO `recruit_job_categories` (`id`, `company_id`, `category_name`, `created_at`, `updated_at`) VALUES
(1, 1, 'IT tech', '2026-01-14 13:16:41', '2026-01-14 13:16:41');

-- --------------------------------------------------------

--
-- Table structure for table `recruit_job_custom_answers`
--

DROP TABLE IF EXISTS `recruit_job_custom_answers`;
CREATE TABLE IF NOT EXISTS `recruit_job_custom_answers` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `recruit_job_offer_letter_id` int UNSIGNED DEFAULT NULL,
  `recruit_job_application_id` int UNSIGNED DEFAULT NULL,
  `recruit_job_id` bigint UNSIGNED NOT NULL,
  `recruit_job_question_id` int UNSIGNED NOT NULL,
  `answer` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_job_custom_answers_recruit_job_offer_letter_id_foreign` (`recruit_job_offer_letter_id`),
  KEY `recruit_job_custom_answers_recruit_job_application_id_foreign` (`recruit_job_application_id`),
  KEY `recruit_job_custom_answers_recruit_job_id_foreign` (`recruit_job_id`),
  KEY `recruit_job_custom_answers_recruit_job_question_id_foreign` (`recruit_job_question_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_job_files`
--

DROP TABLE IF EXISTS `recruit_job_files`;
CREATE TABLE IF NOT EXISTS `recruit_job_files` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `recruit_job_id` bigint UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `google_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dropbox_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_job_files_user_id_foreign` (`user_id`),
  KEY `recruit_job_files_added_by_foreign` (`added_by`),
  KEY `recruit_job_files_last_updated_by_foreign` (`last_updated_by`),
  KEY `recruit_job_files_recruit_job_id_foreign` (`recruit_job_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_job_histories`
--

DROP TABLE IF EXISTS `recruit_job_histories`;
CREATE TABLE IF NOT EXISTS `recruit_job_histories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `recruit_job_id` bigint UNSIGNED DEFAULT NULL,
  `recruit_job_application_id` int UNSIGNED DEFAULT NULL,
  `recruit_job_offer_letter_id` int UNSIGNED DEFAULT NULL,
  `recruit_interview_schedule_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `details` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_job_histories_user_id_foreign` (`user_id`),
  KEY `recruit_job_histories_recruit_job_id_foreign` (`recruit_job_id`),
  KEY `recruit_job_histories_recruit_job_application_id_foreign` (`recruit_job_application_id`),
  KEY `recruit_job_histories_recruit_job_offer_letter_id_foreign` (`recruit_job_offer_letter_id`),
  KEY `recruit_job_histories_recruit_interview_schedule_id_foreign` (`recruit_interview_schedule_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recruit_job_histories`
--

INSERT INTO `recruit_job_histories` (`id`, `recruit_job_id`, `recruit_job_application_id`, `recruit_job_offer_letter_id`, `recruit_interview_schedule_id`, `user_id`, `details`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, NULL, NULL, 1, 'createJob', '2026-01-14 13:36:51', '2026-01-14 13:36:51');

-- --------------------------------------------------------

--
-- Table structure for table `recruit_job_offer_files`
--

DROP TABLE IF EXISTS `recruit_job_offer_files`;
CREATE TABLE IF NOT EXISTS `recruit_job_offer_files` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `recruit_job_offer_letter_id` int UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_job_offer_files_added_by_foreign` (`added_by`),
  KEY `recruit_job_offer_files_last_updated_by_foreign` (`last_updated_by`),
  KEY `recruit_job_offer_files_recruit_job_offer_letter_id_foreign` (`recruit_job_offer_letter_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_job_offer_letter`
--

DROP TABLE IF EXISTS `recruit_job_offer_letter`;
CREATE TABLE IF NOT EXISTS `recruit_job_offer_letter` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `recruit_job_application_id` int UNSIGNED DEFAULT NULL,
  `recruit_job_id` bigint UNSIGNED DEFAULT NULL,
  `employee_id` int UNSIGNED DEFAULT NULL,
  `job_expire` date NOT NULL,
  `expected_joining_date` date NOT NULL,
  `comp_amount` double DEFAULT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pay_according` enum('hour','day','week','month','year') COLLATE utf8mb4_unicode_ci NOT NULL,
  `sign_require` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `add_structure` int NOT NULL DEFAULT '0',
  `sign_image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `decline_reason` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hash` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `offer_accept_at` timestamp NULL DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_job_offer_letter_added_by_foreign` (`added_by`),
  KEY `recruit_job_offer_letter_last_updated_by_foreign` (`last_updated_by`),
  KEY `recruit_job_offer_letter_employee_id_foreign` (`employee_id`),
  KEY `recruit_job_offer_letter_recruit_job_application_id_foreign` (`recruit_job_application_id`),
  KEY `recruit_job_offer_letter_recruit_job_id_foreign` (`recruit_job_id`),
  KEY `recruit_job_offer_letter_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_job_offer_questions`
--

DROP TABLE IF EXISTS `recruit_job_offer_questions`;
CREATE TABLE IF NOT EXISTS `recruit_job_offer_questions` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `recruit_custom_question_id` int UNSIGNED NOT NULL,
  `recruit_job_offer_letter_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_job_offer_questions_recruit_custom_question_id_foreign` (`recruit_custom_question_id`),
  KEY `recruit_job_offer_questions_recruit_job_offer_letter_id_foreign` (`recruit_job_offer_letter_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_job_questions`
--

DROP TABLE IF EXISTS `recruit_job_questions`;
CREATE TABLE IF NOT EXISTS `recruit_job_questions` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `recruit_custom_question_id` int UNSIGNED NOT NULL,
  `recruit_job_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_job_questions_recruit_custom_question_id_foreign` (`recruit_custom_question_id`),
  KEY `recruit_job_questions_recruit_job_id_foreign` (`recruit_job_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_job_skills`
--

DROP TABLE IF EXISTS `recruit_job_skills`;
CREATE TABLE IF NOT EXISTS `recruit_job_skills` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `recruit_job_id` bigint UNSIGNED NOT NULL,
  `recruit_skill_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_job_skills_recruit_job_id_foreign` (`recruit_job_id`),
  KEY `recruit_job_skills_recruit_skill_id_foreign` (`recruit_skill_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recruit_job_skills`
--

INSERT INTO `recruit_job_skills` (`id`, `recruit_job_id`, `recruit_skill_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '2026-01-14 13:36:51', '2026-01-14 13:36:51');

-- --------------------------------------------------------

--
-- Table structure for table `recruit_job_sub_categories`
--

DROP TABLE IF EXISTS `recruit_job_sub_categories`;
CREATE TABLE IF NOT EXISTS `recruit_job_sub_categories` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `recruit_job_category_id` int UNSIGNED NOT NULL,
  `sub_category_name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_job_sub_categories_company_id_foreign` (`company_id`),
  KEY `recruit_job_sub_categories_recruit_job_category_id_foreign` (`recruit_job_category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recruit_job_sub_categories`
--

INSERT INTO `recruit_job_sub_categories` (`id`, `company_id`, `recruit_job_category_id`, `sub_category_name`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'coding', '2026-01-14 13:17:04', '2026-01-14 13:17:04');

-- --------------------------------------------------------

--
-- Table structure for table `recruit_job_types`
--

DROP TABLE IF EXISTS `recruit_job_types`;
CREATE TABLE IF NOT EXISTS `recruit_job_types` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `job_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_job_types_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recruit_job_types`
--

INSERT INTO `recruit_job_types` (`id`, `company_id`, `job_type`, `created_at`, `updated_at`) VALUES
(1, 1, 'Full time', '2026-01-13 22:03:42', '2026-01-13 22:03:42'),
(2, 1, 'Part time', '2026-01-13 22:03:42', '2026-01-13 22:03:42'),
(3, 1, 'On Contract', '2026-01-13 22:03:42', '2026-01-13 22:03:42'),
(4, 1, 'Internship', '2026-01-13 22:03:42', '2026-01-13 22:03:42'),
(5, 1, 'Trainee', '2026-01-13 22:03:42', '2026-01-13 22:03:42');

-- --------------------------------------------------------

--
-- Table structure for table `recruit_recommendation_statuses`
--

DROP TABLE IF EXISTS `recruit_recommendation_statuses`;
CREATE TABLE IF NOT EXISTS `recruit_recommendation_statuses` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_recommendation_statuses_added_by_foreign` (`added_by`),
  KEY `recruit_recommendation_statuses_last_updated_by_foreign` (`last_updated_by`),
  KEY `recruit_recommendation_statuses_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_salary_structures`
--

DROP TABLE IF EXISTS `recruit_salary_structures`;
CREATE TABLE IF NOT EXISTS `recruit_salary_structures` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `recruit_job_application_id` int UNSIGNED DEFAULT NULL,
  `recruit_job_offer_letter_id` int UNSIGNED DEFAULT NULL,
  `salary_json` text COLLATE utf8mb4_unicode_ci,
  `annual_salary` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `basic_salary` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `basic_value_type` enum('fixed','ctc_percent') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `fixed_allowance` double NOT NULL DEFAULT '0',
  `date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_salary_structures_company_id_foreign` (`company_id`),
  KEY `recruit_salary_structures_recruit_job_application_id_foreign` (`recruit_job_application_id`),
  KEY `recruit_salary_structures_recruit_job_offer_letter_id_foreign` (`recruit_job_offer_letter_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_selected_salary_components`
--

DROP TABLE IF EXISTS `recruit_selected_salary_components`;
CREATE TABLE IF NOT EXISTS `recruit_selected_salary_components` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `rss_id` int UNSIGNED DEFAULT NULL,
  `salary_component_id` int UNSIGNED DEFAULT NULL,
  `component_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `component_type` enum('earning','deduction') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `component_value` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value_type` enum('fixed','percent','basic_percent','variable') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'variable',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_selected_salary_components_company_id_foreign` (`company_id`),
  KEY `recruit_selected_salary_components_rss_id_foreign` (`rss_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruit_settings`
--

DROP TABLE IF EXISTS `recruit_settings`;
CREATE TABLE IF NOT EXISTS `recruit_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `about` longtext COLLATE utf8mb4_unicode_ci,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT 'bg-image',
  `background_image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `background_color` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mail_setting` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `form_settings` longtext COLLATE utf8mb4_unicode_ci,
  `legal_term` longtext COLLATE utf8mb4_unicode_ci,
  `logo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `favicon` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_website` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `career_site` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `offer_letter_reminder` int NOT NULL,
  `job_alert_status` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `application_restriction` int NOT NULL DEFAULT '180',
  `google_recaptcha_status` enum('active','deactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'deactive',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recruit_settings`
--

INSERT INTO `recruit_settings` (`id`, `company_id`, `about`, `type`, `background_image`, `background_color`, `mail_setting`, `form_settings`, `legal_term`, `logo`, `favicon`, `company_name`, `company_website`, `career_site`, `offer_letter_reminder`, `job_alert_status`, `created_at`, `updated_at`, `application_restriction`, `google_recaptcha_status`) VALUES
(1, 1, '<h5>Dummy Company</h5><p>A leader in innovative solutions</p><h5>About Us</h5><p>Dummy Company was founded in 2020 with a mission to provide innovative solutions for a better tomorrow. We have a team of experts in various fields who work together to bring cutting-edge products and services to market. Our focus on quality and customer satisfaction has made us a trusted name in the industry.</p><h5>Our Products and Services</h5><ul><li>Product 1: A revolutionary new technology that improves efficiency and productivity</li><li>Product 2: A user-friendly platform that simplifies complex processes</li><li>Service 1: Customized consulting services to help businesses stay ahead of the curve</li><li>Service 2: Training and support to ensure the successful adoption of our products</li></ul><h5>Our Team</h5><p>Dummy Company is powered by a talented and dedicated team of professionals. Our team members bring a diverse set of skills and experiences to the table, allowing us to tackle complex challenges and deliver solutions that truly make a difference. We are committed to fostering a positive and collaborative work environment where everyone has the opportunity to grow and succeed.</p>', 'bg-image', NULL, NULL, '{\"1\":{\"id\":1,\"name\":\"applied\",\"status\":true},\"2\":{\"id\":2,\"name\":\"phone screen\",\"status\":true},\"3\":{\"id\":3,\"name\":\"interview\",\"status\":true},\"4\":{\"id\":4,\"name\":\"hired\",\"status\":true},\"5\":{\"id\":5,\"name\":\"rejected\",\"status\":true}}', '{\"1\":{\"id\":1,\"name\":\"email\",\"slug\":\"Email\",\"status\":true},\"2\":{\"id\":2,\"name\":\"phone\",\"slug\":\"Phone\",\"status\":false},\"3\":{\"id\":3,\"name\":\"gender\",\"slug\":\"Gender\",\"status\":true},\"4\":{\"id\":4,\"name\":\"total_experience\",\"slug\":\"Total Experience\",\"status\":true},\"5\":{\"id\":5,\"name\":\"current_location\",\"slug\":\"Current location\",\"status\":true},\"6\":{\"id\":6,\"name\":\"current_ctc\",\"slug\":\"Current Ctc\",\"status\":true},\"7\":{\"id\":7,\"name\":\"expected_ctc\",\"slug\":\"Expected Ctc\",\"status\":true},\"8\":{\"id\":8,\"name\":\"notice_period\",\"slug\":\"Notice Period\",\"status\":true},\"9\":{\"id\":9,\"name\":\"application_source\",\"slug\":\"Source\",\"status\":true},\"10\":{\"id\":10,\"name\":\"status\",\"slug\":\"Status\",\"status\":false},\"11\":{\"id\":11,\"name\":\"cover_letter\",\"slug\":\"Cover letter\",\"status\":true}}', '<p>If any provision of these Terms and Conditions is held to be invalid or unenforceable, the provision shall be removed (or interpreted, if possible, in a manner as to be enforceable), and the remaining provisions shall be enforced. Headings are for reference purposes only and in no way define, limit, construe or describe the scope or extent of such section. Our failure to act with respect to a breach by you or others does not waive our right to act with respect to subsequent or similar breaches. These Terms and Conditions set forth the entire understanding and agreement between us with respect to the subject matter contained herein and supersede any other agreement, proposals and communications, written or oral, between our representatives and you with respect to the subject matter hereof, including any terms and conditions on any of customer\'s documents or purchase orders.</p><p>No Joint Venture, No Derogation of Rights. You agree that no joint venture, partnership, employment, or agency relationship exists between you and us as a result of these Terms and Conditions or your use of the Site. Our performance of these Terms and Conditions is subject to existing laws and legal process, and nothing contained herein is in derogation of our right to comply with governmental, court and law enforcement requests or requirements relating to your use of the Site or information provided to or gathered by us with respect to such use.</p>', NULL, NULL, 'NL', 'https://wolinet.com', 'yes', 0, 'yes', '2026-01-13 22:03:41', '2026-01-15 05:18:50', 180, 'deactive');

-- --------------------------------------------------------

--
-- Table structure for table `recruit_skills`
--

DROP TABLE IF EXISTS `recruit_skills`;
CREATE TABLE IF NOT EXISTS `recruit_skills` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_skills_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recruit_skills`
--

INSERT INTO `recruit_skills` (`id`, `company_id`, `name`, `created_at`, `updated_at`) VALUES
(1, 1, 'English', '2026-01-14 13:31:42', '2026-01-14 13:31:42');

-- --------------------------------------------------------

--
-- Table structure for table `recruit_work_experiences`
--

DROP TABLE IF EXISTS `recruit_work_experiences`;
CREATE TABLE IF NOT EXISTS `recruit_work_experiences` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `work_experience` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recruit_work_experiences_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recruit_work_experiences`
--

INSERT INTO `recruit_work_experiences` (`id`, `company_id`, `work_experience`, `created_at`, `updated_at`) VALUES
(1, 1, 'fresher', '2026-01-13 22:03:42', '2026-01-13 22:03:42'),
(2, 1, '0-1 years', '2026-01-13 22:03:42', '2026-01-13 22:03:42'),
(3, 1, '1-3 years', '2026-01-13 22:03:42', '2026-01-13 22:03:42'),
(4, 1, '3-5 years', '2026-01-13 22:03:42', '2026-01-13 22:03:42'),
(5, 1, '5+ years', '2026-01-13 22:03:42', '2026-01-13 22:03:42');

-- --------------------------------------------------------

--
-- Table structure for table `removal_requests`
--

DROP TABLE IF EXISTS `removal_requests`;
CREATE TABLE IF NOT EXISTS `removal_requests` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `status` enum('pending','approved','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `removal_requests_company_id_foreign` (`company_id`),
  KEY `removal_requests_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `removal_requests_lead`
--

DROP TABLE IF EXISTS `removal_requests_lead`;
CREATE TABLE IF NOT EXISTS `removal_requests_lead` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lead_id` int UNSIGNED DEFAULT NULL,
  `status` enum('pending','approved','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `removal_requests_lead_company_id_foreign` (`company_id`),
  KEY `removal_requests_lead_lead_id_foreign` (`lead_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rest_api_application_settings`
--

DROP TABLE IF EXISTS `rest_api_application_settings`;
CREATE TABLE IF NOT EXISTS `rest_api_application_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `app_key` int NOT NULL,
  `app_secret` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `authorized_employee_id` int UNSIGNED DEFAULT NULL,
  `status` enum('enabled','disabled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'enabled',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rest_api_application_settings_app_key_unique` (`app_key`),
  KEY `rest_api_application_settings_authorized_employee_id_foreign` (`authorized_employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rest_api_settings`
--

DROP TABLE IF EXISTS `rest_api_settings`;
CREATE TABLE IF NOT EXISTS `rest_api_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `purchase_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supported_until` timestamp NULL DEFAULT NULL,
  `purchased_on` timestamp NULL DEFAULT NULL,
  `license_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notify_update` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `fcm_key` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `rest_api_settings_added_by_foreign` (`added_by`),
  KEY `rest_api_settings_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rest_api_settings`
--

INSERT INTO `rest_api_settings` (`id`, `purchase_code`, `supported_until`, `purchased_on`, `license_type`, `notify_update`, `created_at`, `updated_at`, `fcm_key`, `added_by`, `last_updated_by`) VALUES
(1, '43567890-[-]=fdgfrhtyjukil;', NULL, NULL, NULL, 1, '2026-01-13 20:37:12', '2026-01-14 06:12:57', 'BHXADfs6MI0IIHiSI3c2v9bAtBrDNHlMRP1qluUF1ayNlcsfe9rfpWpvqdDF3kgLM_e95B5GHzONcqU-eCJx5u0', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
CREATE TABLE IF NOT EXISTS `roles` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_company_id_unique` (`name`,`company_id`),
  KEY `roles_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `company_id`, `name`, `display_name`, `description`, `created_at`, `updated_at`) VALUES
(1, 1, 'admin', 'App Administrator', 'Admin is allowed to manage everything of the app.', '2026-01-13 19:47:01', '2026-01-13 19:47:01'),
(2, 1, 'employee', 'Employee', 'Employee can see tasks and projects assigned to him.', '2026-01-13 19:47:01', '2026-01-13 19:47:01'),
(3, 1, 'client', 'Client', 'Client can see own tasks and projects.', '2026-01-13 19:47:01', '2026-01-13 19:47:01'),
(4, 1, 'jobroles', 'jobroles', NULL, '2026-01-14 14:17:08', '2026-01-14 14:17:08');

-- --------------------------------------------------------

--
-- Table structure for table `role_user`
--

DROP TABLE IF EXISTS `role_user`;
CREATE TABLE IF NOT EXISTS `role_user` (
  `user_id` int UNSIGNED NOT NULL,
  `role_id` int UNSIGNED NOT NULL,
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `role_user_role_id_foreign` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_user`
--

INSERT INTO `role_user` (`user_id`, `role_id`) VALUES
(1, 1),
(1, 2),
(2, 3);

-- --------------------------------------------------------

--
-- Table structure for table `rotation_automate_log`
--

DROP TABLE IF EXISTS `rotation_automate_log`;
CREATE TABLE IF NOT EXISTS `rotation_automate_log` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `employee_shift_rotation_id` int UNSIGNED DEFAULT NULL,
  `employee_shift_id` bigint UNSIGNED DEFAULT NULL,
  `sequence` int DEFAULT NULL,
  `cron_run_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `rotation_automate_log_company_id_foreign` (`company_id`),
  KEY `rotation_automate_log_employee_shift_rotation_id_foreign` (`employee_shift_rotation_id`),
  KEY `rotation_automate_log_employee_shift_id_foreign` (`employee_shift_id`),
  KEY `employee_shift_schedules_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `salary_components`
--

DROP TABLE IF EXISTS `salary_components`;
CREATE TABLE IF NOT EXISTS `salary_components` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `component_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `component_type` enum('earning','deduction') COLLATE utf8mb4_unicode_ci NOT NULL,
  `component_value` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value_type` enum('fixed','percent','basic_percent','variable') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `weekly_value` double NOT NULL DEFAULT '0',
  `biweekly_value` double NOT NULL DEFAULT '0',
  `semimonthly_value` double NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `salary_components_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `salary_groups`
--

DROP TABLE IF EXISTS `salary_groups`;
CREATE TABLE IF NOT EXISTS `salary_groups` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `group_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `salary_groups_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `salary_group_components`
--

DROP TABLE IF EXISTS `salary_group_components`;
CREATE TABLE IF NOT EXISTS `salary_group_components` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `salary_group_id` bigint UNSIGNED NOT NULL,
  `salary_component_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `salary_group_components_salary_group_id_foreign` (`salary_group_id`),
  KEY `salary_group_components_salary_component_id_foreign` (`salary_component_id`),
  KEY `salary_group_components_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `salary_payment_methods`
--

DROP TABLE IF EXISTS `salary_payment_methods`;
CREATE TABLE IF NOT EXISTS `salary_payment_methods` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `payment_method` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `default` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `salary_payment_methods_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `salary_payment_methods`
--

INSERT INTO `salary_payment_methods` (`id`, `company_id`, `payment_method`, `default`, `created_at`, `updated_at`) VALUES
(1, 1, 'Bank Transfer', 1, '2026-01-14 06:02:04', '2026-01-14 06:02:04'),
(2, 1, 'Cash', 0, '2026-01-14 06:02:04', '2026-01-14 06:02:04'),
(3, 1, 'Cheque', 0, '2026-01-14 06:02:04', '2026-01-14 06:02:04'),
(4, 1, 'PayPal', 0, '2026-01-14 06:02:04', '2026-01-14 06:02:04');

-- --------------------------------------------------------

--
-- Table structure for table `salary_slips`
--

DROP TABLE IF EXISTS `salary_slips`;
CREATE TABLE IF NOT EXISTS `salary_slips` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `currency_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `salary_group_id` bigint UNSIGNED DEFAULT NULL,
  `basic_salary` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `net_salary` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `month` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `year` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `paid_on` date DEFAULT NULL,
  `status` enum('generated','review','locked','paid') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'generated',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `salary_json` text COLLATE utf8mb4_unicode_ci,
  `extra_json` text COLLATE utf8mb4_unicode_ci,
  `expense_claims` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `pay_days` int NOT NULL,
  `salary_payment_method_id` bigint UNSIGNED DEFAULT NULL,
  `tds` double(16,2) NOT NULL,
  `monthly_salary` double(16,2) NOT NULL,
  `gross_salary` double(16,2) NOT NULL,
  `total_deductions` double(16,2) NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `salary_from` datetime DEFAULT NULL,
  `salary_to` datetime DEFAULT NULL,
  `payroll_cycle_id` bigint UNSIGNED DEFAULT NULL,
  `fixed_allowance` double NOT NULL DEFAULT '0',
  `expenses_created` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `salary_slips_user_id_foreign` (`user_id`),
  KEY `salary_slips_salary_group_id_foreign` (`salary_group_id`),
  KEY `salary_slips_salary_payment_method_id_foreign` (`salary_payment_method_id`),
  KEY `salary_slips_added_by_foreign` (`added_by`),
  KEY `salary_slips_last_updated_by_foreign` (`last_updated_by`),
  KEY `salary_slips_company_id_foreign` (`company_id`),
  KEY `salary_slips_payroll_cycle_id_foreign` (`payroll_cycle_id`),
  KEY `salary_slips_currency_id_foreign` (`currency_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `salary_tds`
--

DROP TABLE IF EXISTS `salary_tds`;
CREATE TABLE IF NOT EXISTS `salary_tds` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `salary_from` double(16,2) NOT NULL,
  `salary_to` double(16,2) NOT NULL,
  `salary_percent` double(5,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `salary_tds_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `service_bookings`
--

DROP TABLE IF EXISTS `service_bookings`;
CREATE TABLE IF NOT EXISTS `service_bookings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `product_id` int UNSIGNED NOT NULL,
  `booking_reference` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `booking_date` date NOT NULL,
  `booking_time` time DEFAULT NULL,
  `status` enum('pending','confirmed','completed','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `total_amount` decimal(10,2) NOT NULL,
  `payment_status` enum('pending','paid','failed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `payment_method` enum('pesapal','offline') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_reference` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_notes` text COLLATE utf8mb4_unicode_ci,
  `admin_notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `service_bookings_booking_reference_unique` (`booking_reference`),
  KEY `service_bookings_product_id_foreign` (`product_id`),
  KEY `service_bookings_user_id_status_index` (`user_id`,`status`),
  KEY `service_bookings_booking_reference_index` (`booking_reference`),
  KEY `service_bookings_payment_status_index` (`payment_status`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `service_bookings`
--

INSERT INTO `service_bookings` (`id`, `user_id`, `product_id`, `booking_reference`, `booking_date`, `booking_time`, `status`, `total_amount`, `payment_status`, `payment_method`, `payment_reference`, `customer_notes`, `admin_notes`, `created_at`, `updated_at`) VALUES
(1, 2, 4, 'BK-6968CACE755FC', '2026-01-15', '14:09:00', 'pending', 150000.00, 'pending', NULL, NULL, 'jhytdhh', NULL, '2026-01-15 08:09:02', '2026-01-15 08:09:02');

-- --------------------------------------------------------

--
-- Table structure for table `service_payments`
--

DROP TABLE IF EXISTS `service_payments`;
CREATE TABLE IF NOT EXISTS `service_payments` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `booking_id` bigint UNSIGNED NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transaction_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pesapal_tracking_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pesapal_merchant_reference` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('pending','success','failed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `payment_data` json DEFAULT NULL,
  `proof_of_payment` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `verified_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `service_payments_verified_by_foreign` (`verified_by`),
  KEY `service_payments_booking_id_index` (`booking_id`),
  KEY `service_payments_transaction_id_index` (`transaction_id`),
  KEY `service_payments_pesapal_tracking_id_index` (`pesapal_tracking_id`),
  KEY `service_payments_status_index` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shift_rotation_sequences`
--

DROP TABLE IF EXISTS `shift_rotation_sequences`;
CREATE TABLE IF NOT EXISTS `shift_rotation_sequences` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `employee_shift_rotation_id` int UNSIGNED DEFAULT NULL,
  `employee_shift_id` bigint UNSIGNED DEFAULT NULL,
  `sequence` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `shift_rotation_sequences_employee_shift_rotation_id_foreign` (`employee_shift_rotation_id`),
  KEY `shift_rotation_sequences_employee_shift_id_foreign` (`employee_shift_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `skills`
--

DROP TABLE IF EXISTS `skills`;
CREATE TABLE IF NOT EXISTS `skills` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `skills_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `slack_settings`
--

DROP TABLE IF EXISTS `slack_settings`;
CREATE TABLE IF NOT EXISTS `slack_settings` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `slack_webhook` text COLLATE utf8mb4_unicode_ci,
  `slack_logo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `slack_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `slack_settings`
--

INSERT INTO `slack_settings` (`id`, `company_id`, `slack_webhook`, `slack_logo`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, NULL, 'inactive', '2026-01-13 19:47:02', '2026-01-13 19:47:02');

-- --------------------------------------------------------

--
-- Table structure for table `sms_notification_settings`
--

DROP TABLE IF EXISTS `sms_notification_settings`;
CREATE TABLE IF NOT EXISTS `sms_notification_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `setting_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `send_sms` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `msg91_flow_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sms_notification_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sms_notification_settings`
--

INSERT INTO `sms_notification_settings` (`id`, `company_id`, `setting_name`, `slug`, `send_sms`, `msg91_flow_id`, `created_at`, `updated_at`) VALUES
(1, 1, 'Attendance Reminder', 'attendance-reminder', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(2, 1, 'Follow Up Reminder', 'follow-up-reminder', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(3, 1, 'Auto Task Reminder', 'auto-task-reminder', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(4, 1, 'Contract Signed', 'contract-signed', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(5, 1, 'Estimate Declined', 'estimate-declined', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(6, 1, 'Event Invite', 'event-invite', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(7, 1, 'Event Reminder', 'event-reminder', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(8, 1, 'Recurring Expense Status Updated', 'recurring-expense-status-updated', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(9, 1, 'New File Uploaded to Project', 'new-file-uploaded-to-project', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(10, 1, 'Payment Received', 'payment-received', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(11, 1, 'Payment Reminder', 'payment-reminder', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(12, 1, 'Project Reminder', 'project-reminder', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(13, 1, 'Proposal Approved', 'proposal-approved', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(14, 1, 'Proposal Rejected', 'proposal-rejected', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(15, 1, 'Recurring Invoice Status Updated', 'recurring-invoice-status-updated', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(16, 1, 'Invoice Reminder', 'invoice-reminder', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(17, 1, 'New Expense/Added by Admin', 'new-expense-added-by-admin', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(18, 1, 'New Expense/Added by Member', 'new-expense-added-by-member', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(19, 1, 'Invoice Created', 'invoice-created', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(20, 1, 'Invoice Updated', 'invoice-updated', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(21, 1, 'Lead notification', 'lead-notification', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(22, 1, 'New Leave Application', 'new-leave-application', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(23, 1, 'New Leave Request', 'new-leave-request', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(24, 1, 'Leave Approved', 'leave-approved', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(25, 1, 'Leave Rejected', 'leave-rejected', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(26, 1, 'Leave Updated', 'leave-updated', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(27, 1, 'Multiple Leave Application', 'multiple-leave-application', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(28, 1, 'New Multiple Leave Application', 'new-multiple-leave-application', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(29, 1, 'New Task', 'new-task', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(30, 1, 'New Order', 'new-order', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(31, 1, 'Order Updated', 'order-updated', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(32, 1, 'New Payment', 'new-payment', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(33, 1, 'New Product Purchase', 'new-product-purchase', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(34, 1, 'New Project', 'new-project', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(35, 1, 'New Proposal', 'new-proposal', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(36, 1, 'New Recurring Invoice', 'new-recurring-invoice', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(37, 1, 'New Ticket Reply', 'new-ticket-reply', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(38, 1, 'New Ticket Request', 'new-ticket-request', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(39, 1, 'Task Updated', 'task-updated', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(40, 1, 'Task Completed Client', 'task-completed-client', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(41, 1, 'Task Completed', 'task-completed', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(42, 1, 'New Client Task', 'new-client-task', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(43, 1, 'Task Update Client', 'task-update-client', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(44, 1, 'New Notice Published', 'new-notice-published', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(45, 1, 'New Support Ticket Request', 'new-support-ticket-request', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(46, 1, 'Agent Ticket', 'agent-ticket', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(47, 1, 'Employee Assign to Project', 'employee-assign-to-project', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(48, 1, 'User Join Via Invitation', 'user-join-via-invitation', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(49, 1, 'Notice Updated', 'notice-updated', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(50, 1, 'Removal Request Admin Notification', 'removal-request-admin-notification', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(51, 1, 'Removal Request Approved', 'removal-request-approved', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(52, 1, 'Removal Request Reject', 'removal-request-reject', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(53, 1, 'Removal Request Approved Lead', 'removal-request-approved-lead', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(54, 1, 'Removal Request Reject Lead', 'removal-request-reject-lead', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(55, 1, 'Sub Task Assignee Added', 'sub-task-assignee-added', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(56, 1, 'Sub Task Completed', 'sub-task-completed', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(57, 1, 'Task Comment', 'task-comment', 'no', NULL, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(58, 1, 'Task Note', 'task-note', 'no', NULL, '2026-01-13 21:53:23', '2026-01-13 21:53:23'),
(59, 1, 'Task Reminder', 'task-reminder', 'no', NULL, '2026-01-13 21:53:23', '2026-01-13 21:53:23'),
(60, 1, ' User Registration/Added by Admin', 'user-registrationadded-by-admin', 'no', NULL, '2026-01-13 21:53:23', '2026-01-13 21:53:23'),
(61, 1, 'Two Factor Code', 'two-factor-code', 'no', NULL, '2026-01-13 21:53:23', '2026-01-13 21:53:23'),
(62, 1, 'Removal Request Reject User', 'removal-request-reject-user', 'no', NULL, '2026-01-13 21:53:23', '2026-01-13 21:53:23'),
(63, 1, 'Removal Request Approved User', 'removal-request-approved-user', 'no', NULL, '2026-01-13 21:53:23', '2026-01-13 21:53:23'),
(64, 1, 'Test Sms Notification', 'test-sms-notification', 'yes', NULL, '2026-01-13 21:53:23', '2026-01-13 21:53:23');

-- --------------------------------------------------------

--
-- Table structure for table `sms_settings`
--

DROP TABLE IF EXISTS `sms_settings`;
CREATE TABLE IF NOT EXISTS `sms_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `account_sid` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auth_token` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `from_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) NOT NULL,
  `whatapp_from_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `whatsapp_status` tinyint(1) NOT NULL,
  `nexmo_api_key` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nexmo_api_secret` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nexmo_from_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nexmo_status` tinyint(1) NOT NULL,
  `msg91_auth_key` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `msg91_from` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `msg91_status` tinyint(1) NOT NULL,
  `purchase_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supported_until` timestamp NULL DEFAULT NULL,
  `purchased_on` timestamp NULL DEFAULT NULL,
  `license_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notify_update` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `telegram_status` tinyint(1) NOT NULL DEFAULT '0',
  `telegram_bot_token` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telegram_bot_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sms_settings_added_by_foreign` (`added_by`),
  KEY `sms_settings_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sms_settings`
--

INSERT INTO `sms_settings` (`id`, `account_sid`, `auth_token`, `from_number`, `status`, `whatapp_from_number`, `whatsapp_status`, `nexmo_api_key`, `nexmo_api_secret`, `nexmo_from_number`, `nexmo_status`, `msg91_auth_key`, `msg91_from`, `msg91_status`, `purchase_code`, `supported_until`, `purchased_on`, `license_type`, `notify_update`, `created_at`, `updated_at`, `added_by`, `last_updated_by`, `telegram_status`, `telegram_bot_token`, `telegram_bot_name`) VALUES
(1, NULL, NULL, NULL, 0, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, 1, '2026-01-13 21:53:17', '2026-01-13 21:53:17', NULL, NULL, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `smtp_settings`
--

DROP TABLE IF EXISTS `smtp_settings`;
CREATE TABLE IF NOT EXISTS `smtp_settings` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `mail_driver` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'smtp',
  `mail_host` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'smtp.gmail.com',
  `mail_port` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '587',
  `mail_username` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'youremail@gmail.com',
  `mail_password` text COLLATE utf8mb4_unicode_ci,
  `mail_from_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'your name',
  `mail_from_email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'from@email.com',
  `mail_encryption` enum('ssl','tls','starttls') COLLATE utf8mb4_unicode_ci DEFAULT 'tls',
  `email_verified` tinyint(1) NOT NULL DEFAULT '0',
  `verified` tinyint(1) NOT NULL DEFAULT '0',
  `mail_connection` enum('sync','database') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sync',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `smtp_settings`
--

INSERT INTO `smtp_settings` (`id`, `mail_driver`, `mail_host`, `mail_port`, `mail_username`, `mail_password`, `mail_from_name`, `mail_from_email`, `mail_encryption`, `email_verified`, `verified`, `mail_connection`, `created_at`, `updated_at`) VALUES
(1, 'smtp', 'mail.wolinet.com', '465', 'nl@wolinet.com', 'eyJpdiI6ImUxbVhEZEMxbnNCQ3Z0cy82QmdwWUE9PSIsInZhbHVlIjoiNk5Uck4yUXVObUhaOFJDZktOMm40VmYvK2ZEZ29YS21yOGMwd1VYd0Z5cz0iLCJtYWMiOiJiZTc2YWU5MTA1MmEyNTE2MDhiNzliN2Y2OWY5ZDFhM2JmMDQ2OTU5MjBlN2I5OTVhOWE4ZmFjNzQyMTBlOTRhIiwidGFnIjoiIn0=', 'NL CONSULTANTS', 'nl@wolinet.com', 'ssl', 0, 1, 'database', '2026-01-13 19:46:49', '2026-01-13 20:27:11');

-- --------------------------------------------------------

--
-- Table structure for table `socials`
--

DROP TABLE IF EXISTS `socials`;
CREATE TABLE IF NOT EXISTS `socials` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED DEFAULT NULL,
  `social_id` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `social_service` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `social_auth_settings`
--

DROP TABLE IF EXISTS `social_auth_settings`;
CREATE TABLE IF NOT EXISTS `social_auth_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `facebook_client_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `facebook_secret_id` text COLLATE utf8mb4_unicode_ci,
  `facebook_status` enum('enable','disable') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'disable',
  `google_client_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `google_secret_id` text COLLATE utf8mb4_unicode_ci,
  `google_status` enum('enable','disable') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'disable',
  `twitter_client_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `twitter_secret_id` text COLLATE utf8mb4_unicode_ci,
  `twitter_status` enum('enable','disable') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'disable',
  `linkedin_client_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `linkedin_secret_id` text COLLATE utf8mb4_unicode_ci,
  `linkedin_status` enum('enable','disable') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'disable',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `social_auth_settings`
--

INSERT INTO `social_auth_settings` (`id`, `facebook_client_id`, `facebook_secret_id`, `facebook_status`, `google_client_id`, `google_secret_id`, `google_status`, `twitter_client_id`, `twitter_secret_id`, `twitter_status`, `linkedin_client_id`, `linkedin_secret_id`, `linkedin_status`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, 'disable', NULL, NULL, 'disable', NULL, NULL, 'disable', NULL, NULL, 'disable', '2026-01-13 19:46:49', '2026-01-13 19:46:49');

-- --------------------------------------------------------

--
-- Table structure for table `sticky_notes`
--

DROP TABLE IF EXISTS `sticky_notes`;
CREATE TABLE IF NOT EXISTS `sticky_notes` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `note_text` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `colour` enum('blue','yellow','red','gray','purple','green') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'blue',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sticky_notes_company_id_foreign` (`company_id`),
  KEY `sticky_notes_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subscriptions`
--

DROP TABLE IF EXISTS `subscriptions`;
CREATE TABLE IF NOT EXISTS `subscriptions` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stripe_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stripe_status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stripe_price` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `trial_ends_at` timestamp NULL DEFAULT NULL,
  `ends_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `subscriptions_stripe_id_unique` (`stripe_id`),
  KEY `subscriptions_company_id_foreign` (`company_id`),
  KEY `subscriptions_user_id_stripe_status_index` (`user_id`,`stripe_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subscription_items`
--

DROP TABLE IF EXISTS `subscription_items`;
CREATE TABLE IF NOT EXISTS `subscription_items` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `subscription_id` bigint UNSIGNED NOT NULL,
  `stripe_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stripe_product` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stripe_price` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `subscription_items_subscription_id_stripe_price_unique` (`subscription_id`,`stripe_price`),
  UNIQUE KEY `subscription_items_stripe_id_unique` (`stripe_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sub_tasks`
--

DROP TABLE IF EXISTS `sub_tasks`;
CREATE TABLE IF NOT EXISTS `sub_tasks` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `task_id` int UNSIGNED NOT NULL,
  `title` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `due_date` datetime DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `status` enum('incomplete','complete') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'incomplete',
  `assigned_to` int UNSIGNED DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sub_tasks_task_id_foreign` (`task_id`),
  KEY `sub_tasks_assigned_to_foreign` (`assigned_to`),
  KEY `sub_tasks_added_by_foreign` (`added_by`),
  KEY `sub_tasks_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sub_task_files`
--

DROP TABLE IF EXISTS `sub_task_files`;
CREATE TABLE IF NOT EXISTS `sub_task_files` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED DEFAULT NULL,
  `sub_task_id` int UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `google_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dropbox_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sub_task_files_user_id_foreign` (`user_id`),
  KEY `sub_task_files_sub_task_id_foreign` (`sub_task_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `taskboard_columns`
--

DROP TABLE IF EXISTS `taskboard_columns`;
CREATE TABLE IF NOT EXISTS `taskboard_columns` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `column_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `label_color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `priority` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `taskboard_columns_column_name_company_id_unique` (`column_name`,`company_id`),
  KEY `taskboard_columns_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `taskboard_columns`
--

INSERT INTO `taskboard_columns` (`id`, `company_id`, `column_name`, `slug`, `label_color`, `priority`, `created_at`, `updated_at`) VALUES
(1, 1, 'Incomplete', 'incomplete', '#d21010', 1, NULL, NULL),
(2, 1, 'To Do', 'to_do', '#f5c308', 2, NULL, NULL),
(3, 1, 'Doing', 'doing', '#00b5ff', 3, NULL, NULL),
(4, 1, 'Completed', 'completed', '#679c0d', 4, NULL, NULL),
(5, 1, 'Waiting Approval', 'waiting_approval', '#000', 5, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

DROP TABLE IF EXISTS `tasks`;
CREATE TABLE IF NOT EXISTS `tasks` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `task_short_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_id` int UNSIGNED DEFAULT NULL,
  `heading` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `due_date` datetime DEFAULT NULL,
  `start_date` datetime DEFAULT NULL,
  `project_id` int UNSIGNED DEFAULT NULL,
  `task_category_id` int UNSIGNED DEFAULT NULL,
  `priority` enum('low','medium','high') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'medium',
  `status` enum('incomplete','completed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'incomplete',
  `board_column_id` int UNSIGNED DEFAULT '1',
  `column_priority` int NOT NULL,
  `completed_on` datetime DEFAULT NULL,
  `created_by` int UNSIGNED DEFAULT NULL,
  `recurring_task_id` int UNSIGNED DEFAULT NULL,
  `dependent_task_id` int UNSIGNED DEFAULT NULL,
  `milestone_id` int UNSIGNED DEFAULT NULL,
  `is_private` tinyint(1) NOT NULL DEFAULT '0',
  `billable` tinyint(1) NOT NULL DEFAULT '1',
  `estimate_hours` int NOT NULL,
  `estimate_minutes` int NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `hash` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `repeat` tinyint(1) NOT NULL DEFAULT '0',
  `repeat_complete` tinyint(1) NOT NULL DEFAULT '0',
  `repeat_count` int DEFAULT NULL,
  `repeat_type` enum('day','week','month','year') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'day',
  `repeat_cycles` int DEFAULT NULL,
  `event_id` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `approval_send` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `tasks_company_id_foreign` (`company_id`),
  KEY `tasks_due_date_index` (`due_date`),
  KEY `tasks_project_id_foreign` (`project_id`),
  KEY `tasks_task_category_id_foreign` (`task_category_id`),
  KEY `tasks_board_column_id_foreign` (`board_column_id`),
  KEY `tasks_created_by_foreign` (`created_by`),
  KEY `tasks_recurring_task_id_foreign` (`recurring_task_id`),
  KEY `tasks_dependent_task_id_foreign` (`dependent_task_id`),
  KEY `tasks_milestone_id_foreign` (`milestone_id`),
  KEY `tasks_added_by_foreign` (`added_by`),
  KEY `tasks_last_updated_by_foreign` (`last_updated_by`),
  KEY `tasks_deleted_at_index` (`deleted_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_category`
--

DROP TABLE IF EXISTS `task_category`;
CREATE TABLE IF NOT EXISTS `task_category` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `category_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `task_category_company_id_foreign` (`company_id`),
  KEY `task_category_added_by_foreign` (`added_by`),
  KEY `task_category_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_comments`
--

DROP TABLE IF EXISTS `task_comments`;
CREATE TABLE IF NOT EXISTS `task_comments` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `comment` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `task_id` int UNSIGNED NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `task_comments_user_id_foreign` (`user_id`),
  KEY `task_comments_task_id_foreign` (`task_id`),
  KEY `task_comments_added_by_foreign` (`added_by`),
  KEY `task_comments_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_comment_emoji`
--

DROP TABLE IF EXISTS `task_comment_emoji`;
CREATE TABLE IF NOT EXISTS `task_comment_emoji` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED DEFAULT NULL,
  `comment_id` int UNSIGNED DEFAULT NULL,
  `emoji_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `task_comment_emoji_user_id_foreign` (`user_id`),
  KEY `task_comment_emoji_comment_id_foreign` (`comment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_files`
--

DROP TABLE IF EXISTS `task_files`;
CREATE TABLE IF NOT EXISTS `task_files` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `task_id` int UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `google_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dropbox_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `task_files_user_id_foreign` (`user_id`),
  KEY `task_files_task_id_foreign` (`task_id`),
  KEY `task_files_added_by_foreign` (`added_by`),
  KEY `task_files_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_history`
--

DROP TABLE IF EXISTS `task_history`;
CREATE TABLE IF NOT EXISTS `task_history` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `task_id` int UNSIGNED NOT NULL,
  `sub_task_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `details` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `board_column_id` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `task_history_task_id_foreign` (`task_id`),
  KEY `task_history_sub_task_id_foreign` (`sub_task_id`),
  KEY `task_history_user_id_foreign` (`user_id`),
  KEY `task_history_board_column_id_foreign` (`board_column_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_labels`
--

DROP TABLE IF EXISTS `task_labels`;
CREATE TABLE IF NOT EXISTS `task_labels` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `label_id` int UNSIGNED NOT NULL,
  `task_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `task_labels_label_id_foreign` (`label_id`),
  KEY `task_tags_task_id_foreign` (`task_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_label_list`
--

DROP TABLE IF EXISTS `task_label_list`;
CREATE TABLE IF NOT EXISTS `task_label_list` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `project_id` int UNSIGNED DEFAULT NULL,
  `label_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `color` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `task_label_list_company_id_foreign` (`company_id`),
  KEY `task_label_list_project_id_foreign` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_notes`
--

DROP TABLE IF EXISTS `task_notes`;
CREATE TABLE IF NOT EXISTS `task_notes` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `task_id` int UNSIGNED NOT NULL,
  `user_id` int DEFAULT NULL,
  `note` longtext COLLATE utf8mb4_unicode_ci,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `task_notes_task_id_foreign` (`task_id`),
  KEY `task_notes_added_by_foreign` (`added_by`),
  KEY `task_notes_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_settings`
--

DROP TABLE IF EXISTS `task_settings`;
CREATE TABLE IF NOT EXISTS `task_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `task_category` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `project` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `start_date` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `due_date` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `assigned_to` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `assigned_by` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `description` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `label` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `status` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `priority` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `make_private` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `time_estimate` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `hours_logged` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `custom_fields` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `copy_task_link` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `files` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `sub_task` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `comments` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `time_logs` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `notes` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `history` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `project_required` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  PRIMARY KEY (`id`),
  KEY `task_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `task_settings`
--

INSERT INTO `task_settings` (`id`, `company_id`, `task_category`, `project`, `start_date`, `due_date`, `assigned_to`, `assigned_by`, `description`, `label`, `status`, `priority`, `make_private`, `time_estimate`, `hours_logged`, `custom_fields`, `copy_task_link`, `files`, `sub_task`, `comments`, `time_logs`, `notes`, `history`, `created_at`, `updated_at`, `project_required`) VALUES
(1, 1, 'yes', 'yes', 'yes', 'yes', 'yes', 'yes', 'yes', 'yes', 'yes', 'yes', 'yes', 'yes', 'yes', 'yes', 'yes', 'yes', 'yes', 'yes', 'yes', 'yes', 'yes', '2026-01-13 19:47:02', '2026-01-13 19:47:02', 'no');

-- --------------------------------------------------------

--
-- Table structure for table `task_users`
--

DROP TABLE IF EXISTS `task_users`;
CREATE TABLE IF NOT EXISTS `task_users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `task_id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `task_users_task_id_foreign` (`task_id`),
  KEY `task_users_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `taxes`
--

DROP TABLE IF EXISTS `taxes`;
CREATE TABLE IF NOT EXISTS `taxes` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `tax_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rate_percent` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `taxes_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `teams`
--

DROP TABLE IF EXISTS `teams`;
CREATE TABLE IF NOT EXISTS `teams` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `team_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` int UNSIGNED DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `teams_company_id_foreign` (`company_id`),
  KEY `teams_added_by_foreign` (`added_by`),
  KEY `teams_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `teams`
--

INSERT INTO `teams` (`id`, `company_id`, `team_name`, `parent_id`, `added_by`, `last_updated_by`, `created_at`, `updated_at`) VALUES
(1, 1, 'ICT', NULL, NULL, NULL, '2026-01-14 13:22:19', '2026-01-14 13:22:19');

-- --------------------------------------------------------

--
-- Table structure for table `theme_settings`
--

DROP TABLE IF EXISTS `theme_settings`;
CREATE TABLE IF NOT EXISTS `theme_settings` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `panel` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `header_color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sidebar_color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sidebar_text_color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `link_color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#ffffff',
  `user_css` longtext COLLATE utf8mb4_unicode_ci,
  `sidebar_theme` enum('dark','light') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'dark',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `theme_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `theme_settings`
--

INSERT INTO `theme_settings` (`id`, `company_id`, `panel`, `header_color`, `sidebar_color`, `sidebar_text_color`, `link_color`, `user_css`, `sidebar_theme`, `created_at`, `updated_at`) VALUES
(1, 1, 'admin', '#C72027', '#171F29', '#99A5B5', '#1B3F95', NULL, 'dark', NULL, '2026-01-14 20:13:34'),
(2, 1, 'project_admin', '#C72027', '#171F29', '#99A5B5', '#1B3F95', NULL, 'dark', NULL, '2026-01-14 20:13:34'),
(3, 1, 'employee', '#C72027', '#171F29', '#99A5B5', '#1B3F95', NULL, 'dark', NULL, '2026-01-14 20:13:34'),
(4, 1, 'client', '#C72027', '#171F29', '#99A5B5', '#1B3F95', NULL, 'dark', NULL, '2026-01-14 20:13:34');

-- --------------------------------------------------------

--
-- Table structure for table `tickets`
--

DROP TABLE IF EXISTS `tickets`;
CREATE TABLE IF NOT EXISTS `tickets` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `ticket_number` bigint DEFAULT NULL,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `subject` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('open','pending','resolved','closed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `priority` enum('low','medium','high','urgent') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'medium',
  `agent_id` int UNSIGNED DEFAULT NULL,
  `channel_id` int UNSIGNED DEFAULT NULL,
  `type_id` int UNSIGNED DEFAULT NULL,
  `group_id` int UNSIGNED DEFAULT NULL,
  `project_id` int UNSIGNED DEFAULT NULL,
  `close_date` date DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `mobile` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country_id` int UNSIGNED DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tickets_company_id_foreign` (`company_id`),
  KEY `tickets_user_id_foreign` (`user_id`),
  KEY `tickets_agent_id_foreign` (`agent_id`),
  KEY `tickets_channel_id_foreign` (`channel_id`),
  KEY `tickets_type_id_foreign` (`type_id`),
  KEY `tickets_country_id_foreign` (`country_id`),
  KEY `tickets_added_by_foreign` (`added_by`),
  KEY `tickets_last_updated_by_foreign` (`last_updated_by`),
  KEY `tickets_updated_at_index` (`updated_at`),
  KEY `tickets_group_id_foreign` (`group_id`),
  KEY `tickets_project_id_foreign` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_activities`
--

DROP TABLE IF EXISTS `ticket_activities`;
CREATE TABLE IF NOT EXISTS `ticket_activities` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `ticket_id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `assigned_to` int UNSIGNED DEFAULT NULL,
  `channel_id` int UNSIGNED DEFAULT NULL,
  `group_id` int UNSIGNED DEFAULT NULL,
  `type_id` int UNSIGNED DEFAULT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `priority` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'medium',
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'create',
  `content` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ticket_activities_ticket_id_foreign` (`ticket_id`),
  KEY `ticket_activities_user_id_foreign` (`user_id`),
  KEY `ticket_activities_assigned_to_foreign` (`assigned_to`),
  KEY `ticket_activities_channel_id_foreign` (`channel_id`),
  KEY `ticket_activities_group_id_foreign` (`group_id`),
  KEY `ticket_activities_type_id_foreign` (`type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_agent_groups`
--

DROP TABLE IF EXISTS `ticket_agent_groups`;
CREATE TABLE IF NOT EXISTS `ticket_agent_groups` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `agent_id` int UNSIGNED NOT NULL,
  `group_id` int UNSIGNED DEFAULT NULL,
  `status` enum('enabled','disabled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'enabled',
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ticket_agent_groups_company_id_foreign` (`company_id`),
  KEY `ticket_agent_groups_agent_id_foreign` (`agent_id`),
  KEY `ticket_agent_groups_group_id_foreign` (`group_id`),
  KEY `ticket_agent_groups_added_by_foreign` (`added_by`),
  KEY `ticket_agent_groups_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_channels`
--

DROP TABLE IF EXISTS `ticket_channels`;
CREATE TABLE IF NOT EXISTS `ticket_channels` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `channel_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ticket_channels_channel_name_company_id_unique` (`channel_name`,`company_id`),
  KEY `ticket_channels_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ticket_channels`
--

INSERT INTO `ticket_channels` (`id`, `company_id`, `channel_name`, `created_at`, `updated_at`) VALUES
(1, 1, 'Email', NULL, NULL),
(2, 1, 'Phone', NULL, NULL),
(3, 1, 'Twitter', NULL, NULL),
(4, 1, 'Facebook', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ticket_custom_forms`
--

DROP TABLE IF EXISTS `ticket_custom_forms`;
CREATE TABLE IF NOT EXISTS `ticket_custom_forms` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `custom_fields_id` int UNSIGNED DEFAULT NULL,
  `field_display_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `field_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `field_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'text',
  `field_order` int NOT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `required` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ticket_custom_forms_company_id_foreign` (`company_id`),
  KEY `ticket_custom_forms_custom_fields_id_foreign` (`custom_fields_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ticket_custom_forms`
--

INSERT INTO `ticket_custom_forms` (`id`, `company_id`, `custom_fields_id`, `field_display_name`, `field_name`, `field_type`, `field_order`, `status`, `required`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, 'Name', 'name', 'text', 1, 'active', 0, '2026-01-13 19:47:02', '2026-01-13 19:47:02'),
(2, 1, NULL, 'Email', 'email', 'text', 2, 'active', 0, '2026-01-13 19:47:02', '2026-01-13 19:47:02'),
(3, 1, NULL, 'Ticket Subject', 'ticket_subject', 'text', 3, 'active', 0, '2026-01-13 19:47:02', '2026-01-13 19:47:02'),
(4, 1, NULL, 'Ticket Description', 'ticket_description', 'textarea', 4, 'active', 0, '2026-01-13 19:47:02', '2026-01-13 19:47:02'),
(5, 1, NULL, 'Type', 'type', 'select', 5, 'active', 0, '2026-01-13 19:47:02', '2026-01-13 19:47:02'),
(6, 1, NULL, 'Priority', 'priority', 'select', 6, 'active', 0, '2026-01-13 19:47:02', '2026-01-13 19:47:02'),
(7, 1, NULL, 'Assign Group', 'assign_group', 'select', 7, 'active', 0, '2026-01-13 19:47:02', '2026-01-13 19:47:02');

-- --------------------------------------------------------

--
-- Table structure for table `ticket_email_settings`
--

DROP TABLE IF EXISTS `ticket_email_settings`;
CREATE TABLE IF NOT EXISTS `ticket_email_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `mail_username` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mail_password` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mail_from_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mail_from_email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `imap_host` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `imap_port` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `imap_encryption` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) NOT NULL,
  `verified` tinyint(1) NOT NULL,
  `sync_interval` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ticket_email_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ticket_email_settings`
--

INSERT INTO `ticket_email_settings` (`id`, `company_id`, `mail_username`, `mail_password`, `mail_from_name`, `mail_from_email`, `imap_host`, `imap_port`, `imap_encryption`, `status`, `verified`, `sync_interval`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 1, '2026-01-13 19:47:03', '2026-01-13 19:47:03');

-- --------------------------------------------------------

--
-- Table structure for table `ticket_files`
--

DROP TABLE IF EXISTS `ticket_files`;
CREATE TABLE IF NOT EXISTS `ticket_files` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `ticket_reply_id` int UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `google_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dropbox_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ticket_files_user_id_foreign` (`user_id`),
  KEY `ticket_files_ticket_reply_id_foreign` (`ticket_reply_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_groups`
--

DROP TABLE IF EXISTS `ticket_groups`;
CREATE TABLE IF NOT EXISTS `ticket_groups` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `group_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ticket_groups_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_replies`
--

DROP TABLE IF EXISTS `ticket_replies`;
CREATE TABLE IF NOT EXISTS `ticket_replies` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `ticket_id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `message` mediumtext COLLATE utf8mb4_unicode_ci,
  `type` enum('reply','note') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'reply',
  `is_description` tinyint(1) NOT NULL DEFAULT '0',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `imap_message_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `imap_message_uid` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `imap_in_reply_to` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ticket_replies_ticket_id_foreign` (`ticket_id`),
  KEY `ticket_replies_user_id_foreign` (`user_id`),
  KEY `ticket_replies_added_by_foreign` (`added_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_reply_templates`
--

DROP TABLE IF EXISTS `ticket_reply_templates`;
CREATE TABLE IF NOT EXISTS `ticket_reply_templates` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `reply_heading` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `reply_text` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ticket_reply_templates_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_reply_users`
--

DROP TABLE IF EXISTS `ticket_reply_users`;
CREATE TABLE IF NOT EXISTS `ticket_reply_users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `ticket_reply_id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ticket_reply_users_ticket_reply_id_foreign` (`ticket_reply_id`),
  KEY `ticket_reply_users_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_settings_for_agents`
--

DROP TABLE IF EXISTS `ticket_settings_for_agents`;
CREATE TABLE IF NOT EXISTS `ticket_settings_for_agents` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED DEFAULT NULL,
  `company_id` int UNSIGNED DEFAULT NULL,
  `ticket_scope` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `group_id` text COLLATE utf8mb4_unicode_ci,
  `updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ticket_settings_for_agents_company_id_foreign` (`company_id`),
  KEY `ticket_settings_for_agents_updated_by_foreign` (`updated_by`),
  KEY `ticket_setting_user_id_foreign` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ticket_settings_for_agents`
--

INSERT INTO `ticket_settings_for_agents` (`id`, `user_id`, `company_id`, `ticket_scope`, `group_id`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, NULL, 1, 'assigned_tickets', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ticket_tags`
--

DROP TABLE IF EXISTS `ticket_tags`;
CREATE TABLE IF NOT EXISTS `ticket_tags` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `tag_id` int UNSIGNED NOT NULL,
  `ticket_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ticket_tags_company_id_foreign` (`company_id`),
  KEY `ticket_tags_tag_id_foreign` (`tag_id`),
  KEY `ticket_tags_ticket_id_foreign` (`ticket_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_tag_list`
--

DROP TABLE IF EXISTS `ticket_tag_list`;
CREATE TABLE IF NOT EXISTS `ticket_tag_list` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `tag_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ticket_tag_list_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_types`
--

DROP TABLE IF EXISTS `ticket_types`;
CREATE TABLE IF NOT EXISTS `ticket_types` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ticket_types_type_company_id_unique` (`type`,`company_id`),
  KEY `ticket_types_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ticket_types`
--

INSERT INTO `ticket_types` (`id`, `company_id`, `type`, `created_at`, `updated_at`) VALUES
(1, 1, 'Bug', NULL, NULL),
(2, 1, 'Suggestion', NULL, NULL),
(3, 1, 'Question', NULL, NULL),
(4, 1, 'Sales', NULL, NULL),
(5, 1, 'Code', NULL, NULL),
(6, 1, 'Management', NULL, NULL),
(7, 1, 'Problem', NULL, NULL),
(8, 1, 'Incident', NULL, NULL),
(9, 1, 'Feature Request', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `track_devices`
--

DROP TABLE IF EXISTS `track_devices`;
CREATE TABLE IF NOT EXISTS `track_devices` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `device_uuid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `device_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `device_hijacked_at` timestamp NULL DEFAULT NULL,
  `data` text COLLATE utf8mb4_unicode_ci,
  `is_rogue_device` tinyint(1) NOT NULL DEFAULT '0',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `track_devices_device_uuid_unique` (`device_uuid`),
  KEY `track_devices_device_type_index` (`device_type`),
  KEY `track_devices_ip_index` (`ip`),
  KEY `track_devices_is_rogue_device_index` (`is_rogue_device`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `track_devices`
--

INSERT INTO `track_devices` (`id`, `device_uuid`, `device_type`, `ip`, `device_hijacked_at`, `data`, `is_rogue_device`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'e26adb52-1629-418b-8be5-52c820ea4672015djCrB26j7piior0JYnzEJcprYy922AXMGVDgJEI1DBfyFZSGBdyDXOE07LyOO', 'Windows|Chrome', '::1', NULL, '{\"is_bot\":false,\"version\":\"144\",\"engine\":\"Blink\",\"platform_family\":\"Windows\",\"platform_name\":\"Windows 10\",\"platform_version\":\"10\",\"device_model\":\"\",\"ip_addresses\":[\"::1\"],\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/144.0.0.0 Safari\\/537.36\"}', 0, NULL, '2026-01-13 19:48:46', '2026-01-17 20:00:41'),
(2, 'eadc4cec-55d3-456a-9738-d88a49824828461DHPvSHmqrt97isRfwH3O4v5Q5E7LMHovQsc0uDtuH1okaeSQWxZis5SdoXsZS', 'Windows|Microsoft Edge', '::1', NULL, '{\"is_bot\":false,\"version\":\"143\",\"engine\":\"Blink\",\"platform_family\":\"Windows\",\"platform_name\":\"Windows 10\",\"platform_version\":\"10\",\"device_model\":\"\",\"ip_addresses\":[\"::1\"],\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/143.0.0.0 Safari\\/537.36 Edg\\/143.0.0.0\"}', 0, NULL, '2026-01-13 21:36:12', '2026-01-17 18:30:25');

-- --------------------------------------------------------

--
-- Table structure for table `translate_settings`
--

DROP TABLE IF EXISTS `translate_settings`;
CREATE TABLE IF NOT EXISTS `translate_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `google_key` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `translate_settings`
--

INSERT INTO `translate_settings` (`id`, `google_key`, `created_at`, `updated_at`) VALUES
(1, NULL, '2026-01-13 19:46:49', '2026-01-13 19:46:49');

-- --------------------------------------------------------

--
-- Table structure for table `unit_types`
--

DROP TABLE IF EXISTS `unit_types`;
CREATE TABLE IF NOT EXISTS `unit_types` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `unit_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `default` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `unit_types_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `unit_types`
--

INSERT INTO `unit_types` (`id`, `company_id`, `unit_type`, `default`, `created_at`, `updated_at`) VALUES
(1, 1, 'Pcs', 1, '2026-01-13 19:47:03', '2026-01-13 19:47:03'),
(2, 1, 'Session', 1, '2026-01-14 18:54:21', '2026-01-14 18:54:21');

-- --------------------------------------------------------

--
-- Table structure for table `universal_search`
--

DROP TABLE IF EXISTS `universal_search`;
CREATE TABLE IF NOT EXISTS `universal_search` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `searchable_id` int NOT NULL,
  `module_type` enum('ticket','invoice','notice','proposal','task','creditNote','client','employee','project','estimate','lead') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `route_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `universal_search_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `universal_search`
--

INSERT INTO `universal_search` (`id`, `company_id`, `searchable_id`, `module_type`, `title`, `route_name`, `created_at`, `updated_at`) VALUES
(1, NULL, 1, NULL, 'nl conslutants', 'employees.show', '2026-01-13 19:48:41', '2026-01-13 19:48:41'),
(2, NULL, 2, 'client', 'Renatus Bernardo', 'clients.show', '2026-01-14 09:15:45', '2026-01-14 09:15:45'),
(3, NULL, 2, 'client', 'students@wolinet.com', 'clients.show', '2026-01-14 09:15:45', '2026-01-14 09:15:45'),
(4, NULL, 2, 'client', 'NL', 'clients.show', '2026-01-14 09:15:45', '2026-01-14 09:15:45'),
(5, 1, 1, '', '1', 'orders.show', '2026-01-15 09:02:04', '2026-01-15 09:02:04'),
(6, 1, 2, '', '2', 'orders.show', '2026-01-15 09:20:44', '2026-01-15 09:20:44'),
(7, 1, 1, 'project', 'dghgdhgd', 'projects.show', '2026-01-17 09:41:41', '2026-01-17 09:41:41'),
(8, 1, 1, 'lead', 'Renatus gidion', 'lead-contact.show', '2026-01-17 18:57:41', '2026-01-17 18:57:41'),
(9, 1, 1, 'lead', 'Renatus gidion', 'lead-contact.show', '2026-01-17 18:57:41', '2026-01-17 18:57:41');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `two_factor_secret` text COLLATE utf8mb4_unicode_ci,
  `two_factor_recovery_codes` text COLLATE utf8mb4_unicode_ci,
  `two_factor_confirmed` tinyint(1) NOT NULL DEFAULT '0',
  `two_factor_email_confirmed` tinyint(1) NOT NULL DEFAULT '0',
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country_phonecode` int DEFAULT NULL,
  `mobile` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` enum('male','female','others') COLLATE utf8mb4_unicode_ci DEFAULT 'male',
  `salutation` enum('mr','mrs','miss','dr','sir','madam') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en',
  `status` enum('active','deactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `login` enum('enable','disable') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'enable',
  `onesignal_player_id` text COLLATE utf8mb4_unicode_ci,
  `last_login` timestamp NULL DEFAULT NULL,
  `last_activity` timestamp NULL DEFAULT NULL,
  `email_notifications` tinyint(1) NOT NULL DEFAULT '1',
  `country_id` int UNSIGNED DEFAULT NULL,
  `dark_theme` tinyint(1) NOT NULL,
  `rtl` tinyint(1) NOT NULL,
  `two_fa_verify_via` enum('email','google_authenticator','both') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `two_factor_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'when authenticator is email',
  `two_factor_expires_at` datetime DEFAULT NULL,
  `admin_approval` tinyint(1) NOT NULL DEFAULT '1',
  `permission_sync` tinyint(1) NOT NULL DEFAULT '1',
  `google_calendar_status` tinyint(1) NOT NULL DEFAULT '1',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `customised_permissions` tinyint(1) NOT NULL DEFAULT '0',
  `stripe_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pm_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pm_last_four` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `trial_ends_at` timestamp NULL DEFAULT NULL,
  `headers` text COLLATE utf8mb4_unicode_ci,
  `register_ip` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location_details` text COLLATE utf8mb4_unicode_ci,
  `inactive_date` date DEFAULT NULL,
  `twitter_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_client_contact` int UNSIGNED DEFAULT NULL,
  `telegram_user_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_company_id_unique` (`email`,`company_id`),
  KEY `users_country_id_foreign` (`country_id`),
  KEY `users_company_id_foreign` (`company_id`),
  KEY `users_stripe_id_index` (`stripe_id`),
  KEY `users_is_client_contact_index` (`is_client_contact`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `company_id`, `name`, `email`, `password`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed`, `two_factor_email_confirmed`, `image`, `country_phonecode`, `mobile`, `gender`, `salutation`, `locale`, `status`, `login`, `onesignal_player_id`, `last_login`, `last_activity`, `email_notifications`, `country_id`, `dark_theme`, `rtl`, `two_fa_verify_via`, `two_factor_code`, `two_factor_expires_at`, `admin_approval`, `permission_sync`, `google_calendar_status`, `remember_token`, `created_at`, `updated_at`, `customised_permissions`, `stripe_id`, `pm_type`, `pm_last_four`, `trial_ends_at`, `headers`, `register_ip`, `location_details`, `inactive_date`, `twitter_id`, `is_client_contact`, `telegram_user_id`) VALUES
(1, 1, 'nl conslutants', 'info@wolinet.com', '$2y$10$bo0H9GZZgtPr855TOVikg.kOCFECRlF72F5vefu0KcQ.KI2R4eC16', NULL, NULL, 0, 0, NULL, NULL, NULL, 'male', NULL, 'en', 'active', 'enable', NULL, '2026-01-17 20:00:41', '2026-01-17 20:01:42', 1, NULL, 0, 0, NULL, NULL, NULL, 1, 1, 1, 'YtzZeiBokGpDQiJUAQaFArOXyqplOR0d4XiS9dVDwVscA635VrnYbmkAliQV', '2026-01-13 19:48:37', '2026-01-17 20:01:42', 0, NULL, NULL, NULL, NULL, '{\n    \"userAgent\": \"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36\",\n    \"isMobile\": false,\n    \"isTablet\": false,\n    \"isDesktop\": true,\n    \"isBot\": false,\n    \"isChrome\": true,\n    \"isFirefox\": false,\n    \"isOpera\": false,\n    \"isSafari\": false,\n    \"isEdge\": false,\n    \"isInApp\": false,\n    \"isIE\": false,\n    \"browserName\": \"Chrome 143\",\n    \"browserFamily\": \"Chrome\",\n    \"browserVersion\": \"143\",\n    \"browserVersionMajor\": 143,\n    \"browserVersionMinor\": 0,\n    \"browserVersionPatch\": 0,\n    \"browserEngine\": \"Blink\",\n    \"platformName\": \"Windows 10\",\n    \"platformFamily\": \"Windows\",\n    \"platformVersion\": \"10\",\n    \"platformVersionMajor\": 10,\n    \"platformVersionMinor\": 0,\n    \"platformVersionPatch\": 0,\n    \"isWindows\": true,\n    \"isLinux\": false,\n    \"isMac\": false,\n    \"isAndroid\": false,\n    \"deviceFamily\": \"Unknown\",\n    \"deviceModel\": \"\"\n}', NULL, NULL, NULL, NULL, NULL, NULL),
(2, 1, 'Renatus Bernardo', 'students@wolinet.com', '$2y$10$nEWMsTEjMnVM5Iw6SmXgz.2Du3Z8yiDvJfRMVMC1wTxvXeaYnN.5a', NULL, NULL, 0, 0, NULL, NULL, NULL, 'male', NULL, 'en', 'active', 'enable', NULL, '2026-01-17 18:30:25', '2026-01-17 20:07:56', 1, NULL, 0, 0, NULL, NULL, NULL, 1, 1, 1, NULL, '2026-01-14 09:15:41', '2026-01-17 20:07:56', 0, NULL, NULL, NULL, NULL, '{\n    \"userAgent\": \"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0\",\n    \"isMobile\": false,\n    \"isTablet\": false,\n    \"isDesktop\": true,\n    \"isBot\": false,\n    \"isChrome\": false,\n    \"isFirefox\": false,\n    \"isOpera\": false,\n    \"isSafari\": false,\n    \"isEdge\": true,\n    \"isInApp\": false,\n    \"isIE\": false,\n    \"browserName\": \"Microsoft Edge 143\",\n    \"browserFamily\": \"Microsoft Edge\",\n    \"browserVersion\": \"143\",\n    \"browserVersionMajor\": 143,\n    \"browserVersionMinor\": 0,\n    \"browserVersionPatch\": 0,\n    \"browserEngine\": \"Blink\",\n    \"platformName\": \"Windows 10\",\n    \"platformFamily\": \"Windows\",\n    \"platformVersion\": \"10\",\n    \"platformVersionMajor\": 10,\n    \"platformVersionMinor\": 0,\n    \"platformVersionPatch\": 0,\n    \"isWindows\": true,\n    \"isLinux\": false,\n    \"isMac\": false,\n    \"isAndroid\": false,\n    \"deviceFamily\": \"Unknown\",\n    \"deviceModel\": \"\"\n}', NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users_chat`
--

DROP TABLE IF EXISTS `users_chat`;
CREATE TABLE IF NOT EXISTS `users_chat` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_one` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `message` mediumtext COLLATE utf8mb4_unicode_ci,
  `from` int UNSIGNED DEFAULT NULL,
  `to` int UNSIGNED DEFAULT NULL,
  `message_seen` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `notification_sent` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `users_chat_company_id_foreign` (`company_id`),
  KEY `users_chat_user_one_foreign` (`user_one`),
  KEY `users_chat_user_id_foreign` (`user_id`),
  KEY `users_chat_from_foreign` (`from`),
  KEY `users_chat_to_foreign` (`to`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users_chat_files`
--

DROP TABLE IF EXISTS `users_chat_files`;
CREATE TABLE IF NOT EXISTS `users_chat_files` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `users_chat_id` int UNSIGNED NOT NULL,
  `filename` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `google_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hashname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `users_chat_files_company_id_foreign` (`company_id`),
  KEY `users_chat_files_user_id_foreign` (`user_id`),
  KEY `users_chat_files_users_chat_id_foreign` (`users_chat_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_activities`
--

DROP TABLE IF EXISTS `user_activities`;
CREATE TABLE IF NOT EXISTS `user_activities` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `activity` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_activities_company_id_foreign` (`company_id`),
  KEY `user_activities_user_id_foreign` (`user_id`),
  KEY `user_activities_created_at_index` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_invitations`
--

DROP TABLE IF EXISTS `user_invitations`;
CREATE TABLE IF NOT EXISTS `user_invitations` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `invitation_type` enum('email','link') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'email',
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `invitation_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `email_restriction` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_invitations_company_id_foreign` (`company_id`),
  KEY `user_invitations_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_leadboard_settings`
--

DROP TABLE IF EXISTS `user_leadboard_settings`;
CREATE TABLE IF NOT EXISTS `user_leadboard_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `pipeline_stage_id` int UNSIGNED DEFAULT NULL,
  `collapsed` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_leadboard_settings_company_id_foreign` (`company_id`),
  KEY `user_leadboard_settings_user_id_foreign` (`user_id`),
  KEY `user_leadboard_settings_pipeline_stage_id_foreign` (`pipeline_stage_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_permissions`
--

DROP TABLE IF EXISTS `user_permissions`;
CREATE TABLE IF NOT EXISTS `user_permissions` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `permission_id` int UNSIGNED NOT NULL,
  `permission_type_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_permissions_permission_id_user_id_unique` (`permission_id`,`user_id`),
  KEY `user_permissions_user_id_foreign` (`user_id`),
  KEY `user_permissions_permission_id_foreign` (`permission_id`),
  KEY `user_permissions_permission_type_id_foreign` (`permission_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=848 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_permissions`
--

INSERT INTO `user_permissions` (`id`, `user_id`, `permission_id`, `permission_type_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 4, '2026-01-13 19:48:41', '2026-01-13 19:48:41'),
(2, 1, 2, 4, '2026-01-13 19:48:41', '2026-01-13 19:48:41'),
(3, 1, 3, 4, '2026-01-13 19:48:41', '2026-01-13 19:48:41'),
(4, 1, 4, 4, '2026-01-13 19:48:41', '2026-01-13 19:48:41'),
(5, 1, 6, 4, '2026-01-13 19:48:41', '2026-01-13 19:48:41'),
(6, 1, 11, 4, '2026-01-13 19:48:41', '2026-01-13 19:48:41'),
(7, 1, 12, 4, '2026-01-13 19:48:41', '2026-01-13 19:48:41'),
(8, 1, 13, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(9, 1, 14, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(10, 1, 15, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(11, 1, 16, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(12, 1, 17, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(13, 1, 18, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(14, 1, 19, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(15, 1, 20, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(16, 1, 21, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(17, 1, 22, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(18, 1, 23, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(19, 1, 24, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(20, 1, 25, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(21, 1, 26, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(22, 1, 27, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(23, 1, 28, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(24, 1, 29, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(25, 1, 30, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(26, 1, 31, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(27, 1, 32, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(28, 1, 33, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(29, 1, 34, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(30, 1, 35, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(31, 1, 36, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(32, 1, 37, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(33, 1, 38, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(34, 1, 39, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(35, 1, 40, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(36, 1, 41, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(37, 1, 42, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(38, 1, 43, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(39, 1, 44, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(40, 1, 45, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(41, 1, 46, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(42, 1, 47, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(43, 1, 48, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(44, 1, 49, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(45, 1, 50, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(46, 1, 51, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(47, 1, 52, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(48, 1, 53, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(49, 1, 54, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(50, 1, 55, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(51, 1, 56, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(52, 1, 57, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(53, 1, 58, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(54, 1, 59, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(55, 1, 60, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(56, 1, 61, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(57, 1, 62, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(58, 1, 63, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(59, 1, 64, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(60, 1, 65, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(61, 1, 66, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(62, 1, 67, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(63, 1, 68, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(64, 1, 69, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(65, 1, 70, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(66, 1, 71, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(67, 1, 72, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(68, 1, 73, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(69, 1, 74, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(70, 1, 75, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(71, 1, 76, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(72, 1, 77, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(73, 1, 78, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(74, 1, 79, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(75, 1, 80, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(76, 1, 81, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(77, 1, 82, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(78, 1, 83, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(79, 1, 84, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(80, 1, 85, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(81, 1, 86, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(82, 1, 87, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(83, 1, 88, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(84, 1, 89, 4, '2026-01-13 19:48:42', '2026-01-13 19:48:42'),
(85, 1, 90, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(86, 1, 91, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(87, 1, 92, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(88, 1, 93, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(89, 1, 94, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(90, 1, 95, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(91, 1, 96, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(92, 1, 97, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(93, 1, 98, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(94, 1, 99, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(95, 1, 100, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(96, 1, 101, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(97, 1, 102, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(98, 1, 103, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(99, 1, 104, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(100, 1, 105, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(101, 1, 106, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(102, 1, 107, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(103, 1, 108, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(104, 1, 109, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(105, 1, 110, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(106, 1, 111, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(107, 1, 112, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(108, 1, 113, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(109, 1, 114, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(110, 1, 115, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(111, 1, 116, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(112, 1, 117, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(113, 1, 118, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(114, 1, 119, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(115, 1, 120, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(116, 1, 121, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(117, 1, 122, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(118, 1, 123, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(119, 1, 124, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(120, 1, 125, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(121, 1, 126, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(122, 1, 127, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(123, 1, 128, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(124, 1, 129, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(125, 1, 130, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(126, 1, 131, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(127, 1, 132, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(128, 1, 133, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(129, 1, 134, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(130, 1, 135, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(131, 1, 136, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(132, 1, 137, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(133, 1, 138, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(134, 1, 139, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(135, 1, 140, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(136, 1, 141, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(137, 1, 142, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(138, 1, 143, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(139, 1, 144, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(140, 1, 145, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(141, 1, 146, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(142, 1, 147, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(143, 1, 148, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(144, 1, 149, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(145, 1, 150, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(146, 1, 151, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(147, 1, 152, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(148, 1, 153, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(149, 1, 154, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(150, 1, 155, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(151, 1, 156, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(152, 1, 157, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(153, 1, 158, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(154, 1, 159, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(155, 1, 160, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(156, 1, 161, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(157, 1, 162, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(158, 1, 163, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(159, 1, 164, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(160, 1, 165, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(161, 1, 166, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(162, 1, 167, 4, '2026-01-13 19:48:43', '2026-01-13 19:48:43'),
(163, 1, 168, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(164, 1, 169, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(165, 1, 170, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(166, 1, 171, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(167, 1, 172, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(168, 1, 173, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(169, 1, 174, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(170, 1, 175, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(171, 1, 176, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(172, 1, 177, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(173, 1, 178, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(174, 1, 179, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(175, 1, 180, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(176, 1, 181, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(177, 1, 182, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(178, 1, 183, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(179, 1, 184, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(180, 1, 185, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(181, 1, 186, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(182, 1, 187, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(183, 1, 188, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(184, 1, 189, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(185, 1, 190, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(186, 1, 191, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(187, 1, 192, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(188, 1, 193, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(189, 1, 194, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(190, 1, 195, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(191, 1, 196, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(192, 1, 197, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(193, 1, 198, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(194, 1, 199, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(195, 1, 200, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(196, 1, 201, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(197, 1, 202, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(198, 1, 203, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(199, 1, 204, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(200, 1, 205, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(201, 1, 206, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(202, 1, 207, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(203, 1, 208, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(204, 1, 209, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(205, 1, 210, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(206, 1, 211, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(207, 1, 212, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(208, 1, 213, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(209, 1, 214, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(210, 1, 215, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(211, 1, 216, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(212, 1, 217, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(213, 1, 218, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(214, 1, 219, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(215, 1, 220, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(216, 1, 221, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(217, 1, 222, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(218, 1, 223, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(219, 1, 224, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(220, 1, 225, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(221, 1, 226, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(222, 1, 227, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(223, 1, 228, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(224, 1, 229, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(225, 1, 230, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(226, 1, 231, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(227, 1, 232, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(228, 1, 233, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(229, 1, 234, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(230, 1, 235, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(231, 1, 236, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(232, 1, 237, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(233, 1, 238, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(234, 1, 239, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(235, 1, 240, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(236, 1, 241, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(237, 1, 242, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(238, 1, 243, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(239, 1, 244, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(240, 1, 245, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(241, 1, 246, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(242, 1, 247, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(243, 1, 248, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(244, 1, 249, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(245, 1, 250, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(246, 1, 251, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(247, 1, 252, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(248, 1, 253, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(249, 1, 254, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(250, 1, 255, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(251, 1, 256, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(252, 1, 257, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(253, 1, 258, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(254, 1, 259, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(255, 1, 260, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(256, 1, 261, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(257, 1, 262, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(258, 1, 263, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(259, 1, 264, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(260, 1, 265, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(261, 1, 266, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(262, 1, 267, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(263, 1, 268, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(264, 1, 269, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(265, 1, 270, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(266, 1, 271, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(267, 1, 272, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(268, 1, 273, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(269, 1, 274, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(270, 1, 275, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(271, 1, 276, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(272, 1, 277, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(273, 1, 278, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(274, 1, 279, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(275, 1, 280, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(276, 1, 281, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(277, 1, 282, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(278, 1, 283, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(279, 1, 284, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(280, 1, 285, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(281, 1, 286, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(282, 1, 287, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(283, 1, 288, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(284, 1, 289, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(285, 1, 290, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(286, 1, 291, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(287, 1, 292, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(288, 1, 293, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(289, 1, 294, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(290, 1, 295, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(291, 1, 296, 4, '2026-01-13 19:48:44', '2026-01-13 19:48:44'),
(292, 1, 297, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(293, 1, 298, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(294, 1, 299, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(295, 1, 300, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(296, 1, 301, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(297, 1, 302, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(298, 1, 303, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(299, 1, 304, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(300, 1, 305, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(301, 1, 306, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(302, 1, 307, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(303, 1, 308, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(304, 1, 309, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(305, 1, 310, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(306, 1, 311, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(307, 1, 312, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(308, 1, 313, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(309, 1, 314, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(310, 1, 315, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(311, 1, 316, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(312, 1, 317, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(313, 1, 318, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(314, 1, 319, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(315, 1, 320, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(316, 1, 321, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(317, 1, 322, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(318, 1, 323, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(319, 1, 324, 4, '2026-01-13 19:48:45', '2026-01-13 19:48:45'),
(320, 1, 325, 4, '2026-01-13 20:37:13', '2026-01-13 20:37:13'),
(321, 1, 326, 4, '2026-01-13 20:37:13', '2026-01-13 20:37:13'),
(322, 1, 327, 4, '2026-01-13 21:35:28', '2026-01-13 21:35:28'),
(323, 1, 328, 4, '2026-01-13 21:35:37', '2026-01-13 21:35:37'),
(324, 1, 329, 4, '2026-01-13 21:38:07', '2026-01-13 21:38:07'),
(325, 1, 330, 4, '2026-01-13 21:38:07', '2026-01-13 21:38:07'),
(326, 1, 331, 4, '2026-01-13 21:38:07', '2026-01-13 21:38:07'),
(327, 1, 332, 4, '2026-01-13 21:38:07', '2026-01-13 21:38:07'),
(328, 1, 333, 4, '2026-01-13 21:38:07', '2026-01-13 21:38:07'),
(329, 1, 334, 4, '2026-01-13 21:38:07', '2026-01-13 21:38:07'),
(330, 1, 335, 4, '2026-01-13 21:38:07', '2026-01-13 21:38:07'),
(331, 1, 336, 4, '2026-01-13 21:38:07', '2026-01-13 21:38:07'),
(332, 1, 337, 4, '2026-01-13 21:53:22', '2026-01-13 21:53:22'),
(333, 1, 338, 4, '2026-01-13 21:55:20', '2026-01-13 21:55:20'),
(334, 1, 339, 4, '2026-01-13 21:55:20', '2026-01-13 21:55:20'),
(335, 1, 340, 4, '2026-01-13 21:55:20', '2026-01-13 21:55:20'),
(336, 1, 341, 4, '2026-01-13 21:55:20', '2026-01-13 21:55:20'),
(337, 1, 342, 4, '2026-01-13 21:55:20', '2026-01-13 21:55:20'),
(338, 1, 343, 4, '2026-01-13 21:57:29', '2026-01-13 21:57:29'),
(339, 1, 344, 4, '2026-01-13 21:57:29', '2026-01-13 21:57:29'),
(340, 1, 345, 4, '2026-01-13 21:57:29', '2026-01-13 21:57:29'),
(341, 1, 346, 4, '2026-01-13 21:57:29', '2026-01-13 21:57:29'),
(342, 1, 347, 4, '2026-01-13 21:57:29', '2026-01-13 21:57:29'),
(343, 1, 348, 4, NULL, NULL),
(344, 1, 349, 4, NULL, NULL),
(345, 1, 350, 4, NULL, NULL),
(346, 1, 351, 4, NULL, NULL),
(347, 1, 352, 4, NULL, NULL),
(348, 1, 353, 4, NULL, NULL),
(349, 1, 354, 4, NULL, NULL),
(350, 1, 355, 4, NULL, NULL),
(351, 1, 356, 4, NULL, NULL),
(352, 1, 357, 4, NULL, NULL),
(353, 1, 358, 4, NULL, NULL),
(354, 1, 359, 4, NULL, NULL),
(355, 1, 360, 4, NULL, NULL),
(356, 1, 361, 4, NULL, NULL),
(357, 1, 362, 4, NULL, NULL),
(358, 1, 363, 4, NULL, NULL),
(359, 1, 364, 4, NULL, NULL),
(360, 1, 365, 4, NULL, NULL),
(361, 1, 366, 4, NULL, NULL),
(362, 1, 367, 4, NULL, NULL),
(363, 1, 368, 4, NULL, NULL),
(364, 1, 369, 4, NULL, NULL),
(365, 1, 370, 4, NULL, NULL),
(366, 1, 371, 4, NULL, NULL),
(367, 1, 372, 4, NULL, NULL),
(368, 1, 373, 4, NULL, NULL),
(369, 1, 374, 4, NULL, NULL),
(370, 1, 375, 4, NULL, NULL),
(371, 1, 376, 4, NULL, NULL),
(372, 1, 377, 4, NULL, NULL),
(373, 1, 378, 4, NULL, NULL),
(374, 1, 379, 4, NULL, NULL),
(375, 1, 380, 4, NULL, NULL),
(376, 1, 381, 4, NULL, NULL),
(377, 1, 382, 4, NULL, NULL),
(378, 1, 383, 4, NULL, NULL),
(379, 1, 384, 4, '2026-01-13 22:03:41', '2026-01-13 22:03:41'),
(380, 1, 385, 4, '2026-01-13 22:03:41', '2026-01-13 22:03:41'),
(381, 1, 386, 4, '2026-01-13 22:03:53', '2026-01-13 22:03:53'),
(382, 1, 387, 4, '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(383, 1, 388, 4, '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(384, 1, 389, 4, '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(385, 1, 390, 4, '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(386, 1, 391, 4, '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(387, 1, 392, 4, '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(388, 1, 393, 4, '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(389, 1, 394, 4, '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(390, 1, 395, 4, '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(391, 1, 396, 4, '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(392, 1, 397, 4, '2026-01-14 05:59:15', '2026-01-14 05:59:15'),
(393, 1, 398, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(394, 1, 399, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(395, 1, 400, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(396, 1, 401, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(397, 1, 402, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(398, 1, 403, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(399, 1, 404, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(400, 1, 405, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(401, 1, 406, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(402, 1, 407, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(403, 1, 408, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(404, 1, 409, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(405, 1, 410, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(406, 1, 411, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(407, 1, 412, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(408, 1, 413, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(409, 1, 414, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(410, 1, 415, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(411, 1, 416, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(412, 1, 417, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(413, 1, 418, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(414, 1, 419, 4, '2026-01-14 05:59:16', '2026-01-14 05:59:16'),
(415, 1, 420, 4, '2026-01-14 05:59:17', '2026-01-14 05:59:17'),
(416, 1, 421, 4, '2026-01-14 06:02:03', '2026-01-14 06:02:03'),
(417, 1, 422, 4, '2026-01-14 06:02:03', '2026-01-14 06:02:03'),
(418, 1, 423, 4, '2026-01-14 06:02:04', '2026-01-14 06:02:04'),
(419, 1, 424, 4, '2026-01-14 06:02:04', '2026-01-14 06:02:04'),
(420, 1, 425, 4, '2026-01-14 06:02:04', '2026-01-14 06:02:04'),
(421, 1, 426, 4, '2026-01-14 06:02:04', '2026-01-14 06:02:04'),
(422, 1, 427, 4, '2026-01-14 06:02:04', '2026-01-14 06:02:04'),
(423, 1, 428, 4, '2026-01-14 06:02:04', '2026-01-14 06:02:04'),
(424, 1, 429, 4, '2026-01-14 06:02:04', '2026-01-14 06:02:04'),
(425, 1, 430, 4, '2026-01-14 06:03:38', '2026-01-14 06:03:38'),
(426, 1, 431, 4, '2026-01-14 06:03:38', '2026-01-14 06:03:38'),
(427, 1, 432, 4, '2026-01-14 06:03:38', '2026-01-14 06:03:38'),
(428, 1, 433, 4, '2026-01-14 06:03:38', '2026-01-14 06:03:38'),
(429, 1, 438, 4, '2026-01-14 06:05:53', '2026-01-14 06:05:53'),
(430, 1, 439, 4, '2026-01-14 06:05:53', '2026-01-14 06:05:53'),
(431, 1, 440, 4, '2026-01-14 06:05:53', '2026-01-14 06:05:53'),
(432, 1, 441, 4, '2026-01-14 06:05:53', '2026-01-14 06:05:53'),
(433, 1, 442, 4, '2026-01-14 06:05:53', '2026-01-14 06:05:53'),
(434, 1, 443, 4, '2026-01-14 06:05:53', '2026-01-14 06:05:53'),
(435, 1, 444, 4, '2026-01-14 06:05:53', '2026-01-14 06:05:53'),
(436, 1, 434, 4, '2026-01-14 06:05:53', '2026-01-14 06:05:53'),
(437, 1, 435, 4, '2026-01-14 06:05:53', '2026-01-14 06:05:53'),
(438, 1, 436, 4, '2026-01-14 06:05:53', '2026-01-14 06:05:53'),
(439, 1, 437, 4, '2026-01-14 06:05:53', '2026-01-14 06:05:53'),
(440, 2, 1, 5, NULL, NULL),
(441, 2, 2, 5, NULL, NULL),
(442, 2, 3, 5, NULL, NULL),
(443, 2, 4, 5, NULL, NULL),
(444, 2, 6, 5, NULL, NULL),
(445, 2, 11, 5, NULL, NULL),
(446, 2, 12, 5, NULL, NULL),
(447, 2, 13, 5, NULL, NULL),
(448, 2, 14, 5, NULL, NULL),
(449, 2, 15, 5, NULL, NULL),
(450, 2, 16, 5, NULL, NULL),
(451, 2, 17, 5, NULL, NULL),
(452, 2, 18, 5, NULL, NULL),
(453, 2, 19, 5, NULL, NULL),
(454, 2, 20, 5, NULL, NULL),
(455, 2, 21, 5, NULL, NULL),
(456, 2, 22, 5, NULL, NULL),
(457, 2, 23, 5, NULL, NULL),
(458, 2, 24, 5, NULL, NULL),
(459, 2, 25, 5, NULL, NULL),
(460, 2, 26, 5, NULL, NULL),
(461, 2, 27, 5, NULL, NULL),
(462, 2, 28, 5, NULL, NULL),
(463, 2, 29, 5, NULL, NULL),
(464, 2, 30, 5, NULL, NULL),
(465, 2, 31, 5, NULL, NULL),
(466, 2, 32, 5, NULL, NULL),
(467, 2, 33, 5, NULL, NULL),
(468, 2, 34, 5, NULL, NULL),
(469, 2, 35, 5, NULL, NULL),
(470, 2, 36, 5, NULL, NULL),
(471, 2, 37, 5, NULL, NULL),
(472, 2, 38, 5, NULL, NULL),
(473, 2, 39, 5, NULL, NULL),
(474, 2, 40, 5, NULL, NULL),
(475, 2, 41, 5, NULL, NULL),
(476, 2, 42, 5, NULL, NULL),
(477, 2, 43, 5, NULL, NULL),
(478, 2, 44, 5, NULL, NULL),
(479, 2, 45, 5, NULL, NULL),
(480, 2, 46, 5, NULL, NULL),
(481, 2, 47, 5, NULL, NULL),
(482, 2, 48, 5, NULL, NULL),
(483, 2, 49, 5, NULL, NULL),
(484, 2, 50, 5, NULL, NULL),
(485, 2, 51, 5, NULL, NULL),
(486, 2, 52, 5, NULL, NULL),
(487, 2, 53, 5, NULL, NULL),
(488, 2, 54, 5, NULL, NULL),
(489, 2, 55, 5, NULL, NULL),
(490, 2, 56, 5, NULL, NULL),
(491, 2, 57, 5, NULL, NULL),
(492, 2, 58, 5, NULL, NULL),
(493, 2, 59, 5, NULL, NULL),
(494, 2, 60, 5, NULL, NULL),
(495, 2, 61, 5, NULL, NULL),
(496, 2, 62, 5, NULL, NULL),
(497, 2, 63, 5, NULL, NULL),
(498, 2, 64, 5, NULL, NULL),
(499, 2, 65, 5, NULL, NULL),
(500, 2, 66, 5, NULL, NULL),
(501, 2, 67, 5, NULL, NULL),
(502, 2, 68, 5, NULL, NULL),
(503, 2, 69, 5, NULL, NULL),
(504, 2, 70, 5, NULL, NULL),
(505, 2, 71, 5, NULL, NULL),
(506, 2, 72, 5, NULL, NULL),
(507, 2, 73, 2, NULL, NULL),
(508, 2, 74, 5, NULL, NULL),
(509, 2, 75, 5, NULL, NULL),
(510, 2, 76, 5, NULL, NULL),
(511, 2, 77, 4, NULL, NULL),
(512, 2, 78, 4, NULL, NULL),
(513, 2, 79, 1, NULL, NULL),
(514, 2, 80, 4, NULL, NULL),
(515, 2, 81, 4, NULL, NULL),
(516, 2, 82, 1, NULL, NULL),
(517, 2, 83, 1, NULL, NULL),
(518, 2, 84, 5, NULL, NULL),
(519, 2, 85, 5, NULL, NULL),
(520, 2, 86, 5, NULL, NULL),
(521, 2, 87, 5, NULL, NULL),
(522, 2, 88, 5, NULL, NULL),
(523, 2, 89, 4, NULL, NULL),
(524, 2, 90, 5, NULL, NULL),
(525, 2, 91, 5, NULL, NULL),
(526, 2, 92, 5, NULL, NULL),
(527, 2, 93, 5, NULL, NULL),
(528, 2, 94, 5, NULL, NULL),
(529, 2, 95, 5, NULL, NULL),
(530, 2, 96, 5, NULL, NULL),
(531, 2, 97, 5, NULL, NULL),
(532, 2, 98, 4, NULL, NULL),
(533, 2, 99, 5, NULL, NULL),
(534, 2, 100, 4, NULL, NULL),
(535, 2, 101, 4, NULL, NULL),
(536, 2, 102, 4, NULL, NULL),
(537, 2, 103, 5, NULL, NULL),
(538, 2, 104, 4, NULL, NULL),
(539, 2, 105, 5, NULL, NULL),
(540, 2, 106, 5, NULL, NULL),
(541, 2, 107, 4, NULL, NULL),
(542, 2, 108, 5, NULL, NULL),
(543, 2, 109, 5, NULL, NULL),
(544, 2, 110, 5, NULL, NULL),
(545, 2, 111, 5, NULL, NULL),
(546, 2, 112, 5, NULL, NULL),
(547, 2, 113, 5, NULL, NULL),
(548, 2, 114, 5, NULL, NULL),
(549, 2, 115, 5, NULL, NULL),
(550, 2, 116, 5, NULL, NULL),
(551, 2, 117, 5, NULL, NULL),
(552, 2, 118, 5, NULL, NULL),
(553, 2, 119, 5, NULL, NULL),
(554, 2, 120, 5, NULL, NULL),
(555, 2, 121, 5, NULL, NULL),
(556, 2, 122, 2, NULL, NULL),
(557, 2, 123, 5, NULL, NULL),
(558, 2, 124, 5, NULL, NULL),
(559, 2, 125, 5, NULL, NULL),
(560, 2, 126, 5, NULL, NULL),
(561, 2, 127, 5, NULL, NULL),
(562, 2, 128, 5, NULL, NULL),
(563, 2, 129, 4, NULL, NULL),
(564, 2, 130, 5, NULL, NULL),
(565, 2, 131, 5, NULL, NULL),
(566, 2, 132, 4, NULL, NULL),
(567, 2, 133, 5, NULL, NULL),
(568, 2, 134, 5, NULL, NULL),
(569, 2, 135, 5, NULL, NULL),
(570, 2, 136, 4, NULL, NULL),
(571, 2, 137, 4, NULL, NULL),
(572, 2, 138, 1, NULL, NULL),
(573, 2, 139, 1, NULL, NULL),
(574, 2, 140, 4, NULL, NULL),
(575, 2, 141, 4, NULL, NULL),
(576, 2, 142, 1, NULL, NULL),
(577, 2, 143, 1, NULL, NULL),
(578, 2, 144, 5, NULL, NULL),
(579, 2, 145, 5, NULL, NULL),
(580, 2, 146, 5, NULL, NULL),
(581, 2, 147, 5, NULL, NULL),
(582, 2, 148, 5, NULL, NULL),
(583, 2, 149, 5, NULL, NULL),
(584, 2, 150, 5, NULL, NULL),
(585, 2, 151, 5, NULL, NULL),
(586, 2, 152, 2, NULL, NULL),
(587, 2, 153, 5, NULL, NULL),
(588, 2, 154, 5, NULL, NULL),
(589, 2, 155, 5, NULL, NULL),
(590, 2, 156, 2, NULL, NULL),
(591, 2, 157, 5, NULL, NULL),
(592, 2, 158, 5, NULL, NULL),
(593, 2, 159, 5, NULL, NULL),
(594, 2, 160, 5, NULL, NULL),
(595, 2, 161, 5, NULL, NULL),
(596, 2, 162, 5, NULL, NULL),
(597, 2, 163, 2, NULL, NULL),
(598, 2, 164, 5, NULL, NULL),
(599, 2, 165, 5, NULL, NULL),
(600, 2, 166, 5, NULL, NULL),
(601, 2, 167, 5, NULL, NULL),
(602, 2, 168, 2, NULL, NULL),
(603, 2, 169, 5, NULL, NULL),
(604, 2, 170, 5, NULL, NULL),
(605, 2, 171, 5, NULL, NULL),
(606, 2, 172, 5, NULL, NULL),
(607, 2, 173, 5, NULL, NULL),
(608, 2, 174, 1, NULL, NULL),
(609, 2, 175, 3, NULL, NULL),
(610, 2, 176, 1, NULL, NULL),
(611, 2, 177, 1, NULL, NULL),
(612, 2, 178, 5, NULL, NULL),
(613, 2, 179, 5, NULL, NULL),
(614, 2, 180, 5, NULL, NULL),
(615, 2, 181, 5, NULL, NULL),
(616, 2, 182, 5, NULL, NULL),
(617, 2, 183, 5, NULL, NULL),
(618, 2, 184, 2, NULL, NULL),
(619, 2, 185, 5, NULL, NULL),
(620, 2, 186, 5, NULL, NULL),
(621, 2, 187, 5, NULL, NULL),
(622, 2, 188, 5, NULL, NULL),
(623, 2, 189, 2, NULL, NULL),
(624, 2, 190, 5, NULL, NULL),
(625, 2, 191, 5, NULL, NULL),
(626, 2, 192, 5, NULL, NULL),
(627, 2, 193, 5, NULL, NULL),
(628, 2, 194, 5, NULL, NULL),
(629, 2, 195, 5, NULL, NULL),
(630, 2, 196, 5, NULL, NULL),
(631, 2, 197, 5, NULL, NULL),
(632, 2, 198, 5, NULL, NULL),
(633, 2, 199, 5, NULL, NULL),
(634, 2, 200, 5, NULL, NULL),
(635, 2, 201, 5, NULL, NULL),
(636, 2, 202, 5, NULL, NULL),
(637, 2, 203, 5, NULL, NULL),
(638, 2, 204, 5, NULL, NULL),
(639, 2, 205, 5, NULL, NULL),
(640, 2, 206, 5, NULL, NULL),
(641, 2, 207, 5, NULL, NULL),
(642, 2, 208, 5, NULL, NULL),
(643, 2, 209, 5, NULL, NULL),
(644, 2, 210, 5, NULL, NULL),
(645, 2, 211, 5, NULL, NULL),
(646, 2, 212, 5, NULL, NULL),
(647, 2, 213, 5, NULL, NULL),
(648, 2, 214, 5, NULL, NULL),
(649, 2, 215, 5, NULL, NULL),
(650, 2, 216, 5, NULL, NULL),
(651, 2, 217, 5, NULL, NULL),
(652, 2, 218, 5, NULL, NULL),
(653, 2, 219, 5, NULL, NULL),
(654, 2, 220, 5, NULL, NULL),
(655, 2, 221, 5, NULL, NULL),
(656, 2, 222, 5, NULL, NULL),
(657, 2, 223, 5, NULL, NULL),
(658, 2, 224, 5, NULL, NULL),
(659, 2, 225, 5, NULL, NULL),
(660, 2, 226, 5, NULL, NULL),
(661, 2, 227, 5, NULL, NULL),
(662, 2, 228, 5, NULL, NULL),
(663, 2, 229, 5, NULL, NULL),
(664, 2, 230, 5, NULL, NULL),
(665, 2, 231, 5, NULL, NULL),
(666, 2, 232, 5, NULL, NULL),
(667, 2, 233, 5, NULL, NULL),
(668, 2, 234, 5, NULL, NULL),
(669, 2, 235, 5, NULL, NULL),
(670, 2, 236, 5, NULL, NULL),
(671, 2, 237, 5, NULL, NULL),
(672, 2, 238, 5, NULL, NULL),
(673, 2, 239, 5, NULL, NULL),
(674, 2, 240, 5, NULL, NULL),
(675, 2, 241, 4, NULL, NULL),
(676, 2, 242, 5, NULL, NULL),
(677, 2, 243, 5, NULL, NULL),
(678, 2, 244, 5, NULL, NULL),
(679, 2, 245, 5, NULL, NULL),
(680, 2, 246, 5, NULL, NULL),
(681, 2, 247, 5, NULL, NULL),
(682, 2, 248, 5, NULL, NULL),
(683, 2, 249, 5, NULL, NULL),
(684, 2, 250, 5, NULL, NULL),
(685, 2, 251, 5, NULL, NULL),
(686, 2, 252, 5, NULL, NULL),
(687, 2, 253, 5, NULL, NULL),
(688, 2, 254, 5, NULL, NULL),
(689, 2, 255, 2, NULL, NULL),
(690, 2, 256, 5, NULL, NULL),
(691, 2, 257, 5, NULL, NULL),
(692, 2, 258, 5, NULL, NULL),
(693, 2, 259, 5, NULL, NULL),
(694, 2, 260, 4, NULL, NULL),
(695, 2, 261, 5, NULL, NULL),
(696, 2, 262, 4, NULL, NULL),
(697, 2, 263, 5, NULL, NULL),
(698, 2, 264, 5, NULL, NULL),
(699, 2, 265, 4, NULL, NULL),
(700, 2, 266, 5, NULL, NULL),
(701, 2, 267, 5, NULL, NULL),
(702, 2, 268, 5, NULL, NULL),
(703, 2, 269, 5, NULL, NULL),
(704, 2, 270, 5, NULL, NULL),
(705, 2, 271, 5, NULL, NULL),
(706, 2, 272, 5, NULL, NULL),
(707, 2, 273, 5, NULL, NULL),
(708, 2, 274, 5, NULL, NULL),
(709, 2, 275, 5, NULL, NULL),
(710, 2, 276, 5, NULL, NULL),
(711, 2, 277, 5, NULL, NULL),
(712, 2, 278, 5, NULL, NULL),
(713, 2, 279, 5, NULL, NULL),
(714, 2, 280, 5, NULL, NULL),
(715, 2, 281, 5, NULL, NULL),
(716, 2, 282, 5, NULL, NULL),
(717, 2, 283, 5, NULL, NULL),
(718, 2, 284, 5, NULL, NULL),
(719, 2, 285, 5, NULL, NULL),
(720, 2, 286, 5, NULL, NULL),
(721, 2, 287, 5, NULL, NULL),
(722, 2, 288, 5, NULL, NULL),
(723, 2, 289, 5, NULL, NULL),
(724, 2, 290, 5, NULL, NULL),
(725, 2, 291, 5, NULL, NULL),
(726, 2, 292, 5, NULL, NULL),
(727, 2, 293, 5, NULL, NULL),
(728, 2, 294, 5, NULL, NULL),
(729, 2, 295, 5, NULL, NULL),
(730, 2, 296, 5, NULL, NULL),
(731, 2, 297, 5, NULL, NULL),
(732, 2, 298, 5, NULL, NULL),
(733, 2, 299, 5, NULL, NULL),
(734, 2, 300, 5, NULL, NULL),
(735, 2, 301, 5, NULL, NULL),
(736, 2, 302, 5, NULL, NULL),
(737, 2, 303, 5, NULL, NULL),
(738, 2, 304, 5, NULL, NULL),
(739, 2, 305, 5, NULL, NULL),
(740, 2, 306, 5, NULL, NULL),
(741, 2, 307, 5, NULL, NULL),
(742, 2, 308, 5, NULL, NULL),
(743, 2, 309, 4, NULL, NULL),
(744, 2, 310, 2, NULL, NULL),
(745, 2, 311, 5, NULL, NULL),
(746, 2, 312, 5, NULL, NULL),
(747, 2, 313, 5, NULL, NULL),
(748, 2, 314, 5, NULL, NULL),
(749, 2, 315, 5, NULL, NULL),
(750, 2, 316, 5, NULL, NULL),
(751, 2, 317, 5, NULL, NULL),
(752, 2, 318, 5, NULL, NULL),
(753, 2, 319, 5, NULL, NULL),
(754, 2, 320, 5, NULL, NULL),
(755, 2, 321, 5, NULL, NULL),
(756, 2, 322, 5, NULL, NULL),
(757, 2, 323, 5, NULL, NULL),
(758, 2, 324, 5, NULL, NULL),
(759, 2, 325, 5, NULL, NULL),
(760, 2, 326, 5, NULL, NULL),
(761, 2, 329, 5, NULL, NULL),
(762, 2, 330, 5, NULL, NULL),
(763, 2, 331, 5, NULL, NULL),
(764, 2, 332, 5, NULL, NULL),
(765, 2, 333, 5, NULL, NULL),
(766, 2, 334, 5, NULL, NULL),
(767, 2, 335, 5, NULL, NULL),
(768, 2, 336, 5, NULL, NULL),
(769, 2, 337, 5, NULL, NULL),
(770, 2, 338, 5, NULL, NULL),
(771, 2, 339, 5, NULL, NULL),
(772, 2, 340, 5, NULL, NULL),
(773, 2, 341, 5, NULL, NULL),
(774, 2, 342, 5, NULL, NULL),
(775, 2, 343, 5, NULL, NULL),
(776, 2, 344, 3, NULL, '2026-01-14 14:18:12'),
(777, 2, 345, 5, NULL, NULL),
(778, 2, 346, 5, NULL, NULL),
(779, 2, 347, 5, NULL, NULL),
(780, 2, 348, 5, NULL, NULL),
(781, 2, 349, 5, NULL, NULL),
(782, 2, 350, 4, NULL, '2026-01-14 14:37:34'),
(783, 2, 351, 5, NULL, NULL),
(784, 2, 352, 5, NULL, NULL),
(785, 2, 353, 1, NULL, '2026-01-14 14:38:05'),
(786, 2, 354, 5, NULL, NULL),
(787, 2, 355, 5, NULL, NULL),
(788, 2, 356, 5, NULL, NULL),
(789, 2, 357, 5, NULL, NULL),
(790, 2, 358, 5, NULL, NULL),
(791, 2, 359, 5, NULL, NULL),
(792, 2, 360, 5, NULL, NULL),
(793, 2, 361, 5, NULL, NULL),
(794, 2, 362, 5, NULL, NULL),
(795, 2, 363, 5, NULL, NULL),
(796, 2, 364, 5, NULL, NULL),
(797, 2, 365, 5, NULL, NULL),
(798, 2, 366, 5, NULL, NULL),
(799, 2, 367, 5, NULL, NULL),
(800, 2, 368, 5, NULL, NULL),
(801, 2, 369, 5, NULL, NULL),
(802, 2, 370, 5, NULL, NULL),
(803, 2, 371, 5, NULL, NULL),
(804, 2, 372, 5, NULL, NULL),
(805, 2, 373, 5, NULL, NULL),
(806, 2, 374, 5, NULL, NULL),
(807, 2, 375, 5, NULL, NULL),
(808, 2, 376, 3, NULL, '2026-01-14 14:38:40'),
(809, 2, 377, 5, NULL, NULL),
(810, 2, 378, 5, NULL, NULL),
(811, 2, 379, 5, NULL, NULL),
(812, 2, 380, 5, NULL, NULL),
(813, 2, 381, 5, NULL, NULL),
(814, 2, 382, 5, NULL, NULL),
(815, 2, 383, 5, NULL, NULL),
(816, 2, 384, 5, NULL, NULL),
(817, 2, 385, 5, NULL, NULL),
(818, 2, 386, 5, NULL, NULL),
(819, 2, 421, 5, NULL, NULL),
(820, 2, 422, 5, NULL, NULL),
(821, 2, 423, 5, NULL, NULL),
(822, 2, 424, 5, NULL, NULL),
(823, 2, 425, 5, NULL, NULL),
(824, 2, 426, 5, NULL, NULL),
(825, 2, 427, 5, NULL, NULL),
(826, 2, 428, 5, NULL, NULL),
(827, 2, 429, 5, NULL, NULL),
(828, 2, 430, 5, NULL, NULL),
(829, 2, 431, 5, NULL, NULL),
(830, 2, 432, 5, NULL, NULL),
(831, 2, 433, 5, NULL, NULL),
(832, 2, 434, 5, NULL, NULL),
(833, 2, 435, 5, NULL, NULL),
(834, 2, 436, 5, NULL, NULL),
(835, 2, 437, 5, NULL, NULL),
(836, 2, 438, 5, NULL, NULL),
(837, 2, 439, 5, NULL, NULL),
(838, 2, 440, 5, NULL, NULL),
(839, 2, 441, 5, NULL, NULL),
(840, 2, 442, 5, NULL, NULL),
(841, 2, 443, 5, NULL, NULL),
(842, 2, 444, 5, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_taskboard_settings`
--

DROP TABLE IF EXISTS `user_taskboard_settings`;
CREATE TABLE IF NOT EXISTS `user_taskboard_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `board_column_id` int UNSIGNED NOT NULL,
  `collapsed` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_taskboard_settings_company_id_foreign` (`company_id`),
  KEY `user_taskboard_settings_user_id_foreign` (`user_id`),
  KEY `user_taskboard_settings_board_column_id_foreign` (`board_column_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_zoom_meeting`
--

DROP TABLE IF EXISTS `user_zoom_meeting`;
CREATE TABLE IF NOT EXISTS `user_zoom_meeting` (
  `user_id` int UNSIGNED NOT NULL,
  `zoom_meeting_id` bigint UNSIGNED NOT NULL,
  KEY `user_zoom_meeting_user_id_foreign` (`user_id`),
  KEY `user_zoom_meeting_zoom_meeting_id_foreign` (`zoom_meeting_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `visa_details`
--

DROP TABLE IF EXISTS `visa_details`;
CREATE TABLE IF NOT EXISTS `visa_details` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `country_id` int UNSIGNED DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `visa_number` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `issue_date` date NOT NULL,
  `expiry_date` date NOT NULL,
  `file` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alert_before_months` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `visa_details_company_id_foreign` (`company_id`),
  KEY `visa_details_user_id_foreign` (`user_id`),
  KEY `visa_details_added_by_foreign` (`added_by`),
  KEY `visa_details_country_id_foreign` (`country_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `webhooks_global_settings`
--

DROP TABLE IF EXISTS `webhooks_global_settings`;
CREATE TABLE IF NOT EXISTS `webhooks_global_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `purchase_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supported_until` timestamp NULL DEFAULT NULL,
  `purchased_on` timestamp NULL DEFAULT NULL,
  `license_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notify_update` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `webhooks_global_settings`
--

INSERT INTO `webhooks_global_settings` (`id`, `purchase_code`, `supported_until`, `purchased_on`, `license_type`, `notify_update`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, NULL, NULL, 1, '2026-01-13 21:55:19', '2026-01-13 21:55:19');

-- --------------------------------------------------------

--
-- Table structure for table `webhooks_logs`
--

DROP TABLE IF EXISTS `webhooks_logs`;
CREATE TABLE IF NOT EXISTS `webhooks_logs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED NOT NULL,
  `webhooks_setting_id` bigint UNSIGNED NOT NULL,
  `method` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `webhook_for` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `raw_content` text COLLATE utf8mb4_unicode_ci,
  `headers` text COLLATE utf8mb4_unicode_ci,
  `response` text COLLATE utf8mb4_unicode_ci,
  `response_code` int DEFAULT '200',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `webhooks_logs_webhooks_setting_id_foreign` (`webhooks_setting_id`),
  KEY `webhooks_logs_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `webhooks_requests`
--

DROP TABLE IF EXISTS `webhooks_requests`;
CREATE TABLE IF NOT EXISTS `webhooks_requests` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `webhooks_setting_id` bigint UNSIGNED DEFAULT NULL,
  `headers_key` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `headers_value` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `request_type` enum('headers','body') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'headers',
  `body_key` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `body_value` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `webhooks_requests_company_id_foreign` (`company_id`),
  KEY `webhooks_requests_webhooks_setting_id_foreign` (`webhooks_setting_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `webhooks_settings`
--

DROP TABLE IF EXISTS `webhooks_settings`;
CREATE TABLE IF NOT EXISTS `webhooks_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `webhook_for` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action` tinyint(1) DEFAULT NULL,
  `url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `request_method` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `request_format` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `run_debug` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `webhooks_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `weekly_timesheets`
--

DROP TABLE IF EXISTS `weekly_timesheets`;
CREATE TABLE IF NOT EXISTS `weekly_timesheets` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `approved_by` int UNSIGNED DEFAULT NULL,
  `week_start_date` date NOT NULL,
  `status` enum('pending','approved','draft') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `reason` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `weekly_timesheets_company_id_foreign` (`company_id`),
  KEY `weekly_timesheets_user_id_foreign` (`user_id`),
  KEY `weekly_timesheets_approved_by_foreign` (`approved_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `weekly_timesheet_entries`
--

DROP TABLE IF EXISTS `weekly_timesheet_entries`;
CREATE TABLE IF NOT EXISTS `weekly_timesheet_entries` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED NOT NULL,
  `weekly_timesheet_id` bigint UNSIGNED NOT NULL,
  `task_id` int UNSIGNED DEFAULT NULL,
  `date` date NOT NULL,
  `hours` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `weekly_timesheet_entries_company_id_foreign` (`company_id`),
  KEY `weekly_timesheet_entries_weekly_timesheet_id_foreign` (`weekly_timesheet_id`),
  KEY `weekly_timesheet_entries_task_id_foreign` (`task_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `zoom_categories`
--

DROP TABLE IF EXISTS `zoom_categories`;
CREATE TABLE IF NOT EXISTS `zoom_categories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `category_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `zoom_categories_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `zoom_global_settings`
--

DROP TABLE IF EXISTS `zoom_global_settings`;
CREATE TABLE IF NOT EXISTS `zoom_global_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `purchase_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `license_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supported_until` timestamp NULL DEFAULT NULL,
  `purchased_on` timestamp NULL DEFAULT NULL,
  `notify_update` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `zoom_global_settings`
--

INSERT INTO `zoom_global_settings` (`id`, `purchase_code`, `license_type`, `supported_until`, `purchased_on`, `notify_update`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, NULL, NULL, 1, '2026-01-13 21:57:27', '2026-01-13 21:57:27');

-- --------------------------------------------------------

--
-- Table structure for table `zoom_meetings`
--

DROP TABLE IF EXISTS `zoom_meetings`;
CREATE TABLE IF NOT EXISTS `zoom_meetings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `meeting_id` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` int UNSIGNED NOT NULL,
  `meeting_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label_color` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` mediumtext COLLATE utf8mb4_unicode_ci,
  `start_date_time` datetime NOT NULL,
  `end_date_time` datetime NOT NULL,
  `repeat` tinyint(1) NOT NULL DEFAULT '0',
  `repeat_every` int DEFAULT NULL,
  `repeat_cycles` int DEFAULT NULL,
  `repeat_type` enum('day','week','month','year') COLLATE utf8mb4_unicode_ci NOT NULL,
  `send_reminder` tinyint(1) NOT NULL DEFAULT '0',
  `remind_time` int DEFAULT NULL,
  `remind_type` enum('day','hour','minute') COLLATE utf8mb4_unicode_ci NOT NULL,
  `host_video` tinyint(1) NOT NULL DEFAULT '0',
  `participant_video` tinyint(1) NOT NULL DEFAULT '0',
  `start_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `join_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('waiting','live','canceled','finished') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'waiting',
  `project_id` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source_meeting_id` bigint UNSIGNED DEFAULT NULL,
  `occurrence_id` bigint DEFAULT NULL,
  `occurrence_order` int DEFAULT NULL,
  `category_id` bigint UNSIGNED DEFAULT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `zoom_meetings_created_by_foreign` (`created_by`),
  KEY `zoom_meetings_project_id_foreign` (`project_id`),
  KEY `zoom_meetings_source_meeting_id_foreign` (`source_meeting_id`),
  KEY `zoom_meetings_category_id_foreign` (`category_id`),
  KEY `zoom_meetings_added_by_foreign` (`added_by`),
  KEY `zoom_meetings_last_updated_by_foreign` (`last_updated_by`),
  KEY `zoom_meetings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `zoom_meeting_notes`
--

DROP TABLE IF EXISTS `zoom_meeting_notes`;
CREATE TABLE IF NOT EXISTS `zoom_meeting_notes` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `zoom_meeting_id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `note` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `added_by` int UNSIGNED DEFAULT NULL,
  `last_updated_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `zoom_meeting_notes_company_id_foreign` (`company_id`),
  KEY `zoom_meeting_notes_zoom_meeting_id_foreign` (`zoom_meeting_id`),
  KEY `zoom_meeting_notes_user_id_foreign` (`user_id`),
  KEY `zoom_meeting_added_by_foreign` (`added_by`),
  KEY `zoom_meeting_last_updated_by_foreign` (`last_updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `zoom_notification_settings`
--

DROP TABLE IF EXISTS `zoom_notification_settings`;
CREATE TABLE IF NOT EXISTS `zoom_notification_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `setting_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `send_email` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `send_slack` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `zoom_notification_settings_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `zoom_notification_settings`
--

INSERT INTO `zoom_notification_settings` (`id`, `company_id`, `setting_name`, `send_email`, `send_slack`, `slug`, `created_at`, `updated_at`) VALUES
(1, 1, 'Zoom Meeting Created', 'no', 'no', 'zoom-meeting-created', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `zoom_setting`
--

DROP TABLE IF EXISTS `zoom_setting`;
CREATE TABLE IF NOT EXISTS `zoom_setting` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `company_id` int UNSIGNED DEFAULT NULL,
  `api_key` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `secret_key` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `meeting_app` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'in_app',
  `secret_token` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meeting_client_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meeting_client_secret` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `zoom_setting_company_id_foreign` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `zoom_setting`
--

INSERT INTO `zoom_setting` (`id`, `company_id`, `api_key`, `secret_key`, `created_at`, `updated_at`, `meeting_app`, `secret_token`, `account_id`, `meeting_client_id`, `meeting_client_secret`) VALUES
(1, 1, NULL, NULL, '2026-01-13 21:57:26', '2026-01-13 21:57:26', 'in_app', NULL, NULL, NULL, NULL);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `accept_estimates`
--
ALTER TABLE `accept_estimates`
  ADD CONSTRAINT `accept_estimates_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `accept_estimates_estimate_id_foreign` FOREIGN KEY (`estimate_id`) REFERENCES `estimates` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `application_sources`
--
ALTER TABLE `application_sources`
  ADD CONSTRAINT `application_sources_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `appreciations`
--
ALTER TABLE `appreciations`
  ADD CONSTRAINT `appreciations_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `appreciations_award_id_foreign` FOREIGN KEY (`award_id`) REFERENCES `awards` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `appreciations_award_to_foreign` FOREIGN KEY (`award_to`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `appreciations_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `assets`
--
ALTER TABLE `assets`
  ADD CONSTRAINT `assets_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `assets_asset_type_id_foreign` FOREIGN KEY (`asset_type_id`) REFERENCES `asset_types` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `assets_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `assets_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `asset_lending_history`
--
ALTER TABLE `asset_lending_history`
  ADD CONSTRAINT `asset_lending_history_asset_id_foreign` FOREIGN KEY (`asset_id`) REFERENCES `assets` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `asset_lending_history_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `asset_lending_history_lender_id_foreign` FOREIGN KEY (`lender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `asset_lending_history_returner_id_foreign` FOREIGN KEY (`returner_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `asset_lending_history_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `asset_types`
--
ALTER TABLE `asset_types`
  ADD CONSTRAINT `asset_types_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `attendances`
--
ALTER TABLE `attendances`
  ADD CONSTRAINT `attendances_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `attendances_clock_out_time_location_id_foreign` FOREIGN KEY (`clock_out_time_location_id`) REFERENCES `company_addresses` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `attendances_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `attendances_employee_shift_id_foreign` FOREIGN KEY (`employee_shift_id`) REFERENCES `employee_shifts` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `attendances_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `attendances_location_id_foreign` FOREIGN KEY (`location_id`) REFERENCES `company_addresses` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `attendances_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `attendance_settings`
--
ALTER TABLE `attendance_settings`
  ADD CONSTRAINT `attendance_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `attendance_settings_default_employee_shift_foreign` FOREIGN KEY (`default_employee_shift`) REFERENCES `employee_shifts` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `automate_shifts`
--
ALTER TABLE `automate_shifts`
  ADD CONSTRAINT `automate_shifts_employee_shift_rotation_id_foreign` FOREIGN KEY (`employee_shift_rotation_id`) REFERENCES `employee_shift_rotations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `automate_shifts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `awards`
--
ALTER TABLE `awards`
  ADD CONSTRAINT `awards_award_icon_id_foreign` FOREIGN KEY (`award_icon_id`) REFERENCES `award_icons` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `awards_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `bank_accounts`
--
ALTER TABLE `bank_accounts`
  ADD CONSTRAINT `bank_accounts_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `bank_accounts_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `bank_accounts_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `bank_accounts_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `bank_transactions`
--
ALTER TABLE `bank_transactions`
  ADD CONSTRAINT `bank_transactions_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `bank_transactions_bank_account_id_foreign` FOREIGN KEY (`bank_account_id`) REFERENCES `bank_accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `bank_transactions_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `bank_transactions_expense_id_foreign` FOREIGN KEY (`expense_id`) REFERENCES `expenses` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `bank_transactions_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `bank_transactions_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `bank_transactions_payment_id_foreign` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `bank_transactions_purchase_payment_id_foreign` FOREIGN KEY (`purchase_payment_id`) REFERENCES `purchase_vendor_payments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `client_categories`
--
ALTER TABLE `client_categories`
  ADD CONSTRAINT `client_categories_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `client_contacts`
--
ALTER TABLE `client_contacts`
  ADD CONSTRAINT `client_contacts_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `client_contacts_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `client_contacts_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `client_contacts_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `client_contacts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `client_details`
--
ALTER TABLE `client_details`
  ADD CONSTRAINT `client_details_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `client_details_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `client_categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `client_details_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `client_details_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `client_details_sub_category_id_foreign` FOREIGN KEY (`sub_category_id`) REFERENCES `client_sub_categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `client_details_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `client_docs`
--
ALTER TABLE `client_docs`
  ADD CONSTRAINT `client_docs_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `client_docs_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `client_docs_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `client_docs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `client_notes`
--
ALTER TABLE `client_notes`
  ADD CONSTRAINT `client_notes_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `client_notes_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `client_notes_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `client_notes_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `client_notes_member_id_foreign` FOREIGN KEY (`member_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `client_sub_categories`
--
ALTER TABLE `client_sub_categories`
  ADD CONSTRAINT `client_sub_categories_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `client_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `client_sub_categories_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `client_user_notes`
--
ALTER TABLE `client_user_notes`
  ADD CONSTRAINT `client_user_notes_client_note_id_foreign` FOREIGN KEY (`client_note_id`) REFERENCES `client_notes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `client_user_notes_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `client_user_notes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `companies`
--
ALTER TABLE `companies`
  ADD CONSTRAINT `companies_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `companies_default_task_status_foreign` FOREIGN KEY (`default_task_status`) REFERENCES `taskboard_columns` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `companies_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `company_addresses`
--
ALTER TABLE `company_addresses`
  ADD CONSTRAINT `company_addresses_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `company_addresses_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `contracts`
--
ALTER TABLE `contracts`
  ADD CONSTRAINT `contracts_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `contracts_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `contracts_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `contracts_contract_type_id_foreign` FOREIGN KEY (`contract_type_id`) REFERENCES `contract_types` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `contracts_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `contracts_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `contracts_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `contracts_sign_by_foreign` FOREIGN KEY (`sign_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `contract_discussions`
--
ALTER TABLE `contract_discussions`
  ADD CONSTRAINT `contract_discussions_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `contract_discussions_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `contract_discussions_contract_id_foreign` FOREIGN KEY (`contract_id`) REFERENCES `contracts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `contract_discussions_from_foreign` FOREIGN KEY (`from`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `contract_discussions_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `contract_files`
--
ALTER TABLE `contract_files`
  ADD CONSTRAINT `contract_files_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `contract_files_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `contract_files_contract_id_foreign` FOREIGN KEY (`contract_id`) REFERENCES `contracts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `contract_files_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `contract_files_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `contract_renews`
--
ALTER TABLE `contract_renews`
  ADD CONSTRAINT `contract_renews_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `contract_renews_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `contract_renews_contract_id_foreign` FOREIGN KEY (`contract_id`) REFERENCES `contracts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `contract_renews_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `contract_renews_renewed_by_foreign` FOREIGN KEY (`renewed_by`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `contract_signs`
--
ALTER TABLE `contract_signs`
  ADD CONSTRAINT `contract_signs_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `contract_signs_contract_id_foreign` FOREIGN KEY (`contract_id`) REFERENCES `contracts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `contract_templates`
--
ALTER TABLE `contract_templates`
  ADD CONSTRAINT `contract_templates_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `contract_templates_contract_type_id_foreign` FOREIGN KEY (`contract_type_id`) REFERENCES `contract_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `contract_templates_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `contract_types`
--
ALTER TABLE `contract_types`
  ADD CONSTRAINT `contract_types_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `conversation`
--
ALTER TABLE `conversation`
  ADD CONSTRAINT `conversation_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `conversation_reply`
--
ALTER TABLE `conversation_reply`
  ADD CONSTRAINT `conversation_reply_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `conversation_reply_conversation_id_foreign` FOREIGN KEY (`conversation_id`) REFERENCES `conversation` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `conversation_reply_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `credit_notes`
--
ALTER TABLE `credit_notes`
  ADD CONSTRAINT `credit_notes_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `credit_notes_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `credit_notes_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `credit_notes_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `credit_notes_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `credit_notes_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `credit_note_items`
--
ALTER TABLE `credit_note_items`
  ADD CONSTRAINT `credit_note_items_credit_note_id_foreign` FOREIGN KEY (`credit_note_id`) REFERENCES `credit_notes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `credit_note_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `credit_note_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `unit_types` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `credit_note_item_images`
--
ALTER TABLE `credit_note_item_images`
  ADD CONSTRAINT `credit_note_item_images_credit_note_item_id_foreign` FOREIGN KEY (`credit_note_item_id`) REFERENCES `credit_note_items` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `currencies`
--
ALTER TABLE `currencies`
  ADD CONSTRAINT `currencies_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `currency_format_settings`
--
ALTER TABLE `currency_format_settings`
  ADD CONSTRAINT `currency_format_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `custom_fields`
--
ALTER TABLE `custom_fields`
  ADD CONSTRAINT `custom_fields_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `custom_fields_custom_field_group_id_foreign` FOREIGN KEY (`custom_field_group_id`) REFERENCES `custom_field_groups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `custom_fields_data`
--
ALTER TABLE `custom_fields_data`
  ADD CONSTRAINT `custom_fields_data_custom_field_id_foreign` FOREIGN KEY (`custom_field_id`) REFERENCES `custom_fields` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `custom_field_groups`
--
ALTER TABLE `custom_field_groups`
  ADD CONSTRAINT `custom_field_groups_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `custom_link_settings`
--
ALTER TABLE `custom_link_settings`
  ADD CONSTRAINT `custom_link_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `dashboard_widgets`
--
ALTER TABLE `dashboard_widgets`
  ADD CONSTRAINT `dashboard_widgets_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `deals`
--
ALTER TABLE `deals`
  ADD CONSTRAINT `deals_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `deals_agent_id_foreign` FOREIGN KEY (`agent_id`) REFERENCES `lead_agents` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `deals_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `lead_category` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `deals_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `deals_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `deals_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `deals_lead_id_foreign` FOREIGN KEY (`lead_id`) REFERENCES `leads` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `deals_lead_pipeline_id_foreign` FOREIGN KEY (`lead_pipeline_id`) REFERENCES `lead_pipelines` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `deals_pipeline_stage_id_foreign` FOREIGN KEY (`pipeline_stage_id`) REFERENCES `pipeline_stages` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `deal_files`
--
ALTER TABLE `deal_files`
  ADD CONSTRAINT `deal_files_deal_id_foreign` FOREIGN KEY (`deal_id`) REFERENCES `deals` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_files_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_files_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_files_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `deal_histories`
--
ALTER TABLE `deal_histories`
  ADD CONSTRAINT `deal_histories_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `deal_histories_deal_id_foreign` FOREIGN KEY (`deal_id`) REFERENCES `deals` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `deal_histories_deal_stage_to_id_foreign` FOREIGN KEY (`deal_stage_to_id`) REFERENCES `pipeline_stages` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `deal_notes`
--
ALTER TABLE `deal_notes`
  ADD CONSTRAINT `deal_notes_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `deal_notes_deal_id_foreign` FOREIGN KEY (`deal_id`) REFERENCES `deals` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `deal_notes_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `designations`
--
ALTER TABLE `designations`
  ADD CONSTRAINT `designations_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `designations_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `designations_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `devices`
--
ALTER TABLE `devices`
  ADD CONSTRAINT `devices_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `device_user`
--
ALTER TABLE `device_user`
  ADD CONSTRAINT `device_user_device_id_foreign` FOREIGN KEY (`device_id`) REFERENCES `track_devices` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `discussions`
--
ALTER TABLE `discussions`
  ADD CONSTRAINT `discussions_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `discussions_best_answer_id_foreign` FOREIGN KEY (`best_answer_id`) REFERENCES `discussion_replies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `discussions_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `discussions_discussion_category_id_foreign` FOREIGN KEY (`discussion_category_id`) REFERENCES `discussion_categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `discussions_last_reply_by_id_foreign` FOREIGN KEY (`last_reply_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `discussions_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `discussions_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `discussions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `discussion_categories`
--
ALTER TABLE `discussion_categories`
  ADD CONSTRAINT `discussion_categories_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `discussion_files`
--
ALTER TABLE `discussion_files`
  ADD CONSTRAINT `discussion_files_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `discussion_files_discussion_id_foreign` FOREIGN KEY (`discussion_id`) REFERENCES `discussions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `discussion_files_discussion_reply_id_foreign` FOREIGN KEY (`discussion_reply_id`) REFERENCES `discussion_replies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `discussion_files_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `discussion_replies`
--
ALTER TABLE `discussion_replies`
  ADD CONSTRAINT `discussion_replies_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `discussion_replies_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `discussion_replies_discussion_id_foreign` FOREIGN KEY (`discussion_id`) REFERENCES `discussions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `discussion_replies_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `email_notification_settings`
--
ALTER TABLE `email_notification_settings`
  ADD CONSTRAINT `email_notification_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `emergency_contacts`
--
ALTER TABLE `emergency_contacts`
  ADD CONSTRAINT `emergency_contacts_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `emergency_contacts_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `emergency_contacts_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `emergency_contacts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employee_activity`
--
ALTER TABLE `employee_activity`
  ADD CONSTRAINT `employee_activity_deal_id_foreign` FOREIGN KEY (`deal_id`) REFERENCES `deals` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `employee_details`
--
ALTER TABLE `employee_details`
  ADD CONSTRAINT `employee_details_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_details_company_address_id_foreign` FOREIGN KEY (`company_address_id`) REFERENCES `company_addresses` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `employee_details_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_details_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `teams` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_details_designation_id_foreign` FOREIGN KEY (`designation_id`) REFERENCES `designations` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_details_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_details_reporting_to_foreign` FOREIGN KEY (`reporting_to`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_details_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employee_docs`
--
ALTER TABLE `employee_docs`
  ADD CONSTRAINT `employee_docs_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_docs_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_docs_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_docs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employee_document_expiries`
--
ALTER TABLE `employee_document_expiries`
  ADD CONSTRAINT `employee_document_expiries_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_document_expiries_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_document_expiries_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_document_expiries_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employee_leave_quotas`
--
ALTER TABLE `employee_leave_quotas`
  ADD CONSTRAINT `employee_leave_quotas_leave_type_id_foreign` FOREIGN KEY (`leave_type_id`) REFERENCES `leave_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_leave_quotas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employee_leave_quota_histories`
--
ALTER TABLE `employee_leave_quota_histories`
  ADD CONSTRAINT `employee_leave_quota_histories_leave_type_id_foreign` FOREIGN KEY (`leave_type_id`) REFERENCES `leave_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_leave_quota_histories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employee_monthly_salaries`
--
ALTER TABLE `employee_monthly_salaries`
  ADD CONSTRAINT `employee_monthly_salaries_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_monthly_salaries_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `employee_payroll_cycles`
--
ALTER TABLE `employee_payroll_cycles`
  ADD CONSTRAINT `employee_payroll_cycles_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_payroll_cycles_payroll_cycle_id_foreign` FOREIGN KEY (`payroll_cycle_id`) REFERENCES `payroll_cycles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_payroll_cycles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `employee_salary_groups`
--
ALTER TABLE `employee_salary_groups`
  ADD CONSTRAINT `employee_salary_groups_salary_group_id_foreign` FOREIGN KEY (`salary_group_id`) REFERENCES `salary_groups` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `employee_salary_groups_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `employee_shifts`
--
ALTER TABLE `employee_shifts`
  ADD CONSTRAINT `employee_shifts_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employee_shift_change_requests`
--
ALTER TABLE `employee_shift_change_requests`
  ADD CONSTRAINT `employee_shift_change_requests_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_shift_change_requests_employee_shift_id_foreign` FOREIGN KEY (`employee_shift_id`) REFERENCES `employee_shifts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_shift_change_requests_shift_schedule_id_foreign` FOREIGN KEY (`shift_schedule_id`) REFERENCES `employee_shift_schedules` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employee_shift_rotations`
--
ALTER TABLE `employee_shift_rotations`
  ADD CONSTRAINT `employee_shift_rotations_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employee_shift_schedules`
--
ALTER TABLE `employee_shift_schedules`
  ADD CONSTRAINT `employee_shift_schedules_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_shift_schedules_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_shift_schedules_employee_shift_id_foreign` FOREIGN KEY (`employee_shift_id`) REFERENCES `employee_shifts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_shift_schedules_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_shift_schedules_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employee_skills`
--
ALTER TABLE `employee_skills`
  ADD CONSTRAINT `employee_skills_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_skills_skill_id_foreign` FOREIGN KEY (`skill_id`) REFERENCES `skills` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_skills_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employee_teams`
--
ALTER TABLE `employee_teams`
  ADD CONSTRAINT `employee_teams_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_teams_team_id_foreign` FOREIGN KEY (`team_id`) REFERENCES `teams` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employee_teams_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employee_variable_salaries`
--
ALTER TABLE `employee_variable_salaries`
  ADD CONSTRAINT `employee_variable_salaries_monthly_salary_id_foreign` FOREIGN KEY (`monthly_salary_id`) REFERENCES `employee_monthly_salaries` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `employee_variable_salaries_variable_component_id_foreign` FOREIGN KEY (`variable_component_id`) REFERENCES `salary_components` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `estimates`
--
ALTER TABLE `estimates`
  ADD CONSTRAINT `estimates_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `estimates_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `estimates_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `estimates_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `estimates_estimate_request_id_foreign` FOREIGN KEY (`estimate_request_id`) REFERENCES `estimate_requests` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `estimates_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `estimates_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `estimate_items`
--
ALTER TABLE `estimate_items`
  ADD CONSTRAINT `estimate_items_estimate_id_foreign` FOREIGN KEY (`estimate_id`) REFERENCES `estimates` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `estimate_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `estimate_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `unit_types` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `estimate_item_images`
--
ALTER TABLE `estimate_item_images`
  ADD CONSTRAINT `estimate_item_images_estimate_item_id_foreign` FOREIGN KEY (`estimate_item_id`) REFERENCES `estimate_items` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `estimate_requests`
--
ALTER TABLE `estimate_requests`
  ADD CONSTRAINT `estimate_requests_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `estimate_requests_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `estimate_requests_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `estimate_requests_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `estimate_requests_estimate_id_foreign` FOREIGN KEY (`estimate_id`) REFERENCES `estimates` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `estimate_requests_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `estimate_templates`
--
ALTER TABLE `estimate_templates`
  ADD CONSTRAINT `estimate_templates_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `estimate_templates_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `estimate_templates_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `estimate_templates_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `estimate_template_items`
--
ALTER TABLE `estimate_template_items`
  ADD CONSTRAINT `estimate_template_items_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `estimate_template_items_estimate_template_id_foreign` FOREIGN KEY (`estimate_template_id`) REFERENCES `estimate_templates` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `estimate_template_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `estimate_template_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `unit_types` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `estimate_template_item_images`
--
ALTER TABLE `estimate_template_item_images`
  ADD CONSTRAINT `estimate_template_item_images_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `estimate_template_item_images_estimate_template_item_id_foreign` FOREIGN KEY (`estimate_template_item_id`) REFERENCES `estimate_template_items` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `events_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `events_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `events_host_foreign` FOREIGN KEY (`host`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `events_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `events_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `events` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `event_attendees`
--
ALTER TABLE `event_attendees`
  ADD CONSTRAINT `event_attendees_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `event_attendees_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `event_attendees_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `event_files`
--
ALTER TABLE `event_files`
  ADD CONSTRAINT `event_files_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `event_files_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `event_files_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `event_files_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `expenses`
--
ALTER TABLE `expenses`
  ADD CONSTRAINT `expenses_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_approver_id_foreign` FOREIGN KEY (`approver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_bank_account_id_foreign` FOREIGN KEY (`bank_account_id`) REFERENCES `bank_accounts` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `expenses_category` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_default_currency_id_foreign` FOREIGN KEY (`default_currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_expenses_recurring_id_foreign` FOREIGN KEY (`expenses_recurring_id`) REFERENCES `expenses_recurring` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `expenses_category`
--
ALTER TABLE `expenses_category`
  ADD CONSTRAINT `expenses_category_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_category_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_category_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `expenses_category_roles`
--
ALTER TABLE `expenses_category_roles`
  ADD CONSTRAINT `expenses_category_roles_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_category_roles_expenses_category_id_foreign` FOREIGN KEY (`expenses_category_id`) REFERENCES `expenses_category` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_category_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `expenses_recurring`
--
ALTER TABLE `expenses_recurring`
  ADD CONSTRAINT `expenses_recurring_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_recurring_bank_account_id_foreign` FOREIGN KEY (`bank_account_id`) REFERENCES `bank_accounts` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_recurring_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `expenses_category` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_recurring_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_recurring_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_recurring_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_recurring_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_recurring_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_recurring_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `e_invoice_company_settings`
--
ALTER TABLE `e_invoice_company_settings`
  ADD CONSTRAINT `e_invoice_company_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `file_storage`
--
ALTER TABLE `file_storage`
  ADD CONSTRAINT `file_storage_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `gantt_links`
--
ALTER TABLE `gantt_links`
  ADD CONSTRAINT `gantt_links_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `gantt_links_source_foreign` FOREIGN KEY (`source`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `gantt_links_target_foreign` FOREIGN KEY (`target`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `google_calendar_modules`
--
ALTER TABLE `google_calendar_modules`
  ADD CONSTRAINT `google_calendar_modules_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `holidays`
--
ALTER TABLE `holidays`
  ADD CONSTRAINT `holidays_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `holidays_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `holidays_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `invoices_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_bank_account_id_foreign` FOREIGN KEY (`bank_account_id`) REFERENCES `bank_accounts` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_company_address_id_foreign` FOREIGN KEY (`company_address_id`) REFERENCES `company_addresses` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_default_currency_id_foreign` FOREIGN KEY (`default_currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_estimate_id_foreign` FOREIGN KEY (`estimate_id`) REFERENCES `estimates` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_invoice_payment_id_foreign` FOREIGN KEY (`invoice_payment_id`) REFERENCES `invoice_payment_details` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_invoice_recurring_id_foreign` FOREIGN KEY (`invoice_recurring_id`) REFERENCES `invoice_recurring` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `invoices_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_offline_method_id_foreign` FOREIGN KEY (`offline_method_id`) REFERENCES `offline_payment_methods` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `invoice_files`
--
ALTER TABLE `invoice_files`
  ADD CONSTRAINT `invoice_files_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_files_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_files_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `invoice_items`
--
ALTER TABLE `invoice_items`
  ADD CONSTRAINT `invoice_items_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `unit_types` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `invoice_item_images`
--
ALTER TABLE `invoice_item_images`
  ADD CONSTRAINT `invoice_item_images_invoice_item_id_foreign` FOREIGN KEY (`invoice_item_id`) REFERENCES `invoice_items` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `invoice_payment_details`
--
ALTER TABLE `invoice_payment_details`
  ADD CONSTRAINT `invoice_payment_details_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `invoice_recurring`
--
ALTER TABLE `invoice_recurring`
  ADD CONSTRAINT `invoice_recurring_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_recurring_bank_account_id_foreign` FOREIGN KEY (`bank_account_id`) REFERENCES `bank_accounts` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_recurring_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_recurring_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_recurring_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_recurring_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_recurring_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_recurring_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_recurring_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `invoice_recurring_items`
--
ALTER TABLE `invoice_recurring_items`
  ADD CONSTRAINT `invoice_recurring_items_invoice_recurring_id_foreign` FOREIGN KEY (`invoice_recurring_id`) REFERENCES `invoice_recurring` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_recurring_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_recurring_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `unit_types` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `invoice_recurring_item_images`
--
ALTER TABLE `invoice_recurring_item_images`
  ADD CONSTRAINT `invoice_recurring_item_images_invoice_recurring_item_id_foreign` FOREIGN KEY (`invoice_recurring_item_id`) REFERENCES `invoice_recurring_items` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `invoice_settings`
--
ALTER TABLE `invoice_settings`
  ADD CONSTRAINT `invoice_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `issues`
--
ALTER TABLE `issues`
  ADD CONSTRAINT `issues_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `issues_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `issues_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `job_interview_stages`
--
ALTER TABLE `job_interview_stages`
  ADD CONSTRAINT `jis_recruit_interview_stage_id_foreign` FOREIGN KEY (`recruit_interview_stage_id`) REFERENCES `recruit_interview_stages` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `job_interview_stages_recruit_job_id_foreign` FOREIGN KEY (`recruit_job_id`) REFERENCES `recruit_jobs` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `knowledge_bases`
--
ALTER TABLE `knowledge_bases`
  ADD CONSTRAINT `knowledge_bases_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `knowledge_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `knowledge_bases_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `knowledge_base_files`
--
ALTER TABLE `knowledge_base_files`
  ADD CONSTRAINT `knowledge_base_files_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `knowledge_base_files_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `knowledge_base_files_knowledge_base_id_foreign` FOREIGN KEY (`knowledge_base_id`) REFERENCES `knowledge_bases` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `knowledge_base_files_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `knowledge_categories`
--
ALTER TABLE `knowledge_categories`
  ADD CONSTRAINT `knowledge_categories_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `leads`
--
ALTER TABLE `leads`
  ADD CONSTRAINT `leads_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `leads_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `lead_category` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `leads_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `leads_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `lead_agents`
--
ALTER TABLE `lead_agents`
  ADD CONSTRAINT `lead_agents_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_agents_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_agents_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_agents_lead_category_id_foreign` FOREIGN KEY (`lead_category_id`) REFERENCES `lead_category` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_agents_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `lead_category`
--
ALTER TABLE `lead_category`
  ADD CONSTRAINT `lead_category_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_category_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_category_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `lead_custom_forms`
--
ALTER TABLE `lead_custom_forms`
  ADD CONSTRAINT `lead_custom_forms_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_custom_forms_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_custom_forms_custom_fields_id_foreign` FOREIGN KEY (`custom_fields_id`) REFERENCES `custom_fields` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_custom_forms_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `lead_follow_up`
--
ALTER TABLE `lead_follow_up`
  ADD CONSTRAINT `lead_follow_up_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_follow_up_deal_id_foreign` FOREIGN KEY (`deal_id`) REFERENCES `deals` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_follow_up_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `lead_notes`
--
ALTER TABLE `lead_notes`
  ADD CONSTRAINT `lead_notes_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_notes_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_notes_lead_id_foreign` FOREIGN KEY (`lead_id`) REFERENCES `leads` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_notes_member_id_foreign` FOREIGN KEY (`member_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `lead_pipelines`
--
ALTER TABLE `lead_pipelines`
  ADD CONSTRAINT `lead_pipelines_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `lead_pipeline_stages`
--
ALTER TABLE `lead_pipeline_stages`
  ADD CONSTRAINT `lead_pipeline_stages_lead_pipeline_id_foreign` FOREIGN KEY (`lead_pipeline_id`) REFERENCES `lead_pipelines` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_pipeline_stages_pipeline_stages_id_foreign` FOREIGN KEY (`pipeline_stages_id`) REFERENCES `pipeline_stages` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `lead_products`
--
ALTER TABLE `lead_products`
  ADD CONSTRAINT `lead_products_deal_id_foreign` FOREIGN KEY (`deal_id`) REFERENCES `deals` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `lead_setting`
--
ALTER TABLE `lead_setting`
  ADD CONSTRAINT `lead_setting_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_setting_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `lead_sources`
--
ALTER TABLE `lead_sources`
  ADD CONSTRAINT `lead_sources_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_sources_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_sources_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `lead_status`
--
ALTER TABLE `lead_status`
  ADD CONSTRAINT `lead_status_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `lead_user_notes`
--
ALTER TABLE `lead_user_notes`
  ADD CONSTRAINT `lead_user_notes_lead_note_id_foreign` FOREIGN KEY (`lead_note_id`) REFERENCES `lead_notes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lead_user_notes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `leaves`
--
ALTER TABLE `leaves`
  ADD CONSTRAINT `leaves_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `leaves_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `leaves_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `leaves_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `leaves_leave_type_id_foreign` FOREIGN KEY (`leave_type_id`) REFERENCES `leave_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `leaves_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `leave_files`
--
ALTER TABLE `leave_files`
  ADD CONSTRAINT `leave_files_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `leave_files_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `leave_files_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `leave_files_leave_id_foreign` FOREIGN KEY (`leave_id`) REFERENCES `leaves` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `leave_files_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `leave_settings`
--
ALTER TABLE `leave_settings`
  ADD CONSTRAINT `leave_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `leave_types`
--
ALTER TABLE `leave_types`
  ADD CONSTRAINT `leave_types_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `letters`
--
ALTER TABLE `letters`
  ADD CONSTRAINT `letters_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `letters_creator_id_foreign` FOREIGN KEY (`creator_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `letters_template_id_foreign` FOREIGN KEY (`template_id`) REFERENCES `letter_templates` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `letters_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `letter_templates`
--
ALTER TABLE `letter_templates`
  ADD CONSTRAINT `letter_templates_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `login_expiries`
--
ALTER TABLE `login_expiries`
  ADD CONSTRAINT `login_expiries_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `log_time_for`
--
ALTER TABLE `log_time_for`
  ADD CONSTRAINT `log_time_for_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `mention_users`
--
ALTER TABLE `mention_users`
  ADD CONSTRAINT `mention_users_discussion_id_foreign` FOREIGN KEY (`discussion_id`) REFERENCES `discussions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mention_users_discussion_reply_id_foreign` FOREIGN KEY (`discussion_reply_id`) REFERENCES `discussion_replies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mention_users_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mention_users_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mention_users_project_note_id_foreign` FOREIGN KEY (`project_note_id`) REFERENCES `project_notes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mention_users_task_comment_id_foreign` FOREIGN KEY (`task_comment_id`) REFERENCES `task_comments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mention_users_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mention_users_task_note_id_foreign` FOREIGN KEY (`task_note_id`) REFERENCES `task_notes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mention_users_ticket_id_foreign` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mention_users_user_chat_id_foreign` FOREIGN KEY (`user_chat_id`) REFERENCES `users_chat` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mention_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `message_settings`
--
ALTER TABLE `message_settings`
  ADD CONSTRAINT `message_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `module_settings`
--
ALTER TABLE `module_settings`
  ADD CONSTRAINT `module_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `notices`
--
ALTER TABLE `notices`
  ADD CONSTRAINT `notices_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `notices_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `notices_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `teams` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `notices_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `notice_board_users`
--
ALTER TABLE `notice_board_users`
  ADD CONSTRAINT `notice_board_users_notice_id_foreign` FOREIGN KEY (`notice_id`) REFERENCES `notices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `notice_board_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `notice_files`
--
ALTER TABLE `notice_files`
  ADD CONSTRAINT `notice_files_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `notice_files_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `notice_files_notice_id_foreign` FOREIGN KEY (`notice_id`) REFERENCES `notices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `notice_views`
--
ALTER TABLE `notice_views`
  ADD CONSTRAINT `notice_views_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `notice_views_notice_id_foreign` FOREIGN KEY (`notice_id`) REFERENCES `notices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `notice_views_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `offer_letter_histories`
--
ALTER TABLE `offer_letter_histories`
  ADD CONSTRAINT `offer_letter_histories_recruit_job_offer_file_id_foreign` FOREIGN KEY (`recruit_job_offer_file_id`) REFERENCES `recruit_job_offer_files` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `offer_letter_histories_recruit_job_offer_letter_id_foreign` FOREIGN KEY (`recruit_job_offer_letter_id`) REFERENCES `recruit_job_offer_letter` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `offer_letter_histories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `offline_payment_methods`
--
ALTER TABLE `offline_payment_methods`
  ADD CONSTRAINT `offline_payment_methods_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `orders_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `orders_company_address_id_foreign` FOREIGN KEY (`company_address_id`) REFERENCES `company_addresses` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `orders_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `orders_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `orders_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `orders_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `order_carts`
--
ALTER TABLE `order_carts`
  ADD CONSTRAINT `order_carts_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `order_carts_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `order_carts_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `unit_types` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `order_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `unit_types` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `order_item_images`
--
ALTER TABLE `order_item_images`
  ADD CONSTRAINT `order_item_images_order_item_id_foreign` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `passport_details`
--
ALTER TABLE `passport_details`
  ADD CONSTRAINT `passport_details_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `passport_details_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `passport_details_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `passport_details_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_bank_account_id_foreign` FOREIGN KEY (`bank_account_id`) REFERENCES `bank_accounts` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_credit_notes_id_foreign` FOREIGN KEY (`credit_notes_id`) REFERENCES `credit_notes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_default_currency_id_foreign` FOREIGN KEY (`default_currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_offline_method_id_foreign` FOREIGN KEY (`offline_method_id`) REFERENCES `offline_payment_methods` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `payment_gateway_credentials`
--
ALTER TABLE `payment_gateway_credentials`
  ADD CONSTRAINT `payment_gateway_credentials_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `payroll_settings`
--
ALTER TABLE `payroll_settings`
  ADD CONSTRAINT `payroll_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payroll_settings_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `permissions`
--
ALTER TABLE `permissions`
  ADD CONSTRAINT `permissions_module_id_foreign` FOREIGN KEY (`module_id`) REFERENCES `modules` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `permission_role`
--
ALTER TABLE `permission_role`
  ADD CONSTRAINT `permission_role_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `permission_role_permission_type_id_foreign` FOREIGN KEY (`permission_type_id`) REFERENCES `permission_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `permission_role_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pinned`
--
ALTER TABLE `pinned`
  ADD CONSTRAINT `pinned_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `pinned_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pinned_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pinned_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pinned_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pipeline_stages`
--
ALTER TABLE `pipeline_stages`
  ADD CONSTRAINT `pipeline_stages_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pipeline_stages_lead_pipeline_id_foreign` FOREIGN KEY (`lead_pipeline_id`) REFERENCES `lead_pipelines` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `product_category` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `products_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `products_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `products_sub_category_id_foreign` FOREIGN KEY (`sub_category_id`) REFERENCES `product_sub_category` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `products_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `unit_types` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `product_category`
--
ALTER TABLE `product_category`
  ADD CONSTRAINT `product_category_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `product_files`
--
ALTER TABLE `product_files`
  ADD CONSTRAINT `product_files_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `product_files_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `product_files_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `product_files_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `product_sub_category`
--
ALTER TABLE `product_sub_category`
  ADD CONSTRAINT `product_sub_category_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `product_category` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `product_sub_category_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `projects`
--
ALTER TABLE `projects`
  ADD CONSTRAINT `projects_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `projects_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `project_category` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `projects_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `projects_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `projects_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `projects_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `projects_project_admin_foreign` FOREIGN KEY (`project_admin`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `projects_team_id_foreign` FOREIGN KEY (`team_id`) REFERENCES `teams` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `project_activity`
--
ALTER TABLE `project_activity`
  ADD CONSTRAINT `project_activity_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_category`
--
ALTER TABLE `project_category`
  ADD CONSTRAINT `project_category_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_category_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_category_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `project_departments`
--
ALTER TABLE `project_departments`
  ADD CONSTRAINT `project_departments_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_departments_team_id_foreign` FOREIGN KEY (`team_id`) REFERENCES `teams` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_files`
--
ALTER TABLE `project_files`
  ADD CONSTRAINT `project_files_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_files_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_files_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_files_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_files_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_labels`
--
ALTER TABLE `project_labels`
  ADD CONSTRAINT `project_labels_label_id_foreign` FOREIGN KEY (`label_id`) REFERENCES `project_label_list` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_tags_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_label_list`
--
ALTER TABLE `project_label_list`
  ADD CONSTRAINT `project_label_list_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_label_list_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_members`
--
ALTER TABLE `project_members`
  ADD CONSTRAINT `project_members_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_members_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_members_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_members_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_milestones`
--
ALTER TABLE `project_milestones`
  ADD CONSTRAINT `project_milestones_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_milestones_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_milestones_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_milestones_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_milestones_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_notes`
--
ALTER TABLE `project_notes`
  ADD CONSTRAINT `project_notes_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_notes_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_notes_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_notes_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_ratings`
--
ALTER TABLE `project_ratings`
  ADD CONSTRAINT `project_ratings_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_ratings_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_ratings_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_ratings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_settings`
--
ALTER TABLE `project_settings`
  ADD CONSTRAINT `project_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_status_settings`
--
ALTER TABLE `project_status_settings`
  ADD CONSTRAINT `project_status_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_sub_categories`
--
ALTER TABLE `project_sub_categories`
  ADD CONSTRAINT `project_sub_categories_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `project_category` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_templates`
--
ALTER TABLE `project_templates`
  ADD CONSTRAINT `project_templates_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `project_category` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_templates_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_templates_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_templates_sub_category_id_foreign` FOREIGN KEY (`sub_category_id`) REFERENCES `project_sub_categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `project_template_members`
--
ALTER TABLE `project_template_members`
  ADD CONSTRAINT `project_template_members_project_template_id_foreign` FOREIGN KEY (`project_template_id`) REFERENCES `project_templates` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_template_members_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_template_milestone`
--
ALTER TABLE `project_template_milestone`
  ADD CONSTRAINT `project_template_milestone_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_template_milestone_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_template_milestone_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_template_milestone_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_template_milestone_project_template_id_foreign` FOREIGN KEY (`project_template_id`) REFERENCES `project_templates` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_template_sub_tasks`
--
ALTER TABLE `project_template_sub_tasks`
  ADD CONSTRAINT `project_template_sub_tasks_project_template_task_id_foreign` FOREIGN KEY (`project_template_task_id`) REFERENCES `project_template_tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_template_tasks`
--
ALTER TABLE `project_template_tasks`
  ADD CONSTRAINT `project_template_tasks_milestone_id_foreign` FOREIGN KEY (`milestone_id`) REFERENCES `project_template_milestone` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_template_tasks_project_template_id_foreign` FOREIGN KEY (`project_template_id`) REFERENCES `project_templates` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_template_tasks_project_template_task_category_id_foreign` FOREIGN KEY (`project_template_task_category_id`) REFERENCES `task_category` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `project_template_task_users`
--
ALTER TABLE `project_template_task_users`
  ADD CONSTRAINT `project_template_task_users_project_template_task_id_foreign` FOREIGN KEY (`project_template_task_id`) REFERENCES `project_template_tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_template_task_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_time_logs`
--
ALTER TABLE `project_time_logs`
  ADD CONSTRAINT `project_time_logs_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_time_logs_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_time_logs_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_time_logs_edited_by_user_foreign` FOREIGN KEY (`edited_by_user`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_time_logs_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_time_logs_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_time_logs_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_time_logs_rejected_by_foreign` FOREIGN KEY (`rejected_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_time_logs_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_time_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_time_logs_weekly_timesheet_id_foreign` FOREIGN KEY (`weekly_timesheet_id`) REFERENCES `weekly_timesheets` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `project_time_log_breaks`
--
ALTER TABLE `project_time_log_breaks`
  ADD CONSTRAINT `project_time_log_breaks_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_time_log_breaks_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_time_log_breaks_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `project_time_log_breaks_project_time_log_id_foreign` FOREIGN KEY (`project_time_log_id`) REFERENCES `project_time_logs` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_user_notes`
--
ALTER TABLE `project_user_notes`
  ADD CONSTRAINT `project_user_notes_project_note_id_foreign` FOREIGN KEY (`project_note_id`) REFERENCES `project_notes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_user_notes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `promotions`
--
ALTER TABLE `promotions`
  ADD CONSTRAINT `promotions_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `promotions_current_department_id_foreign` FOREIGN KEY (`current_department_id`) REFERENCES `teams` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `promotions_current_designation_id_foreign` FOREIGN KEY (`current_designation_id`) REFERENCES `designations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `promotions_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `promotions_previous_department_id_foreign` FOREIGN KEY (`previous_department_id`) REFERENCES `teams` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `promotions_previous_designation_id_foreign` FOREIGN KEY (`previous_designation_id`) REFERENCES `designations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `proposals`
--
ALTER TABLE `proposals`
  ADD CONSTRAINT `proposals_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `proposals_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `proposals_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `proposals_deal_id_foreign` FOREIGN KEY (`deal_id`) REFERENCES `deals` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `proposals_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `proposal_items`
--
ALTER TABLE `proposal_items`
  ADD CONSTRAINT `proposal_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `proposal_items_proposal_id_foreign` FOREIGN KEY (`proposal_id`) REFERENCES `proposals` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `proposal_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `unit_types` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `proposal_item_images`
--
ALTER TABLE `proposal_item_images`
  ADD CONSTRAINT `proposal_item_images_proposal_item_id_foreign` FOREIGN KEY (`proposal_item_id`) REFERENCES `proposal_items` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `proposal_signs`
--
ALTER TABLE `proposal_signs`
  ADD CONSTRAINT `proposal_signs_proposal_id_foreign` FOREIGN KEY (`proposal_id`) REFERENCES `proposals` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `proposal_templates`
--
ALTER TABLE `proposal_templates`
  ADD CONSTRAINT `proposal_templates_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `proposal_templates_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `proposal_templates_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `proposal_templates_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `proposal_template_items`
--
ALTER TABLE `proposal_template_items`
  ADD CONSTRAINT `proposal_template_items_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `proposal_template_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `proposal_template_items_proposal_template_id_foreign` FOREIGN KEY (`proposal_template_id`) REFERENCES `proposal_templates` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `proposal_template_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `unit_types` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `proposal_template_item_images`
--
ALTER TABLE `proposal_template_item_images`
  ADD CONSTRAINT `proposal_template_item_images_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `proposal_template_item_images_proposal_template_item_id_foreign` FOREIGN KEY (`proposal_template_item_id`) REFERENCES `proposal_template_items` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_bills`
--
ALTER TABLE `purchase_bills`
  ADD CONSTRAINT `purchase_bills_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_bills_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_bills_purchase_order_id_foreign` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_bills_purchase_vendor_id_foreign` FOREIGN KEY (`purchase_vendor_id`) REFERENCES `purchase_vendors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_bill_histories`
--
ALTER TABLE `purchase_bill_histories`
  ADD CONSTRAINT `purchase_bill_histories_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_bill_histories_purchase_bill_id_foreign` FOREIGN KEY (`purchase_bill_id`) REFERENCES `purchase_bills` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_bill_histories_purchase_order_id_foreign` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_bill_histories_purchase_vendor_id_foreign` FOREIGN KEY (`purchase_vendor_id`) REFERENCES `purchase_vendors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_bill_histories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_inventory_adjustment`
--
ALTER TABLE `purchase_inventory_adjustment`
  ADD CONSTRAINT `purchase_inventory_adjustment_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_inventory_adjustment_reason_id_foreign` FOREIGN KEY (`reason_id`) REFERENCES `purchase_stock_adjustment_reasons` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_inventory_files`
--
ALTER TABLE `purchase_inventory_files`
  ADD CONSTRAINT `purchase_inventory_files_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_inventory_files_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_inventory_files_inventory_id_foreign` FOREIGN KEY (`inventory_id`) REFERENCES `purchase_inventory_adjustment` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_inventory_files_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `purchase_inventory_histories`
--
ALTER TABLE `purchase_inventory_histories`
  ADD CONSTRAINT `purchase_inventory_histories_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_inventory_histories_inventory_id_foreign` FOREIGN KEY (`inventory_id`) REFERENCES `purchase_inventory_adjustment` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_inventory_histories_purchase_inventory_files_id_foreign` FOREIGN KEY (`purchase_inventory_files_id`) REFERENCES `purchase_inventory_files` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_inventory_histories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_items`
--
ALTER TABLE `purchase_items`
  ADD CONSTRAINT `purchase_items_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_items_purchase_order_id_foreign` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `unit_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_item_images`
--
ALTER TABLE `purchase_item_images`
  ADD CONSTRAINT `purchase_item_images_purchase_item_id_foreign` FOREIGN KEY (`purchase_item_id`) REFERENCES `purchase_items` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_item_taxes`
--
ALTER TABLE `purchase_item_taxes`
  ADD CONSTRAINT `purchase_item_taxes_purchase_item_id_foreign` FOREIGN KEY (`purchase_item_id`) REFERENCES `purchase_items` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_item_taxes_purchase_order_id_foreign` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_item_taxes_tax_id_foreign` FOREIGN KEY (`tax_id`) REFERENCES `taxes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_notification_settings`
--
ALTER TABLE `purchase_notification_settings`
  ADD CONSTRAINT `purchase_notification_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD CONSTRAINT `purchase_orders_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_orders_address_id_foreign` FOREIGN KEY (`address_id`) REFERENCES `company_addresses` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_orders_bank_account_id_foreign` FOREIGN KEY (`bank_account_id`) REFERENCES `bank_accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_orders_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_orders_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_orders_default_currency_id_foreign` FOREIGN KEY (`default_currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_orders_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_orders_vendor_id_foreign` FOREIGN KEY (`vendor_id`) REFERENCES `purchase_vendors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_order_files`
--
ALTER TABLE `purchase_order_files`
  ADD CONSTRAINT `purchase_order_files_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_order_files_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_order_files_purchase_order_id_foreign` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_order_histories`
--
ALTER TABLE `purchase_order_histories`
  ADD CONSTRAINT `purchase_order_histories_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_order_histories_purchase_order_id_foreign` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_order_histories_purchase_vendor_id_foreign` FOREIGN KEY (`purchase_vendor_id`) REFERENCES `purchase_vendors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_order_histories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_order_settings`
--
ALTER TABLE `purchase_order_settings`
  ADD CONSTRAINT `purchase_order_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_payment_bills`
--
ALTER TABLE `purchase_payment_bills`
  ADD CONSTRAINT `purchase_payment_bills_purchase_bill_id_foreign` FOREIGN KEY (`purchase_bill_id`) REFERENCES `purchase_bills` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_payment_bills_purchase_vendor_credits_id_foreign` FOREIGN KEY (`purchase_vendor_credits_id`) REFERENCES `purchase_vendor_credits` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_payment_bills_purchase_vendor_id_foreign` FOREIGN KEY (`purchase_vendor_id`) REFERENCES `purchase_vendors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_payment_bills_purchase_vendor_payment_id_foreign` FOREIGN KEY (`purchase_vendor_payment_id`) REFERENCES `purchase_vendor_payments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_payment_histories`
--
ALTER TABLE `purchase_payment_histories`
  ADD CONSTRAINT `purchase_payment_histories_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_payment_histories_purchase_bill_id_foreign` FOREIGN KEY (`purchase_bill_id`) REFERENCES `purchase_bills` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_payment_histories_purchase_order_id_foreign` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_payment_histories_purchase_payment_id_foreign` FOREIGN KEY (`purchase_payment_id`) REFERENCES `purchase_vendor_payments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_payment_histories_purchase_vendor_id_foreign` FOREIGN KEY (`purchase_vendor_id`) REFERENCES `purchase_vendors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_payment_histories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_product_histories`
--
ALTER TABLE `purchase_product_histories`
  ADD CONSTRAINT `purchase_product_histories_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_product_histories_purchase_product_id_foreign` FOREIGN KEY (`purchase_product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_product_histories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_stock_adjustments`
--
ALTER TABLE `purchase_stock_adjustments`
  ADD CONSTRAINT `purchase_stock_adjustments_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_stock_adjustments_inventory_id_foreign` FOREIGN KEY (`inventory_id`) REFERENCES `purchase_inventory_adjustment` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_stock_adjustments_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_stock_adjustments_reason_id_foreign` FOREIGN KEY (`reason_id`) REFERENCES `purchase_stock_adjustment_reasons` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_stock_adjustment_reasons`
--
ALTER TABLE `purchase_stock_adjustment_reasons`
  ADD CONSTRAINT `purchase_stock_adjustment_reasons_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_vendors`
--
ALTER TABLE `purchase_vendors`
  ADD CONSTRAINT `purchase_vendors_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendors_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendors_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `purchase_vendor_contacts`
--
ALTER TABLE `purchase_vendor_contacts`
  ADD CONSTRAINT `purchase_vendor_contacts_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_contacts_purchase_vendor_id_foreign` FOREIGN KEY (`purchase_vendor_id`) REFERENCES `purchase_vendors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_vendor_credits`
--
ALTER TABLE `purchase_vendor_credits`
  ADD CONSTRAINT `purchase_vendor_credits_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_credits_bill_id_foreign` FOREIGN KEY (`bill_id`) REFERENCES `purchase_bills` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_credits_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_credits_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_credits_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_credits_payment_id_foreign` FOREIGN KEY (`payment_id`) REFERENCES `purchase_vendor_payments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_credits_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_credits_vendor_id_foreign` FOREIGN KEY (`vendor_id`) REFERENCES `purchase_vendors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_vendor_credit_histories`
--
ALTER TABLE `purchase_vendor_credit_histories`
  ADD CONSTRAINT `purchase_vendor_credit_histories_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_credit_histories_purchase_credit_id_foreign` FOREIGN KEY (`purchase_credit_id`) REFERENCES `purchase_vendor_credits` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_credit_histories_purchase_vendor_id_foreign` FOREIGN KEY (`purchase_vendor_id`) REFERENCES `purchase_vendors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_credit_histories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_vendor_credit_item_images`
--
ALTER TABLE `purchase_vendor_credit_item_images`
  ADD CONSTRAINT `purchase_vendor_credit_item_images_vendor_item_id_foreign` FOREIGN KEY (`vendor_item_id`) REFERENCES `purchase_vendor_items` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_vendor_histories`
--
ALTER TABLE `purchase_vendor_histories`
  ADD CONSTRAINT `purchase_vendor_histories_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_histories_purchase_vendor_contact_id_foreign` FOREIGN KEY (`purchase_vendor_contact_id`) REFERENCES `purchase_vendor_contacts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_histories_purchase_vendor_id_foreign` FOREIGN KEY (`purchase_vendor_id`) REFERENCES `purchase_vendors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_histories_purchase_vendor_notes_id_foreign` FOREIGN KEY (`purchase_vendor_notes_id`) REFERENCES `purchase_vendor_notes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_histories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_vendor_items`
--
ALTER TABLE `purchase_vendor_items`
  ADD CONSTRAINT `purchase_vendor_items_credit_id_foreign` FOREIGN KEY (`credit_id`) REFERENCES `purchase_vendor_credits` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `unit_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_vendor_notes`
--
ALTER TABLE `purchase_vendor_notes`
  ADD CONSTRAINT `purchase_vendor_notes_member_id_foreign` FOREIGN KEY (`member_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_notes_purchase_vendor_id_foreign` FOREIGN KEY (`purchase_vendor_id`) REFERENCES `purchase_vendors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_vendor_payments`
--
ALTER TABLE `purchase_vendor_payments`
  ADD CONSTRAINT `purchase_vendor_payments_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_payments_bank_account_id_foreign` FOREIGN KEY (`bank_account_id`) REFERENCES `bank_accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_payments_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_payments_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_payments_purchase_vendor_id_foreign` FOREIGN KEY (`purchase_vendor_id`) REFERENCES `purchase_vendors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_vendor_user_notes`
--
ALTER TABLE `purchase_vendor_user_notes`
  ADD CONSTRAINT `purchase_vendor_user_notes_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_user_notes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_vendor_user_notes_vendor_note_id_foreign` FOREIGN KEY (`vendor_note_id`) REFERENCES `purchase_vendor_notes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purpose_consent_leads`
--
ALTER TABLE `purpose_consent_leads`
  ADD CONSTRAINT `purpose_consent_leads_deal_id_foreign` FOREIGN KEY (`deal_id`) REFERENCES `deals` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purpose_consent_leads_purpose_consent_id_foreign` FOREIGN KEY (`purpose_consent_id`) REFERENCES `purpose_consent` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purpose_consent_leads_updated_by_id_foreign` FOREIGN KEY (`updated_by_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purpose_consent_users`
--
ALTER TABLE `purpose_consent_users`
  ADD CONSTRAINT `purpose_consent_users_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purpose_consent_users_purpose_consent_id_foreign` FOREIGN KEY (`purpose_consent_id`) REFERENCES `purpose_consent` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purpose_consent_users_updated_by_id_foreign` FOREIGN KEY (`updated_by_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `push_subscriptions`
--
ALTER TABLE `push_subscriptions`
  ADD CONSTRAINT `push_subscriptions_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `push_subscriptions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `qr_code_data`
--
ALTER TABLE `qr_code_data`
  ADD CONSTRAINT `qr_code_data_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `quick_books_settings`
--
ALTER TABLE `quick_books_settings`
  ADD CONSTRAINT `quick_books_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `quotations`
--
ALTER TABLE `quotations`
  ADD CONSTRAINT `quotations_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `quotation_items`
--
ALTER TABLE `quotation_items`
  ADD CONSTRAINT `quotation_items_quotation_id_foreign` FOREIGN KEY (`quotation_id`) REFERENCES `quotations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruiters`
--
ALTER TABLE `recruiters`
  ADD CONSTRAINT `recruiters_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruiters_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruiters_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruiters_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_applicant_notes`
--
ALTER TABLE `recruit_applicant_notes`
  ADD CONSTRAINT `recruit_applicant_notes_recruit_job_application_id_foreign` FOREIGN KEY (`recruit_job_application_id`) REFERENCES `recruit_job_applications` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_applicant_notes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_application_files`
--
ALTER TABLE `recruit_application_files`
  ADD CONSTRAINT `recruit_application_files_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_application_files_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_application_files_recruit_job_application_id_foreign` FOREIGN KEY (`recruit_job_application_id`) REFERENCES `recruit_job_applications` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_application_skills`
--
ALTER TABLE `recruit_application_skills`
  ADD CONSTRAINT `recruit_application_skills_recruit_job_application_id_foreign` FOREIGN KEY (`recruit_job_application_id`) REFERENCES `recruit_job_applications` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_application_skills_recruit_skill_id_foreign` FOREIGN KEY (`recruit_skill_id`) REFERENCES `recruit_skills` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_application_status`
--
ALTER TABLE `recruit_application_status`
  ADD CONSTRAINT `ras_recruit_application_status_category_id_foreign` FOREIGN KEY (`recruit_application_status_category_id`) REFERENCES `recruit_application_status_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_application_status_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_application_status_categories`
--
ALTER TABLE `recruit_application_status_categories`
  ADD CONSTRAINT `recruit_application_status_categories_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_candidate_database`
--
ALTER TABLE `recruit_candidate_database`
  ADD CONSTRAINT `recruit_candidate_database_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_candidate_follow_ups`
--
ALTER TABLE `recruit_candidate_follow_ups`
  ADD CONSTRAINT `recruit_candidate_follow_ups_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_candidate_follow_ups_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_candidate_follow_ups_recruit_job_application_id_foreign` FOREIGN KEY (`recruit_job_application_id`) REFERENCES `recruit_job_applications` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_custom_questions`
--
ALTER TABLE `recruit_custom_questions`
  ADD CONSTRAINT `recruit_custom_questions_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_email_notification_settings`
--
ALTER TABLE `recruit_email_notification_settings`
  ADD CONSTRAINT `recruit_email_notification_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_footer_links`
--
ALTER TABLE `recruit_footer_links`
  ADD CONSTRAINT `recruit_footer_links_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_interview_comments`
--
ALTER TABLE `recruit_interview_comments`
  ADD CONSTRAINT `recruit_interview_comments_recruit_interview_schedule_id_foreign` FOREIGN KEY (`recruit_interview_schedule_id`) REFERENCES `recruit_interview_schedules` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_interview_comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_interview_employees`
--
ALTER TABLE `recruit_interview_employees`
  ADD CONSTRAINT `recruit_interview_employees_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `rie_recruit_interview_schedule_id_foreign` FOREIGN KEY (`recruit_interview_schedule_id`) REFERENCES `recruit_interview_schedules` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_interview_evaluations`
--
ALTER TABLE `recruit_interview_evaluations`
  ADD CONSTRAINT `recruit_interview_evaluations_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_interview_evaluations_submitted_by_foreign` FOREIGN KEY (`submitted_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `rie_recruit_interview_stage_id_foreign` FOREIGN KEY (`recruit_interview_stage_id`) REFERENCES `recruit_interview_stages` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `rie_recruit_job_application_id_foreign` FOREIGN KEY (`recruit_job_application_id`) REFERENCES `recruit_job_applications` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `rie_recruit_recommendation_status_id_foreign` FOREIGN KEY (`recruit_recommendation_status_id`) REFERENCES `recruit_recommendation_statuses` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `riev_recruit_interview_schedule_id_foreign` FOREIGN KEY (`recruit_interview_schedule_id`) REFERENCES `recruit_interview_schedules` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_interview_files`
--
ALTER TABLE `recruit_interview_files`
  ADD CONSTRAINT `recruit_interview_files_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_interview_files_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_interview_files_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `rif_recruit_interview_schedule_id_foreign` FOREIGN KEY (`recruit_interview_schedule_id`) REFERENCES `recruit_interview_schedules` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_interview_histories`
--
ALTER TABLE `recruit_interview_histories`
  ADD CONSTRAINT `recruit_interview_histories_recruit_interview_file_id_foreign` FOREIGN KEY (`recruit_interview_file_id`) REFERENCES `recruit_interview_files` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_interview_histories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `rih_recruit_interview_schedule_id_foreign` FOREIGN KEY (`recruit_interview_schedule_id`) REFERENCES `recruit_interview_schedules` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_interview_schedules`
--
ALTER TABLE `recruit_interview_schedules`
  ADD CONSTRAINT `recruit_interview_schedules_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_interview_schedules_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_interview_schedules_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_interview_schedules_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `recruit_interview_schedules` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_interview_schedules_recruit_interview_stage_id_foreign` FOREIGN KEY (`recruit_interview_stage_id`) REFERENCES `recruit_interview_stages` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_interview_schedules_recruit_job_application_id_foreign` FOREIGN KEY (`recruit_job_application_id`) REFERENCES `recruit_job_applications` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_interview_stages`
--
ALTER TABLE `recruit_interview_stages`
  ADD CONSTRAINT `recruit_interview_stages_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_jobboard_settings`
--
ALTER TABLE `recruit_jobboard_settings`
  ADD CONSTRAINT `recruit_jobboard_settings_recruit_application_status_id_foreign` FOREIGN KEY (`recruit_application_status_id`) REFERENCES `recruit_application_status` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_jobboard_settings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_jobs`
--
ALTER TABLE `recruit_jobs`
  ADD CONSTRAINT `recruit_jobs_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_jobs_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_jobs_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_jobs_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `teams` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_jobs_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_jobs_recruit_job_category_id_foreign` FOREIGN KEY (`recruit_job_category_id`) REFERENCES `recruit_job_categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_jobs_recruit_job_sub_category_id_foreign` FOREIGN KEY (`recruit_job_sub_category_id`) REFERENCES `recruit_job_sub_categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_jobs_recruit_job_type_id_foreign` FOREIGN KEY (`recruit_job_type_id`) REFERENCES `recruit_job_types` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_jobs_recruit_work_experience_id_foreign` FOREIGN KEY (`recruit_work_experience_id`) REFERENCES `recruit_work_experiences` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `recruit_job_addresses`
--
ALTER TABLE `recruit_job_addresses`
  ADD CONSTRAINT `recruit_job_addresses_company_address_id_foreign` FOREIGN KEY (`company_address_id`) REFERENCES `company_addresses` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_addresses_recruit_job_id_foreign` FOREIGN KEY (`recruit_job_id`) REFERENCES `recruit_jobs` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_job_alerts`
--
ALTER TABLE `recruit_job_alerts`
  ADD CONSTRAINT `recruit_job_alerts_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_alerts_location_id_foreign` FOREIGN KEY (`location_id`) REFERENCES `company_addresses` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_alerts_recruit_job_category_id_foreign` FOREIGN KEY (`recruit_job_category_id`) REFERENCES `recruit_job_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_alerts_recruit_job_type_id_foreign` FOREIGN KEY (`recruit_job_type_id`) REFERENCES `recruit_job_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_alerts_recruit_work_experience_id_foreign` FOREIGN KEY (`recruit_work_experience_id`) REFERENCES `recruit_work_experiences` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_job_applications`
--
ALTER TABLE `recruit_job_applications`
  ADD CONSTRAINT `recruit_job_applications_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_applications_application_source_id_foreign` FOREIGN KEY (`application_source_id`) REFERENCES `application_sources` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_applications_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_applications_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_applications_location_id_foreign` FOREIGN KEY (`location_id`) REFERENCES `company_addresses` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_applications_recruit_application_status_id_foreign` FOREIGN KEY (`recruit_application_status_id`) REFERENCES `recruit_application_status` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_applications_recruit_job_file_id_foreign` FOREIGN KEY (`recruit_job_file_id`) REFERENCES `recruit_job_files` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_applications_recruit_job_id_foreign` FOREIGN KEY (`recruit_job_id`) REFERENCES `recruit_jobs` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_job_categories`
--
ALTER TABLE `recruit_job_categories`
  ADD CONSTRAINT `recruit_job_categories_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_job_custom_answers`
--
ALTER TABLE `recruit_job_custom_answers`
  ADD CONSTRAINT `recruit_job_custom_answers_recruit_job_application_id_foreign` FOREIGN KEY (`recruit_job_application_id`) REFERENCES `recruit_job_applications` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_custom_answers_recruit_job_id_foreign` FOREIGN KEY (`recruit_job_id`) REFERENCES `recruit_jobs` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_custom_answers_recruit_job_offer_letter_id_foreign` FOREIGN KEY (`recruit_job_offer_letter_id`) REFERENCES `recruit_job_offer_letter` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_custom_answers_recruit_job_question_id_foreign` FOREIGN KEY (`recruit_job_question_id`) REFERENCES `recruit_custom_questions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_job_files`
--
ALTER TABLE `recruit_job_files`
  ADD CONSTRAINT `recruit_job_files_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_files_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_files_recruit_job_id_foreign` FOREIGN KEY (`recruit_job_id`) REFERENCES `recruit_jobs` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_files_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_job_histories`
--
ALTER TABLE `recruit_job_histories`
  ADD CONSTRAINT `recruit_job_histories_recruit_interview_schedule_id_foreign` FOREIGN KEY (`recruit_interview_schedule_id`) REFERENCES `recruit_interview_schedules` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_histories_recruit_job_application_id_foreign` FOREIGN KEY (`recruit_job_application_id`) REFERENCES `recruit_job_applications` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_histories_recruit_job_id_foreign` FOREIGN KEY (`recruit_job_id`) REFERENCES `recruit_jobs` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_histories_recruit_job_offer_letter_id_foreign` FOREIGN KEY (`recruit_job_offer_letter_id`) REFERENCES `recruit_job_offer_letter` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_histories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_job_offer_files`
--
ALTER TABLE `recruit_job_offer_files`
  ADD CONSTRAINT `recruit_job_offer_files_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_offer_files_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_offer_files_recruit_job_offer_letter_id_foreign` FOREIGN KEY (`recruit_job_offer_letter_id`) REFERENCES `recruit_job_offer_letter` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_job_offer_letter`
--
ALTER TABLE `recruit_job_offer_letter`
  ADD CONSTRAINT `recruit_job_offer_letter_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_offer_letter_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_offer_letter_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_offer_letter_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_offer_letter_recruit_job_application_id_foreign` FOREIGN KEY (`recruit_job_application_id`) REFERENCES `recruit_job_applications` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_offer_letter_recruit_job_id_foreign` FOREIGN KEY (`recruit_job_id`) REFERENCES `recruit_jobs` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_job_offer_questions`
--
ALTER TABLE `recruit_job_offer_questions`
  ADD CONSTRAINT `recruit_job_offer_questions_recruit_custom_question_id_foreign` FOREIGN KEY (`recruit_custom_question_id`) REFERENCES `recruit_custom_questions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_offer_questions_recruit_job_offer_letter_id_foreign` FOREIGN KEY (`recruit_job_offer_letter_id`) REFERENCES `recruit_job_offer_letter` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_job_questions`
--
ALTER TABLE `recruit_job_questions`
  ADD CONSTRAINT `recruit_job_questions_recruit_custom_question_id_foreign` FOREIGN KEY (`recruit_custom_question_id`) REFERENCES `recruit_custom_questions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_questions_recruit_job_id_foreign` FOREIGN KEY (`recruit_job_id`) REFERENCES `recruit_jobs` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_job_skills`
--
ALTER TABLE `recruit_job_skills`
  ADD CONSTRAINT `recruit_job_skills_recruit_job_id_foreign` FOREIGN KEY (`recruit_job_id`) REFERENCES `recruit_jobs` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_skills_recruit_skill_id_foreign` FOREIGN KEY (`recruit_skill_id`) REFERENCES `recruit_skills` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_job_sub_categories`
--
ALTER TABLE `recruit_job_sub_categories`
  ADD CONSTRAINT `recruit_job_sub_categories_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_job_sub_categories_recruit_job_category_id_foreign` FOREIGN KEY (`recruit_job_category_id`) REFERENCES `recruit_job_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_job_types`
--
ALTER TABLE `recruit_job_types`
  ADD CONSTRAINT `recruit_job_types_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_recommendation_statuses`
--
ALTER TABLE `recruit_recommendation_statuses`
  ADD CONSTRAINT `recruit_recommendation_statuses_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_recommendation_statuses_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_recommendation_statuses_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `recruit_salary_structures`
--
ALTER TABLE `recruit_salary_structures`
  ADD CONSTRAINT `recruit_salary_structures_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_salary_structures_recruit_job_application_id_foreign` FOREIGN KEY (`recruit_job_application_id`) REFERENCES `recruit_job_applications` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_salary_structures_recruit_job_offer_letter_id_foreign` FOREIGN KEY (`recruit_job_offer_letter_id`) REFERENCES `recruit_job_offer_letter` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_selected_salary_components`
--
ALTER TABLE `recruit_selected_salary_components`
  ADD CONSTRAINT `recruit_selected_salary_components_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `recruit_selected_salary_components_rss_id_foreign` FOREIGN KEY (`rss_id`) REFERENCES `recruit_salary_structures` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_skills`
--
ALTER TABLE `recruit_skills`
  ADD CONSTRAINT `recruit_skills_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruit_work_experiences`
--
ALTER TABLE `recruit_work_experiences`
  ADD CONSTRAINT `recruit_work_experiences_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `removal_requests`
--
ALTER TABLE `removal_requests`
  ADD CONSTRAINT `removal_requests_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `removal_requests_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `removal_requests_lead`
--
ALTER TABLE `removal_requests_lead`
  ADD CONSTRAINT `removal_requests_lead_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `removal_requests_lead_lead_id_foreign` FOREIGN KEY (`lead_id`) REFERENCES `leads` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `rest_api_application_settings`
--
ALTER TABLE `rest_api_application_settings`
  ADD CONSTRAINT `rest_api_application_settings_authorized_employee_id_foreign` FOREIGN KEY (`authorized_employee_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `rest_api_settings`
--
ALTER TABLE `rest_api_settings`
  ADD CONSTRAINT `rest_api_settings_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `rest_api_settings_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `roles`
--
ALTER TABLE `roles`
  ADD CONSTRAINT `roles_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `role_user`
--
ALTER TABLE `role_user`
  ADD CONSTRAINT `role_user_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `role_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `rotation_automate_log`
--
ALTER TABLE `rotation_automate_log`
  ADD CONSTRAINT `rotation_automate_log_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `rotation_automate_log_employee_shift_id_foreign` FOREIGN KEY (`employee_shift_id`) REFERENCES `employee_shifts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `rotation_automate_log_employee_shift_rotation_id_foreign` FOREIGN KEY (`employee_shift_rotation_id`) REFERENCES `employee_shift_rotations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `rotation_automate_log_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `salary_components`
--
ALTER TABLE `salary_components`
  ADD CONSTRAINT `salary_components_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `salary_groups`
--
ALTER TABLE `salary_groups`
  ADD CONSTRAINT `salary_groups_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `salary_group_components`
--
ALTER TABLE `salary_group_components`
  ADD CONSTRAINT `salary_group_components_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `salary_group_components_salary_component_id_foreign` FOREIGN KEY (`salary_component_id`) REFERENCES `salary_components` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `salary_group_components_salary_group_id_foreign` FOREIGN KEY (`salary_group_id`) REFERENCES `salary_groups` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `salary_payment_methods`
--
ALTER TABLE `salary_payment_methods`
  ADD CONSTRAINT `salary_payment_methods_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `salary_slips`
--
ALTER TABLE `salary_slips`
  ADD CONSTRAINT `salary_slips_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `salary_slips_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `salary_slips_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `salary_slips_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `salary_slips_payroll_cycle_id_foreign` FOREIGN KEY (`payroll_cycle_id`) REFERENCES `payroll_cycles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `salary_slips_salary_group_id_foreign` FOREIGN KEY (`salary_group_id`) REFERENCES `salary_groups` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `salary_slips_salary_payment_method_id_foreign` FOREIGN KEY (`salary_payment_method_id`) REFERENCES `salary_payment_methods` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `salary_slips_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `salary_tds`
--
ALTER TABLE `salary_tds`
  ADD CONSTRAINT `salary_tds_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `service_bookings`
--
ALTER TABLE `service_bookings`
  ADD CONSTRAINT `service_bookings_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `service_bookings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `service_payments`
--
ALTER TABLE `service_payments`
  ADD CONSTRAINT `service_payments_booking_id_foreign` FOREIGN KEY (`booking_id`) REFERENCES `service_bookings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `service_payments_verified_by_foreign` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `shift_rotation_sequences`
--
ALTER TABLE `shift_rotation_sequences`
  ADD CONSTRAINT `shift_rotation_sequences_employee_shift_id_foreign` FOREIGN KEY (`employee_shift_id`) REFERENCES `employee_shifts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shift_rotation_sequences_employee_shift_rotation_id_foreign` FOREIGN KEY (`employee_shift_rotation_id`) REFERENCES `employee_shift_rotations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `skills`
--
ALTER TABLE `skills`
  ADD CONSTRAINT `skills_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `slack_settings`
--
ALTER TABLE `slack_settings`
  ADD CONSTRAINT `slack_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `sms_notification_settings`
--
ALTER TABLE `sms_notification_settings`
  ADD CONSTRAINT `sms_notification_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `sms_settings`
--
ALTER TABLE `sms_settings`
  ADD CONSTRAINT `sms_settings_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `sms_settings_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `sticky_notes`
--
ALTER TABLE `sticky_notes`
  ADD CONSTRAINT `sticky_notes_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `sticky_notes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD CONSTRAINT `subscriptions_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `subscriptions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `sub_tasks`
--
ALTER TABLE `sub_tasks`
  ADD CONSTRAINT `sub_tasks_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `sub_tasks_assigned_to_foreign` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `sub_tasks_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `sub_tasks_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `sub_task_files`
--
ALTER TABLE `sub_task_files`
  ADD CONSTRAINT `sub_task_files_sub_task_id_foreign` FOREIGN KEY (`sub_task_id`) REFERENCES `sub_tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `sub_task_files_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `taskboard_columns`
--
ALTER TABLE `taskboard_columns`
  ADD CONSTRAINT `taskboard_columns_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tasks`
--
ALTER TABLE `tasks`
  ADD CONSTRAINT `tasks_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `tasks_board_column_id_foreign` FOREIGN KEY (`board_column_id`) REFERENCES `taskboard_columns` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `tasks_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tasks_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `tasks_dependent_task_id_foreign` FOREIGN KEY (`dependent_task_id`) REFERENCES `tasks` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `tasks_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `tasks_milestone_id_foreign` FOREIGN KEY (`milestone_id`) REFERENCES `project_milestones` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `tasks_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tasks_recurring_task_id_foreign` FOREIGN KEY (`recurring_task_id`) REFERENCES `tasks` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `tasks_task_category_id_foreign` FOREIGN KEY (`task_category_id`) REFERENCES `task_category` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `task_category`
--
ALTER TABLE `task_category`
  ADD CONSTRAINT `task_category_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `task_category_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `task_category_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `task_comments`
--
ALTER TABLE `task_comments`
  ADD CONSTRAINT `task_comments_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `task_comments_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `task_comments_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `task_comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task_comment_emoji`
--
ALTER TABLE `task_comment_emoji`
  ADD CONSTRAINT `task_comment_emoji_comment_id_foreign` FOREIGN KEY (`comment_id`) REFERENCES `task_comments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `task_comment_emoji_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task_files`
--
ALTER TABLE `task_files`
  ADD CONSTRAINT `task_files_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `task_files_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `task_files_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `task_files_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task_history`
--
ALTER TABLE `task_history`
  ADD CONSTRAINT `task_history_board_column_id_foreign` FOREIGN KEY (`board_column_id`) REFERENCES `taskboard_columns` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `task_history_sub_task_id_foreign` FOREIGN KEY (`sub_task_id`) REFERENCES `sub_tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `task_history_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `task_history_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task_labels`
--
ALTER TABLE `task_labels`
  ADD CONSTRAINT `task_labels_label_id_foreign` FOREIGN KEY (`label_id`) REFERENCES `task_label_list` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `task_tags_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task_label_list`
--
ALTER TABLE `task_label_list`
  ADD CONSTRAINT `task_label_list_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `task_label_list_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task_notes`
--
ALTER TABLE `task_notes`
  ADD CONSTRAINT `task_notes_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `task_notes_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `task_notes_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task_settings`
--
ALTER TABLE `task_settings`
  ADD CONSTRAINT `task_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task_users`
--
ALTER TABLE `task_users`
  ADD CONSTRAINT `task_users_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `task_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `taxes`
--
ALTER TABLE `taxes`
  ADD CONSTRAINT `taxes_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `teams`
--
ALTER TABLE `teams`
  ADD CONSTRAINT `teams_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `teams_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `teams_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `theme_settings`
--
ALTER TABLE `theme_settings`
  ADD CONSTRAINT `theme_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tickets`
--
ALTER TABLE `tickets`
  ADD CONSTRAINT `tickets_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `tickets_agent_id_foreign` FOREIGN KEY (`agent_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `tickets_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `ticket_channels` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `tickets_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tickets_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tickets_group_id_foreign` FOREIGN KEY (`group_id`) REFERENCES `ticket_groups` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tickets_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `tickets_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tickets_type_id_foreign` FOREIGN KEY (`type_id`) REFERENCES `ticket_types` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `tickets_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ticket_activities`
--
ALTER TABLE `ticket_activities`
  ADD CONSTRAINT `ticket_activities_assigned_to_foreign` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ticket_activities_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `ticket_channels` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ticket_activities_group_id_foreign` FOREIGN KEY (`group_id`) REFERENCES `ticket_groups` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ticket_activities_ticket_id_foreign` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ticket_activities_type_id_foreign` FOREIGN KEY (`type_id`) REFERENCES `ticket_types` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ticket_activities_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ticket_agent_groups`
--
ALTER TABLE `ticket_agent_groups`
  ADD CONSTRAINT `ticket_agent_groups_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `ticket_agent_groups_agent_id_foreign` FOREIGN KEY (`agent_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ticket_agent_groups_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ticket_agent_groups_group_id_foreign` FOREIGN KEY (`group_id`) REFERENCES `ticket_groups` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ticket_agent_groups_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `ticket_channels`
--
ALTER TABLE `ticket_channels`
  ADD CONSTRAINT `ticket_channels_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ticket_custom_forms`
--
ALTER TABLE `ticket_custom_forms`
  ADD CONSTRAINT `ticket_custom_forms_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ticket_custom_forms_custom_fields_id_foreign` FOREIGN KEY (`custom_fields_id`) REFERENCES `custom_fields` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ticket_email_settings`
--
ALTER TABLE `ticket_email_settings`
  ADD CONSTRAINT `ticket_email_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ticket_files`
--
ALTER TABLE `ticket_files`
  ADD CONSTRAINT `ticket_files_ticket_reply_id_foreign` FOREIGN KEY (`ticket_reply_id`) REFERENCES `ticket_replies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ticket_files_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ticket_groups`
--
ALTER TABLE `ticket_groups`
  ADD CONSTRAINT `ticket_groups_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ticket_replies`
--
ALTER TABLE `ticket_replies`
  ADD CONSTRAINT `ticket_replies_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `ticket_replies_ticket_id_foreign` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ticket_replies_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ticket_reply_templates`
--
ALTER TABLE `ticket_reply_templates`
  ADD CONSTRAINT `ticket_reply_templates_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ticket_reply_users`
--
ALTER TABLE `ticket_reply_users`
  ADD CONSTRAINT `ticket_reply_users_ticket_reply_id_foreign` FOREIGN KEY (`ticket_reply_id`) REFERENCES `ticket_replies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ticket_reply_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ticket_settings_for_agents`
--
ALTER TABLE `ticket_settings_for_agents`
  ADD CONSTRAINT `ticket_settings_for_agents_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ticket_settings_for_agents_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `ticket_settings_for_agents_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ticket_tags`
--
ALTER TABLE `ticket_tags`
  ADD CONSTRAINT `ticket_tags_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ticket_tags_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `ticket_tag_list` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ticket_tags_ticket_id_foreign` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ticket_tag_list`
--
ALTER TABLE `ticket_tag_list`
  ADD CONSTRAINT `ticket_tag_list_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ticket_types`
--
ALTER TABLE `ticket_types`
  ADD CONSTRAINT `ticket_types_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `unit_types`
--
ALTER TABLE `unit_types`
  ADD CONSTRAINT `unit_types_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `universal_search`
--
ALTER TABLE `universal_search`
  ADD CONSTRAINT `universal_search_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `users_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_is_client_contact_foreign` FOREIGN KEY (`is_client_contact`) REFERENCES `client_contacts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `users_chat`
--
ALTER TABLE `users_chat`
  ADD CONSTRAINT `users_chat_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `users_chat_from_foreign` FOREIGN KEY (`from`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `users_chat_to_foreign` FOREIGN KEY (`to`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `users_chat_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `users_chat_user_one_foreign` FOREIGN KEY (`user_one`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `users_chat_files`
--
ALTER TABLE `users_chat_files`
  ADD CONSTRAINT `users_chat_files_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `users_chat_files_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `users_chat_files_users_chat_id_foreign` FOREIGN KEY (`users_chat_id`) REFERENCES `users_chat` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_activities`
--
ALTER TABLE `user_activities`
  ADD CONSTRAINT `user_activities_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `user_activities_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_invitations`
--
ALTER TABLE `user_invitations`
  ADD CONSTRAINT `user_invitations_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `user_invitations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_leadboard_settings`
--
ALTER TABLE `user_leadboard_settings`
  ADD CONSTRAINT `user_leadboard_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `user_leadboard_settings_pipeline_stage_id_foreign` FOREIGN KEY (`pipeline_stage_id`) REFERENCES `pipeline_stages` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `user_leadboard_settings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_permissions`
--
ALTER TABLE `user_permissions`
  ADD CONSTRAINT `user_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `user_permissions_permission_type_id_foreign` FOREIGN KEY (`permission_type_id`) REFERENCES `permission_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `user_permissions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_taskboard_settings`
--
ALTER TABLE `user_taskboard_settings`
  ADD CONSTRAINT `user_taskboard_settings_board_column_id_foreign` FOREIGN KEY (`board_column_id`) REFERENCES `taskboard_columns` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `user_taskboard_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `user_taskboard_settings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_zoom_meeting`
--
ALTER TABLE `user_zoom_meeting`
  ADD CONSTRAINT `user_zoom_meeting_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `user_zoom_meeting_zoom_meeting_id_foreign` FOREIGN KEY (`zoom_meeting_id`) REFERENCES `zoom_meetings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `visa_details`
--
ALTER TABLE `visa_details`
  ADD CONSTRAINT `visa_details_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `visa_details_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `visa_details_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `visa_details_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `webhooks_logs`
--
ALTER TABLE `webhooks_logs`
  ADD CONSTRAINT `webhooks_logs_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `webhooks_logs_webhooks_setting_id_foreign` FOREIGN KEY (`webhooks_setting_id`) REFERENCES `webhooks_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `webhooks_requests`
--
ALTER TABLE `webhooks_requests`
  ADD CONSTRAINT `webhooks_requests_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `webhooks_requests_webhooks_setting_id_foreign` FOREIGN KEY (`webhooks_setting_id`) REFERENCES `webhooks_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `webhooks_settings`
--
ALTER TABLE `webhooks_settings`
  ADD CONSTRAINT `webhooks_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `weekly_timesheets`
--
ALTER TABLE `weekly_timesheets`
  ADD CONSTRAINT `weekly_timesheets_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `weekly_timesheets_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `weekly_timesheets_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `weekly_timesheet_entries`
--
ALTER TABLE `weekly_timesheet_entries`
  ADD CONSTRAINT `weekly_timesheet_entries_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `weekly_timesheet_entries_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `weekly_timesheet_entries_weekly_timesheet_id_foreign` FOREIGN KEY (`weekly_timesheet_id`) REFERENCES `weekly_timesheets` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `zoom_categories`
--
ALTER TABLE `zoom_categories`
  ADD CONSTRAINT `zoom_categories_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `zoom_meetings`
--
ALTER TABLE `zoom_meetings`
  ADD CONSTRAINT `zoom_meetings_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `zoom_meetings_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `zoom_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `zoom_meetings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `zoom_meetings_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `zoom_meetings_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `zoom_meetings_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `zoom_meetings_source_meeting_id_foreign` FOREIGN KEY (`source_meeting_id`) REFERENCES `zoom_meetings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `zoom_meeting_notes`
--
ALTER TABLE `zoom_meeting_notes`
  ADD CONSTRAINT `zoom_meeting_notes_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `zoom_meeting_notes_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `zoom_meeting_notes_last_updated_by_foreign` FOREIGN KEY (`last_updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `zoom_meeting_notes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `zoom_meeting_notes_zoom_meeting_id_foreign` FOREIGN KEY (`zoom_meeting_id`) REFERENCES `zoom_meetings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `zoom_notification_settings`
--
ALTER TABLE `zoom_notification_settings`
  ADD CONSTRAINT `zoom_notification_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `zoom_setting`
--
ALTER TABLE `zoom_setting`
  ADD CONSTRAINT `zoom_setting_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
