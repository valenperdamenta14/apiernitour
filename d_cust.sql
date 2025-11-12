-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 07, 2025 at 04:59 PM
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
-- Database: `d_cust`
--

-- --------------------------------------------------------

--
-- Table structure for table `db_customer`
--

CREATE TABLE `db_customer` (
  `id` int(11) NOT NULL,
  `nama` varchar(15) NOT NULL,
  `email` varchar(30) NOT NULL,
  `telepon` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `db_customer`
--

INSERT INTO `db_customer` (`id`, `nama`, `email`, `telepon`) VALUES
(1, 'Agus', 'Agus@gmail.com', '0812345678'),
(2, 'Xuo', 'Xuo@gmail.com', '0819876543'),
(3, 'Chuah', 'Chuah@gmail.com', '0812346788'),
(4, 'John', 'John@gmail.com', '0819875433'),
(5, 'Amy', 'Amy@gmail.com', '0812346777'),
(6, 'Jane', 'Jane@gmail.com', '0899221111'),
(7, 'Rohan', 'Rohan@gmail.com', '0821223421'),
(8, 'Asyurah', 'Asyurah@gmail.com', '0821992001'),
(9, 'Syahmi', 'Syahmi@gmail.com', '0821999111'),
(10, 'Kayla', 'Kayla@gmail.com', '0876641999');

-- --------------------------------------------------------

--
-- Table structure for table `db_ulasan`
--

CREATE TABLE `db_ulasan` (
  `id` int(11) NOT NULL,
  `nama` varchar(15) NOT NULL,
  `guide` enum('Very Good','Ok Lah','Not Bad','So So Only','Not Good') NOT NULL,
  `food` enum('Very Good','Ok Lah','Not Bad','So So Only','Not Good') NOT NULL,
  `transport` enum('Very Good','Ok Lah','Not Bad','So So Only','Not Good') NOT NULL,
  `hotel` enum('Very Good','Ok Lah','Not Bad','So So Only','Not Good') NOT NULL,
  `attractions` enum('Very Good','Ok Lah','Not Bad','So So Only','Not Good') NOT NULL,
  `sentimen` enum('Positif','Negatif','','') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `db_ulasan`
--

INSERT INTO `db_ulasan` (`id`, `nama`, `guide`, `food`, `transport`, `hotel`, `attractions`, `sentimen`) VALUES
(1, 'Agus', 'Very Good', 'Not Bad', 'Ok Lah', 'Ok Lah', 'Not Bad', 'Negatif'),
(2, 'Xuo', 'Very Good', 'Very Good', 'Very Good', 'Ok Lah', 'Ok Lah', 'Positif'),
(3, 'Chuah', 'Very Good', 'Very Good', 'Not Bad', 'Very Good', 'So So Only', 'Positif'),
(4, 'John', 'Very Good', 'Ok Lah', 'Ok Lah', 'Not Bad', 'So So Only', 'Negatif'),
(5, 'Amy', 'Very Good', 'Ok Lah', 'Very Good', 'Very Good', 'Ok Lah', 'Positif'),
(6, 'Jane', 'Very Good', 'Not Good', 'Very Good', 'So So Only', 'Ok Lah', 'Negatif'),
(7, 'Rohan', 'Very Good', 'Not Good', 'Not Good', 'Very Good', 'Ok Lah', 'Positif'),
(8, 'Asyurah', 'Very Good', 'Very Good', 'Very Good', 'Very Good', 'Very Good', 'Positif'),
(9, 'Syahmi', 'Very Good', 'Very Good', 'Very Good', 'Very Good', 'Very Good', 'Positif'),
(10, 'Kayla', 'Very Good', 'Ok Lah', 'Very Good', 'Ok Lah', 'Very Good', 'Positif');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(2) NOT NULL,
  `nama` varchar(15) NOT NULL,
  `jabatan` enum('Admin','Customer') NOT NULL,
  `username` varchar(11) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `jabatan`, `username`, `password`) VALUES
(1, 'Nurul Hasanah', 'Admin', 'Nurul', '123');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `db_customer`
--
ALTER TABLE `db_customer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `db_ulasan`
--
ALTER TABLE `db_ulasan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `db_customer`
--
ALTER TABLE `db_customer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `db_ulasan`
--
ALTER TABLE `db_ulasan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
