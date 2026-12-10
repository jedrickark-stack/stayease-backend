-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 10, 2026 at 01:48 PM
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
-- Database: `stayease_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `PaymentID` int(11) NOT NULL,
  `Amount` decimal(10,2) NOT NULL,
  `PaymentMethod` varchar(50) NOT NULL,
  `PaymentStatus` enum('Pending','Paid','Failed') NOT NULL DEFAULT 'Pending',
  `PaymentDate` datetime DEFAULT NULL,
  `ReservationID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`PaymentID`, `Amount`, `PaymentMethod`, `PaymentStatus`, `PaymentDate`, `ReservationID`) VALUES
(5, 5400.00, 'GCash', 'Pending', NULL, 7);

-- --------------------------------------------------------

--
-- Table structure for table `reservations`
--

CREATE TABLE `reservations` (
  `ReservationID` int(11) NOT NULL,
  `CheckInDate` date NOT NULL,
  `CheckOutDate` date NOT NULL,
  `ReservationStatus` enum('Pending','Confirmed','Cancelled') NOT NULL DEFAULT 'Pending',
  `CreatedAt` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `UserID` int(11) NOT NULL,
  `RoomID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reservations`
--

INSERT INTO `reservations` (`ReservationID`, `CheckInDate`, `CheckOutDate`, `ReservationStatus`, `CreatedAt`, `UserID`, `RoomID`) VALUES
(4, '2026-12-01', '2026-12-03', 'Pending', '2026-11-25 13:31:28.794449', 2, 1),
(6, '2026-12-20', '2026-12-22', 'Pending', '2026-11-26 17:14:26.321545', 2, 1),
(7, '2026-12-10', '2026-12-12', 'Pending', '2026-11-27 20:14:36.044741', 11, 1);

-- --------------------------------------------------------

--
-- Table structure for table `rooms`
--

CREATE TABLE `rooms` (
  `RoomID` int(11) NOT NULL,
  `RoomNumber` varchar(20) NOT NULL,
  `PricePerNight` decimal(10,2) NOT NULL,
  `Status` enum('Available','Unavailable') NOT NULL DEFAULT 'Available',
  `RoomTypeID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rooms`
--

INSERT INTO `rooms` (`RoomID`, `RoomNumber`, `PricePerNight`, `Status`, `RoomTypeID`) VALUES
(1, '101', 2700.00, 'Available', 1);

-- --------------------------------------------------------

--
-- Table structure for table `room_types`
--

CREATE TABLE `room_types` (
  `RoomTypeID` int(11) NOT NULL,
  `TypeName` varchar(50) NOT NULL,
  `Description` text DEFAULT NULL,
  `Capacity` int(11) NOT NULL,
  `BasePrice` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `room_types`
--

INSERT INTO `room_types` (`RoomTypeID`, `TypeName`, `Description`, `Capacity`, `BasePrice`) VALUES
(1, 'Deluxe', 'A comfortable deluxe hotel room', 2, 2500.00);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `UserID` int(11) NOT NULL,
  `FullName` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `PasswordHash` varchar(255) NOT NULL,
  `Role` enum('Guest','Admin') NOT NULL DEFAULT 'Guest',
  `CreatedAt` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`UserID`, `FullName`, `Email`, `PasswordHash`, `Role`, `CreatedAt`) VALUES
(1, 'Test Guest', 'guest01@example.com', '$2b$10$pAHabhgh92mgYC7fD7ze2u830q0rcI2ZzXioVMbTl9rR5s6zuxWoS', 'Guest', '2026-10-25 16:36:19.445043'),
(2, 'Guest Two', 'guest02@example.com', '$2b$10$YsCQ2KE/ciyk74UNfJRTa.LUdhOtXGAUnA5J22bsHDFFR5hE3OgeO', 'Guest', '2026-10-30 12:08:20.099230'),
(3, 'Guest Three', 'guest03@example.com', '$2b$10$Weeu4a1LnyQGrLUVUqNDouimVf1fD.5XV.jje9rFKgCtdCVapPNYC', 'Guest', '2026-10-30 12:46:36.660580'),
(4, 'StayEase Admin', 'admin@stayease.com', '$2b$10$B.MKVdZds1emAzKeOT4Ek.zF0gPymL2XodjSgwxTGzX/qm/3At3nm', 'Admin', '2026-10-30 13:01:20.064114'),
(7, 'Auth Test User', 'authtest01@example.com', '$2b$10$cdkewOTPhArcvN631YBs1OyWS2xD.sM9X6Ip6ysMBMqm.Oxbcen/2', 'Guest', '2026-11-26 17:07:51.679496'),
(8, 'Video Demo User', 'videodemo01@example.com', '$2b$10$YGtROGGLCzpPXIWlQBEPk.0e4/lqe0ZjD9sETUaP72HrfhWxaYIuu', 'Guest', '2026-11-27 17:23:53.634161'),
(9, 'Video Demo User', 'videodemo02@example.com', '$2b$10$06Ae2NO6T.sV8cyDg/5RxeXomUQ3aARjMD42LmeXatD88GrQDnGoK', 'Guest', '2026-11-27 17:34:37.604646'),
(10, 'Video Demo User', 'videodemo03@example.com', '$2b$10$ex6dexEeYqtUODqx.3f4neDnpGJ2A6McnHegcfLyFi4bFNZZCLs3S', 'Guest', '2026-11-27 17:38:59.238229'),
(11, 'Video Demo User', 'videodemo04@example.com', '$2b$10$M0thNQjjDCpepuqnj8SDu.MZML0Z7W5kC3SAsPa3JdDi7BNZZcUxG', 'Guest', '2026-11-27 20:01:07.049782'),
(12, 'StayEase Guest', 'stayguest01@example.com', '$2b$10$qKgCUjMVQCBbGgPX1TMsvuwpIczC9tW.eJEqo0xMOa2PK8Cf5BG8S', 'Guest', '2026-11-27 21:47:47.140938');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`PaymentID`),
  ADD KEY `FK_03eb70214f38f5c68ce168e8bb0` (`ReservationID`);

--
-- Indexes for table `reservations`
--
ALTER TABLE `reservations`
  ADD PRIMARY KEY (`ReservationID`),
  ADD KEY `FK_d52dbf058f6295bfa3659ffc509` (`UserID`),
  ADD KEY `FK_bbc3c18b8b09746bb41be808630` (`RoomID`);

--
-- Indexes for table `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`RoomID`),
  ADD UNIQUE KEY `IDX_a912599f95b86b268f430fa956` (`RoomNumber`),
  ADD KEY `FK_b583860ec689fe1ff517c1e4984` (`RoomTypeID`);

--
-- Indexes for table `room_types`
--
ALTER TABLE `room_types`
  ADD PRIMARY KEY (`RoomTypeID`),
  ADD UNIQUE KEY `IDX_6524769285c7477d80aebaec73` (`TypeName`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`UserID`),
  ADD UNIQUE KEY `IDX_f73ebcea50dd1c375f20260dbe` (`Email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `PaymentID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `reservations`
--
ALTER TABLE `reservations`
  MODIFY `ReservationID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `rooms`
--
ALTER TABLE `rooms`
  MODIFY `RoomID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `room_types`
--
ALTER TABLE `room_types`
  MODIFY `RoomTypeID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `UserID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `FK_03eb70214f38f5c68ce168e8bb0` FOREIGN KEY (`ReservationID`) REFERENCES `reservations` (`ReservationID`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `reservations`
--
ALTER TABLE `reservations`
  ADD CONSTRAINT `FK_bbc3c18b8b09746bb41be808630` FOREIGN KEY (`RoomID`) REFERENCES `rooms` (`RoomID`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `FK_d52dbf058f6295bfa3659ffc509` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `rooms`
--
ALTER TABLE `rooms`
  ADD CONSTRAINT `FK_b583860ec689fe1ff517c1e4984` FOREIGN KEY (`RoomTypeID`) REFERENCES `room_types` (`RoomTypeID`) ON DELETE NO ACTION ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
