-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 15, 2025 at 08:20 AM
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
-- Database: `healthyu_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `daily_logs`
--

CREATE TABLE `daily_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `weight` int(11) DEFAULT NULL,
  `height` int(11) DEFAULT NULL,
  `steps` int(11) DEFAULT NULL,
  `log_date` DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `daily_logs`
--

INSERT INTO `daily_logs` (`id`, `user_id`, `weight`, `height`, `steps`, `log_date`) VALUES
(1, 1, 63, 165, 2042, '2025-12-15');

-- --------------------------------------------------------

--
-- Table structure for table `food_logs`
--

CREATE TABLE `food_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `food_name` varchar(100) DEFAULT NULL,
  `calories` int(11) DEFAULT NULL,
  `log_date` DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `food_logs`
--

INSERT INTO `food_logs` (`id`, `user_id`, `food_name`, `calories`, `log_date`) VALUES
(1, 1, 'apel', 70, '2025-12-15'),
(2, 1, 'nanas ', 50, '2025-12-15'),
(3, 1, 'aaa2233', 32, '2025-12-15');

-- --------------------------------------------------------

--
-- Table structure for table `memberships`
--

CREATE TABLE `memberships` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `plan_type` enum('regular','student') NOT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `start_date` date DEFAULT NULL,
  `duration_months` int(11) DEFAULT 1,
  `end_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `memberships`
--

INSERT INTO `memberships` (`id`, `user_id`, `plan_type`, `status`, `start_date`, `duration_months`, `end_date`) VALUES
(1, 1, 'student', 'active', '2025-12-15', 3, '2026-03-15'),
(4, 4, 'regular', 'inactive', '2025-12-15', 12, '2026-12-10'),
(5, 4, 'regular', 'active', '2025-12-15', 1, '2026-01-14');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('student','public') DEFAULT 'student',
  `gender` enum('male','female') DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `gender`, `age`, `created_at`) VALUES
(1, 'Alvin Surya Saputra', 'alvin@gmail.com', '123', 'student', 'male', 19, '2025-12-14 21:18:09'),
(3, 'Test1', 'test1@gmail.com', '123', 'student', 'male', 19, '2025-12-14 22:58:41'),
(4, 'AL', 'ppk123@gmail.com', 'jmk12345678', 'student', 'male', 2004, '2025-12-14 23:10:45'),
(5, 'nadd', 'nadd@gmail.com', '123', 'student', 'female', 15, '2025-12-15 00:13:19');

-- --------------------------------------------------------

--
-- Table structure for table `user_workouts`
--

CREATE TABLE `user_workouts` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `category` enum('upper','lower','core','arms') NOT NULL,
  `exercise_name` varchar(100) DEFAULT NULL,
  `sets_reps` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_workouts`
--

INSERT INTO `user_workouts` (`id`, `user_id`, `category`, `exercise_name`, `sets_reps`) VALUES
(1, 1, 'upper', 'Push Up', '3x12'),
(2, 1, 'upper', 'Dumbbell Press', '3x10'),
(3, 1, 'lower', 'Squat', '4x10'),
(4, 1, 'lower', 'Lunge', '3x12/kaki'),
(5, 1, 'core', 'Plank', '3x60dtk'),
(6, 1, 'arms', 'Bicep Curl', '3x12'),
(7, 1, 'upper', 'amer kayang', '6x9'),
(13, 3, 'upper', 'Push Up', '3x12'),
(14, 3, 'lower', 'Squat', '4x10'),
(15, 3, 'core', 'Plank', '3x60dtk'),
(16, 3, 'arms', 'Bicep Curl', '3x12'),
(17, 4, 'upper', 'Push Up', '3x12'),
(18, 4, 'lower', 'Squat', '4x10'),
(19, 4, 'core', 'Plank', '3x60dtk'),
(20, 4, 'arms', 'Bicep Curl', '3x12'),
(21, 5, 'upper', 'Push Up', '3x12'),
(22, 5, 'lower', 'Squat', '4x10'),
(23, 5, 'core', 'Plank', '3x60dtk'),
(24, 5, 'arms', 'Bicep Curl', '3x12');

-- --------------------------------------------------------

--
-- Table structure for table `weekly_plans`
--

CREATE TABLE `weekly_plans` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `day_name` varchar(20) DEFAULT NULL,
  `focus_area` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `weekly_plans`
--

INSERT INTO `weekly_plans` (`id`, `user_id`, `day_name`, `focus_area`) VALUES
(1, 1, 'Senin', 'Upper'),
(2, 1, 'Selasa', 'Core'),
(3, 1, 'Rabu', 'Lower'),
(4, 1, 'Kamis', 'Rest'),
(5, 1, 'Jumat', 'Rest'),
(6, 1, 'Sabtu', 'Rest'),
(7, 1, 'Minggu', 'Rest'),
(15, 3, 'Senin', 'Rest'),
(16, 3, 'Selasa', 'Rest'),
(17, 3, 'Rabu', 'Rest'),
(18, 3, 'Kamis', 'Rest'),
(19, 3, 'Jumat', 'Rest'),
(20, 3, 'Sabtu', 'Rest'),
(21, 3, 'Minggu', 'Rest'),
(22, 4, 'Senin', 'Rest'),
(23, 4, 'Selasa', 'Rest'),
(24, 4, 'Rabu', 'Rest'),
(25, 4, 'Kamis', 'Rest'),
(26, 4, 'Jumat', 'Rest'),
(27, 4, 'Sabtu', 'Rest'),
(28, 4, 'Minggu', 'Rest'),
(29, 5, 'Senin', 'Rest'),
(30, 5, 'Selasa', 'Rest'),
(31, 5, 'Rabu', 'Rest'),
(32, 5, 'Kamis', 'Rest'),
(33, 5, 'Jumat', 'Rest'),
(34, 5, 'Sabtu', 'Rest'),
(35, 5, 'Minggu', 'Rest');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `daily_logs`
--
ALTER TABLE `daily_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `food_logs`
--
ALTER TABLE `food_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `memberships`
--
ALTER TABLE `memberships`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_workouts`
--
ALTER TABLE `user_workouts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `weekly_plans`
--
ALTER TABLE `weekly_plans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `daily_logs`
--
ALTER TABLE `daily_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `food_logs`
--
ALTER TABLE `food_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `memberships`
--
ALTER TABLE `memberships`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `user_workouts`
--
ALTER TABLE `user_workouts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `weekly_plans`
--
ALTER TABLE `weekly_plans`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `daily_logs`
--
ALTER TABLE `daily_logs`
  ADD CONSTRAINT `daily_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `food_logs`
--
ALTER TABLE `food_logs`
  ADD CONSTRAINT `food_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `memberships`
--
ALTER TABLE `memberships`
  ADD CONSTRAINT `memberships_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_workouts`
--
ALTER TABLE `user_workouts`
  ADD CONSTRAINT `user_workouts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `weekly_plans`
--
ALTER TABLE `weekly_plans`
  ADD CONSTRAINT `weekly_plans_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
