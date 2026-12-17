-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 17, 2026 at 01:41 AM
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
-- Database: `laravelcourse`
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
(6, '0001_01_01_000000_create_users_table', 1),
(7, '0001_01_01_000001_create_cache_table', 1),
(8, '0001_01_01_000002_create_jobs_table', 1),
(9, '2026_09_11_172636_create_posts_table', 1),
(10, '2026_09_12_122928_add_status_and_author_to_posts', 2),
(11, '2026_09_15_151543_add_image_to_posts', 3);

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
  `body` text NOT NULL,
  `status` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `author` varchar(255) DEFAULT NULL,
  `image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `title`, `body`, `status`, `created_at`, `updated_at`, `author`, `image`) VALUES
(2, 'Sint unde officia a voluptatem.', 'Consequatur voluptatem sunt est nihil reiciendis molestiae quo. Ea optio iure aut quam. Asperiores deleniti maiores quae.', 0, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Marian Swift', ''),
(3, 'Aspernatur nostrum totam eius consequatur qui voluptate.', 'Porro aliquam fuga aliquid tenetur aspernatur. Ducimus excepturi aut aliquid. Dolore explicabo quis ab veniam magni qui odit. Nemo placeat consequatur expedita laudantium.', 1, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Dr. Alisa Wilderman', ''),
(4, 'Tenetur ab quia molestiae officiis.', 'Aut ut iste sint qui facilis debitis nesciunt. Voluptatem nihil nam facilis vitae ipsam. Ratione doloremque nulla quis officia similique rerum molestias aut. Et rerum veniam fugiat quis et.', 0, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Miss Janis Abbott', ''),
(5, 'Id illo reiciendis fugit et suscipit.', 'Fuga voluptas ipsam animi quis omnis. Distinctio cum delectus aliquam temporibus est ipsa doloribus. Architecto molestiae error qui quisquam eveniet sit.', 1, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Christiana Marvin', ''),
(6, 'Earum aut similique sint ut.', 'Autem maxime hic explicabo vero ut nemo deserunt. Qui repellat deleniti et qui voluptates eius eius. Dolorem sed omnis consectetur consequatur sunt et. Facere tempora nisi aperiam modi dolorum velit.', 1, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Enos Boyle', ''),
(7, 'Adipisci alias sapiente aut aliquam.', 'Quia officia quibusdam est sapiente nihil. Praesentium minima numquam deleniti iure accusamus sit omnis. Numquam eveniet saepe in est non enim sit. Omnis dolor ut illum doloribus.', 1, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Evan Schulist', ''),
(8, 'Atque maxime quo et soluta.', 'Ut eum optio ut eligendi et laudantium. Omnis est atque reiciendis asperiores voluptates eum recusandae. Numquam est tempora id.', 1, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Joyce Hermiston', ''),
(9, 'Aperiam et consequatur explicabo aut delectus expedita voluptates.', 'Aut nulla eligendi nostrum iusto. Quo ad molestiae pariatur quia tempore nesciunt fugiat. Numquam totam est est perferendis.', 0, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Chelsey Miller', ''),
(10, 'Voluptates dicta voluptate quos.', 'Quidem et corrupti illo. Est facilis fugiat expedita qui eos qui. Vel consequuntur nam ad. Saepe qui distinctio quia.', 0, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Lillian Kuhn', ''),
(11, 'Aut vel rerum eveniet debitis veritatis ratione.', 'Fugiat sint molestiae at quis et iusto. Voluptatem et consequatur ullam similique eos eum. Voluptatem aut corrupti cumque incidunt. Ad odio rerum quaerat laudantium expedita et sint.', 1, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Percival Orn V', ''),
(12, 'Ab explicabo eveniet enim voluptatem voluptatem beatae et rerum.', 'Odio porro enim consequatur mollitia. Accusantium tenetur in soluta ut et sed ipsa. Perferendis rem et eius voluptatibus modi ut eveniet.', 1, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Martina Kovacek MD', ''),
(13, 'Qui esse non vel et non reiciendis.', 'Ut quod recusandae molestias. Rem suscipit corporis non ea. Eius quibusdam quibusdam est dolores corrupti. Debitis et harum qui vitae quas voluptates ut exercitationem.', 0, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Ms. Leanna Kilback DDS', ''),
(14, 'Hic qui consequatur omnis quia autem consequatur officia.', 'Consectetur qui qui vel qui magnam perferendis culpa. Blanditiis est quo porro nulla. Nulla animi dicta iste voluptatum ut.', 0, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Dedrick Windler MD', ''),
(15, 'Ut autem animi unde dolores aperiam odit aut.', 'Corporis et cupiditate et. Id delectus qui iste dolorem aperiam aperiam voluptate. Ea nisi cumque laborum repellendus nihil inventore. Fuga totam molestiae rerum voluptatem delectus fugit.', 1, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Hershel Harber', ''),
(16, 'Ullam dolor quis harum omnis nemo nulla.', 'Sunt qui ut excepturi repudiandae neque odit cum. Voluptatem nihil iure a pariatur.', 1, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Dianna Buckridge Sr.', ''),
(17, 'Ab magni explicabo molestiae sed ut inventore.', 'Aut et velit facilis aliquam non. Laboriosam velit eius qui et. Omnis veritatis et amet quas ab et. Quae molestiae nesciunt velit iste sunt nostrum aut.', 1, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Mr. Jeremy Howell III', ''),
(18, 'Assumenda quasi minima provident eveniet animi modi ducimus.', 'Consequatur praesentium eaque et enim voluptatem commodi qui. Consequatur pariatur nihil aperiam laboriosam eos debitis. Labore perspiciatis deleniti ut voluptatem sit quibusdam odit.', 0, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Raquel Jacobs', ''),
(19, 'Esse et sed unde temporibus eaque.', 'Eum consequatur architecto similique sunt. Corporis velit voluptatum non molestias aut et et. Dolores ea cupiditate cum provident iste.', 0, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Morton Adams', ''),
(20, 'Accusantium esse autem provident totam blanditiis cumque vel.', 'Rerum doloribus repellat aut. Hic est est vel in corrupti. Ex quibusdam et rerum cumque.', 0, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Tianna King Jr.', ''),
(21, 'Qui eum voluptas adipisci voluptas.', 'Aut soluta velit aliquid harum et ut nesciunt. Et vel molestiae aspernatur esse. Consectetur dignissimos quas minus voluptatem ea rerum. Quia omnis vel beatae eum non temporibus consectetur.', 1, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Miss Eda Weber', ''),
(22, 'Dolores rerum sed aut enim ex voluptatem debitis voluptatem.', 'Dolores explicabo harum qui sed. Et cum et consequatur facilis eligendi. Aspernatur natus autem non.', 1, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Roderick Greenfelder', ''),
(23, 'Nam repellat cum quia ipsum sapiente ratione atque dolore.', 'Quibusdam qui autem esse occaecati sit. Eligendi consequuntur dolores laborum molestiae molestiae aliquid. Iure mollitia tempore commodi aut qui eligendi. Dolor et et sit harum.', 1, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Karl Hilpert', ''),
(24, 'Veritatis porro accusantium optio.', 'Iste laboriosam quisquam ad sint enim non. Eum in possimus id animi repellat consequuntur illo. Ut aliquam sint tenetur. Qui dolorem est voluptatem facilis. Voluptatem sunt veniam id ullam ex.', 0, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Simone Bruen', ''),
(25, 'Voluptatem sequi deleniti quas amet consectetur omnis.', 'Quo ad dolore qui sunt harum. Reiciendis qui qui possimus sed non consectetur asperiores. Hic dolorem et consequuntur aperiam sit recusandae. Accusamus animi eum quo officiis totam consequuntur aspernatur.', 0, '2026-09-12 11:35:46', '2026-09-12 11:35:46', 'Clay Nitzsche', ''),
(28, 'here is new title night', 'Night An artificial intelligence researcher who quit AI firm Anthropic has said people working on the technology were \"genuinely frightened\" about the speed of its advancements and what it could mean for humanity.\"I believe that if we don\'t slow down at the current rate of progress, there is a strong chance that we could all die in the immediate future,\" he said.Jacob Coxon was speaking to the BBC after his resignation post on the dangers of AI went viral on a backdrop of growing safety concerns about the industry.', 1, '2026-09-13 10:00:55', '2026-09-13 10:00:55', 'webcoding night', ''),
(29, 'Really a new post night view updated', 'Really Night view updated The 27-year-old\'s former boss, Anthropic head Dario Amodei, recently called for AI development to slow down - though some have questioned the motivations behind this.The bosses of two rival AI firms, Sam Altman of OpenAI and Elon Musk of xAI, have both said they agree with Amodei\'s proposal for industry-wide deceleration and regulation, as well as independent monitoring of AI model development.', 1, '2026-09-13 10:22:31', '2026-09-13 10:29:10', 'Really Ravi Sharma night view updated', ''),
(30, 'new title', 'new body text', 1, NULL, NULL, 'new author', ''),
(32, 'here is new post with upload', 'Trump called the decision a blow to his political party. \"Republicans just got another bad decision from the United States Supreme Court,\" the president wrote on Truth Social.', 1, '2026-09-15 10:17:36', '2026-09-15 10:17:36', 'webcoding', 'uploads/1789487255-yoga-1.jpg'),
(33, 'here is new post with mail', 'Hypothetically, if we did have to implement, it would have a huge impact, and it would be very costly. At this point, we already have our envelopes printed,\" Josh Zygielbaum, the Adams County, Colorado clerk and recorder, told the BBC the day before the Supreme Court ruled.', 1, '2026-09-15 11:43:59', '2026-09-15 11:43:59', 'WebCoding  Mail Specific', 'uploads/1789492438-yoga-1.jpg'),
(34, 'Here is another mail', 'In June, the justices ruled that states may count ballots postmarked by election day, rejecting the Trump administration\'s push to block votes being tallied when they are received after polls close.', 1, '2026-09-15 11:50:43', '2026-09-15 11:50:43', 'Ravi Sharma', 'uploads/1789492843-yoga-1.jpg'),
(35, 'here is new posts with auth', 'Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm Lorem Ipsum 0955pm', 1, '2026-09-16 10:56:35', '2026-09-16 10:56:35', 'Ravi Sharma', 'uploads/1789575995-yoga-1.jpg'),
(36, 'here is another post', 'lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm', 1, '2026-09-16 12:22:23', '2026-09-16 12:22:23', 'mail@gmail.com', 'uploads/1789581142-yoga-1.jpg'),
(37, 'here is another post', 'lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm lorem ipsum 1122pm', 1, '2026-09-16 12:24:23', '2026-09-16 12:24:23', 'mail@gmail.com', 'uploads/1789581263-yoga-1.jpg'),
(38, 'here is new post with route groups', 'Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050', 1, '2026-09-17 11:51:09', '2026-09-17 11:51:09', 'mail@gmail.com', 'uploads/1789665669-yoga-1.jpg'),
(39, 'here is new post with route groups', 'Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050 Lorem Ipsum 1050', 1, '2026-09-17 11:55:14', '2026-09-17 11:55:14', 'mail@gmail.com', 'uploads/1789665914-yoga-1.jpg');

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
('WnHDFr89cdz2sN90ugU2mZPzl0qnKXeiTtnGgTYX', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoiMGppYmxsamlNVmtOZ1NFSzZQVFhrQ2swUzZpUm11VWpDbFI4Ym1pSyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo5OiJhbGwucG9zdHMiO31zOjM6InVybCI7YTowOnt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjQ6ImF1dGgiO2E6MTp7czoyMToicGFzc3dvcmRfY29uZmlybWVkX2F0IjtpOjE3ODk2NjMxNzk7fX0=', 1789666127);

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
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Ravi', 'mail@gmail.com', NULL, '$2y$12$L/oJqUjXPmmF1rdpEuv19.jxhxVcUR1jQCHqlBezbM0Ql4Kfy.NGC', NULL, '2026-09-16 09:37:17', '2026-09-16 11:25:51');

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
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
