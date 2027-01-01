-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 01, 2027 at 07:24 PM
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
-- Database: `laralevtwo`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-0ade7c2cf97f75d009975f4d720d1fa6c19f4897', 'i:1;', 1798827451),
('laravel-cache-0ade7c2cf97f75d009975f4d720d1fa6c19f4897:timer', 'i:1798827451;', 1798827451),
('laravel-cache-fe5dbbcea5ce7e2988b8c69bcfdfde8904aabc1f', 'i:1;', 1798826444),
('laravel-cache-fe5dbbcea5ce7e2988b8c69bcfdfde8904aabc1f:timer', 'i:1798826444;', 1798826444);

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
(4, '2026_12_10_000609_create_posts_table', 1),
(5, '2026_12_10_233354_create_profiles_table', 1),
(6, '2026_12_13_134447_add_foreign_key_to_post_table', 1),
(7, '2026_12_14_004713_create_tags_table', 2),
(8, '2026_12_14_005116_create_post_tag_table', 3),
(9, '2026_12_19_140403_add_status_to_posts_table', 4),
(10, '2026_12_23_125439_add_views_to_posts_table', 5),
(11, '2026_12_24_030607_add_soft_deletes_to_posts_table', 6),
(12, '2026_12_30_003336_add_role_to_users_table', 7),
(13, '2026_12_30_005256_ensure_role_column_exists_in_users_table', 8);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `subtitle` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT '0',
  `views` int(11) DEFAULT 0,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `title`, `user_id`, `subtitle`, `body`, `image`, `created_at`, `updated_at`, `status`, `views`, `deleted_at`) VALUES
