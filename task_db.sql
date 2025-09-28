
DROP TABLE IF EXISTS failed_jobs;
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
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS migrations;
CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2025_09_28_064814_create_tasks_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--
DROP TABLE IF EXISTS password_reset_tokens;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS personal_access_tokens;
CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

DROP TABLE IF EXISTS tasks;
CREATE TABLE `tasks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tasks`
--

INSERT INTO `tasks` (`id`, `title`, `description`, `created_at`, `updated_at`) VALUES
(1, 'asfdsadfa', 'adfsafasdf', '2025-09-28 00:56:51', '2025-09-28 00:56:51'),
(2, 'fasdfsaf', 'adfasdfs', '2025-09-28 00:56:51', '2025-09-28 00:56:51'),
(3, 'first task', 'good', '2025-09-28 01:11:50', '2025-09-28 01:11:50'),
(4, 'second task', 'very good', '2025-09-28 01:11:50', '2025-09-28 01:11:50'),
(5, 'third task', 'excellent', '2025-09-28 01:11:50', '2025-09-28 01:11:50'),
(6, 'dgdfsgsd', 'gdfgsdfgsd', '2025-09-28 01:12:43', '2025-09-28 01:12:43'),
(7, 'dfgsfdg', 'gsdfgds', '2025-09-28 01:12:43', '2025-09-28 01:12:43'),
(8, 's', 'fdsfds', '2025-09-28 01:12:53', '2025-09-28 01:12:53'),
(9, 'First Task', 'Good', '2025-09-28 02:41:36', '2025-09-28 02:41:36'),
(10, 'Second task', 'very good', '2025-09-28 02:41:36', '2025-09-28 02:41:36'),
(11, 'third task', 'excellent', '2025-09-28 02:41:36', '2025-09-28 02:41:36'),
(12, 'Task 1', 'Description for task 1', '2025-09-28 03:02:14', '2025-09-28 03:02:14'),
(13, 'Task 2', 'Description for task 2', '2025-09-28 03:02:14', '2025-09-28 03:02:14'),
(14, 'Task 1', 'Description for task 1', '2025-09-28 03:09:30', '2025-09-28 03:09:30'),
(15, 'Task 2', 'Description for task 2', '2025-09-28 03:09:30', '2025-09-28 03:09:30'),
(16, 'first task', 'dasfasf', '2025-09-28 03:19:00', '2025-09-28 03:19:00'),
(17, 'gfsadf', 'fasdsaf', '2025-09-28 03:19:00', '2025-09-28 03:19:00'),
(18, 'afsdfsa', 'faasdfds', '2025-09-28 03:19:00', '2025-09-28 03:19:00'),
(19, 'Task 1', 'Description for task 1', '2025-09-28 03:21:53', '2025-09-28 03:21:53'),
(20, 'Task 2', 'Description for task 2', '2025-09-28 03:21:53', '2025-09-28 03:21:53'),
(21, 'Task 1', 'Description for task 1', '2025-09-28 03:22:00', '2025-09-28 03:22:00'),
(22, 'Task 2', 'Description for task 2', '2025-09-28 03:22:00', '2025-09-28 03:22:00'),
(23, 'Task 1', 'Description for task 1', '2025-09-28 03:23:37', '2025-09-28 03:23:37'),
(24, 'Task 2', 'Description for task 2', '2025-09-28 03:23:37', '2025-09-28 03:23:37'),
(25, 'Task 1', 'Description for task 1', '2025-09-28 03:27:18', '2025-09-28 03:27:18'),
(26, 'Task 2', 'Description for task 2', '2025-09-28 03:27:18', '2025-09-28 03:27:18');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS users;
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
-- Indexes for dumped tables
--

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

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
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `tasks`
--
ALTER TABLE `tasks`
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
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tasks`
--
ALTER TABLE `tasks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;
COMMIT;