(1, 'My First Laravel Post', 1, 'Learning Laravel 12', 'This is my first post created using Laravel.', 'pic.jpg', '2026-12-01 14:29:29', '2026-12-05 14:29:29', '0', 0, NULL),
(2, 'two My two Laravel Post', 1, 'two Learning Laravel 12', 'two This is my first post created using Laravel.', 'twopic.jpg', '2026-12-02 14:29:29', '2026-12-07 14:29:29', '0', 0, NULL),
(3, 'third post', 2, 'third learning laravel 12', 'third This is my first post created using Laravel.', 'thirdpic.jpg', '2026-12-03 14:39:24', '2026-12-09 14:39:24', '1', 0, NULL),
(4, 'My Fourth Post', 1, 'Hello Laravel 4', 'Hello Laravel 4', 'laravel.png', '2026-12-13 18:06:06', '2026-12-24 23:18:03', '1', 101, NULL),
(6, 'title 2', 1, 'bio 2', 'bio 2', 'pic.png', '2026-12-18 02:27:34', '2026-12-24 07:31:20', '0', 0, '2026-12-24 07:31:20'),
(9, 'My Fourth Post', 1, 'Hello Laravel 4', 'Hello Laravel 4', 'laravel.png', '2026-12-18 16:03:23', '2026-12-18 16:03:23', '1', 0, NULL),
(10, 'My Fourth Post', 1, 'Hello Laravel 4', 'Hello Laravel 4', 'laravel.png', '2026-12-18 16:03:23', '2026-12-18 16:03:23', '1', 0, NULL),
(11, 'My Extra Post', 1, 'Hello Laravel Extra Post', 'Hello Laravel Extra Post', 'laravel.png', '2026-12-18 16:03:23', '2026-12-18 16:03:23', '0', 0, NULL),
(13, 'post 1406', 1, 'Hello Laravel 1358', 'Hello Laravel 1358', 'posts/Ke5uwalL65aowlPGKjmuXRf6ib1olqEuRn8aJ7oC.png', '2026-12-27 03:06:12', '2026-12-27 03:06:12', '0', 0, NULL),
(14, 'title 1634', 1, 'Hello Laravel 1358', 'Hello Laravel 1358', 'posts/cn0yafEMmXkicWuEW4E9kZpqnY8QBsAvR2wpWDlk.png', '2026-12-27 05:34:27', '2026-12-27 05:34:27', '0', 0, NULL),
(15, 'title 16w7', 1, 'Hello Laravel 1358', 'Hello Laravel 1358', 'posts/GmYIUgy1renwH2QzESIoWPdsRd97Q7FbwRqhg6G3.png', '2026-12-27 05:38:05', '2026-12-27 05:38:05', '0', 0, NULL),
(16, 'title 1640', 1, 'Hello Laravel 1358', 'Hello Laravel 1358', 'posts/2q3KodQgCJRyUJ1U3QniOix1EJgCBfnSZigSsHer.png', '2026-12-27 05:40:42', '2026-12-27 05:40:42', '0', 0, NULL),
(17, 'title 1646', 1, 'Hello Laravel 1358', 'Hello Laravel 1358', 'posts/liLrL7oktNeUPlUxQOU1l0dsuw9i4aT4nYkOSCzL.png', '2026-12-27 05:46:20', '2026-12-27 05:46:20', '0', 0, NULL),
(18, 'title 1648', 1, 'Hello Laravel 1358', 'Hello Laravel 1358', 'posts/jK25H4PdQCv4noOMaOLt43dY5au4J6N2mVU94g36.png', '2026-12-27 05:48:50', '2026-12-27 05:48:50', '0', 0, NULL),
(19, 'title 1656', 1, 'Hello Laravel 1358', 'Hello Laravel 1358', 'posts/QikJpZCfjBH2cB4d0BQJDmlhANSaim0VB7LdM0ZQ.png', '2026-12-27 06:07:15', '2026-12-27 06:07:15', '0', 0, NULL),
(20, 'title 1717', 1, 'Hello Laravel 1358', 'Hello Laravel 1358', 'posts/9m0TmDv89GfY3eXD3wyA5cy9R7iTEzJUVsVajQKc.png', '2026-12-27 06:18:01', '2026-12-27 06:18:01', '0', 0, NULL),
(21, 'aaaaaaaaaaaaaaaaaaaaaaaaa', 1, 'Hello Laravel 1749', 'Hello Laravel 1749', 'posts/VcwXj70LH5mBQwPRWo2feXW1AEZBlnPqh7QN1VJz.png', '2026-12-27 06:50:39', '2026-12-27 06:50:39', '0', 0, NULL),
(22, 'title twenty six evening', 1, 'Hello Laravel', 'Hello Laravel', 'posts/FUaMgdAgl2d3OB0mfs9JYNTemxVDXk80swoap03x.png', '2026-12-28 07:26:31', '2026-12-28 07:26:31', '0', 0, NULL),
(23, 'title thirty nine', 1, 'Hello Laravel', 'Hello Laravel', 'posts/onTs9LtwsGp74asfSJJxAMKhuPmG7uYmgBVAswMi.png', '2026-12-28 07:40:16', '2026-12-28 07:40:16', '0', 0, NULL),
(24, 'post with gates', 1, 'Hello Laravel', 'Hello Laravel', 'image.png', '2026-12-29 20:43:20', '2026-12-29 20:43:20', '0', 0, NULL),
(25, 'post with gates', 1, 'Hello Laravel', 'Hello Laravel', 'image.png', '2026-12-29 20:47:15', '2026-12-29 20:47:15', '0', 0, NULL),
(26, 'post with gates 0748', 1, 'Hello Laravel 0748', 'Hello Laravel 0748', 'image.png', '2026-12-29 20:48:31', '2026-12-29 20:48:31', '0', 0, NULL),
(29, 'Updated with new Policies from user with current ID', 5, 'Hello Laravel 0847', 'Hello Laravel 0847', 'image.png', '2026-12-30 21:59:15', '2026-12-30 22:31:40', '0', 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `post_tag`
--

CREATE TABLE `post_tag` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `post_id` bigint(20) UNSIGNED NOT NULL,
  `tag_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `post_tag`
--

INSERT INTO `post_tag` (`id`, `post_id`, `tag_id`, `created_at`, `updated_at`) VALUES
(16, 4, 1, NULL, NULL),
(17, 4, 2, NULL, NULL),
(18, 4, 3, NULL, NULL),
(19, 6, 1, NULL, NULL),
(20, 6, 2, NULL, NULL),
(21, 6, 3, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `profiles`
--

CREATE TABLE `profiles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `bio` text NOT NULL,
  `phone` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('JXIkWxEXAarN5od2usYF9kGw8XmOLLEJWGpjuJBa', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOFpCVTdkRUFYNjJTVDB6RGFZdEg5d3dMMDRJaVFXTGhGNFRWaGJlaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wb3N0LWltYWdlLzIzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1798463781),
('TfvyThz20H9erGbD09EGGjWicKYicQ6UiW2SeThF', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidnJiZWMwSldTRUUwSjJ4VjBYN2F5ODFNdjh3NWdpSUJEZDYxT3dYcyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9fQ==', 1798550016);

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tags`
--

INSERT INTO `tags` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Sport', '2026-12-13 20:57:34', '2026-12-13 20:57:34'),
(2, 'Design', '2026-12-13 20:58:21', '2026-12-13 20:58:21'),
(3, 'Tech', '2026-12-13 20:58:41', '2026-12-13 20:58:41'),
(4, 'Laravel', '2026-12-16 21:42:11', '2026-12-16 21:42:11');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`) VALUES
(1, 'Ravi Sharma', 'ravi@example.com', NULL, '$2y$12$RkfRZL/uJaHwm27/DPHf5O9GkQER0cwaYhiIP21QSTY0W5WYiqGOK', NULL, '2026-12-13 09:02:06', '2026-12-13 09:02:06', 'user'),
(2, 'Amit Kumar', 'amit@example.com', NULL, '$2y$12$mdShwRKjewajfGN1lDkwleisamxp4N8EOsWGNK56qkHuX3.P0cfRa', NULL, '2026-12-13 09:06:30', '2026-12-13 09:06:30', 'user'),
(4, 'user1@gmail.com', 'user1@gmail.com', NULL, '$2y$12$tnqi/RmXnxYGV0e9W4eBnOtxECYIz60dA4OwNt2QHdhNdw4AtjvDW', NULL, '2026-12-29 19:57:17', '2026-12-29 19:57:17', 'admin'),
(5, 'user2@gmail.com', 'user2@gmail.com', NULL, '$2y$12$ZiTlD3p55ZGzJqp6E8HxKeoVmBJdhpzQCOh1GeYm8B.rWuOGnHwim', NULL, '2026-12-30 21:44:37', '2026-12-30 21:44:37', 'user'),
(6, 'user3@gmail.com', 'user3@gmail.com', NULL, '$2y$12$iRcJxDE8RLCT3SwT.Moy4OIzTyDXycrqnV9JldOqVO8NlpZd99g22', NULL, '2026-12-31 22:05:24', '2026-12-31 22:05:24', 'user'),
(7, 'user4@gmail.com', 'user4@gmail.com', NULL, '$2y$12$ISetkfCblk2VasV6yG9.8eEhgIhYFBQfqmhD4zr/h3Mm6JG9Gnhh6', NULL, '2027-01-01 10:53:58', '2027-01-01 10:53:58', 'user'),
(8, 'hello2@gmail.com', 'hello2@gmail.com', '2027-01-01 12:29:44', '$2y$12$jGJz.d7Ij7VGCGBYzX8T6uEr8zIQ9CJowS3E8mkCQbR6Jb9h5x3G.', NULL, '2027-01-01 12:27:54', '2027-01-01 12:29:44', 'user'),
(9, 'user5@gmail.com', 'user5@gmail.com', '2027-01-01 12:46:31', '$2y$12$fJq9ksW1.U9774iacbkNbeNV27ilOiuJD/1rEgiOK0o/FElSIA5li', '4vZzB5DNBEeK5NRgs1zUzrfp0Y7kuKIMLUUn3K6xKUZkGKlKJzpZ0QfGC0Q9', '2027-01-01 12:45:58', '2027-01-01 12:52:14', 'user');

--
-- Indexes for dumped tables
--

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
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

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
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `posts_user_id_foreign` (`user_id`);

--
-- Indexes for table `post_tag`
--
ALTER TABLE `post_tag`
  ADD PRIMARY KEY (`id`),
  ADD KEY `post_tag_post_id_foreign` (`post_id`),
  ADD KEY `post_tag_tag_id_foreign` (`tag_id`);

--
-- Indexes for table `profiles`
--
ALTER TABLE `profiles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `profiles_user_id_foreign` (`user_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `post_tag`
--
ALTER TABLE `post_tag`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `profiles`
--
ALTER TABLE `profiles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `post_tag`
--
ALTER TABLE `post_tag`
  ADD CONSTRAINT `post_tag_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `post_tag_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `profiles`
--
ALTER TABLE `profiles`
  ADD CONSTRAINT `profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
