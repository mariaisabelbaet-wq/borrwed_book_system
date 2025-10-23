-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Oct 22, 2025 at 01:54 PM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `borrowing_book`
--

-- --------------------------------------------------------

--
-- Table structure for table `borrow_history`
--

DROP TABLE IF EXISTS `borrow_history`;
CREATE TABLE IF NOT EXISTS `borrow_history` (
  `record_id` int NOT NULL AUTO_INCREMENT,
  `student_id` varchar(50) NOT NULL,
  `fullname` varchar(150) NOT NULL,
  `book_id` int NOT NULL,
  `book_title` varchar(255) NOT NULL,
  `date_borrowed` date DEFAULT (curdate()),
  `return_status` varchar(20) DEFAULT 'Unreturned',
  `date_returned` date DEFAULT NULL,
  PRIMARY KEY (`record_id`),
  KEY `fk_student` (`student_id`)
) ENGINE=MyISAM AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `borrow_history`
--

INSERT INTO `borrow_history` (`record_id`, `student_id`, `fullname`, `book_id`, `book_title`, `date_borrowed`, `return_status`, `date_returned`) VALUES
(1, 'S001', 'Maria Dela Cruz', 101, 'Introduction to Programming', '2025-10-20', 'Unreturned', NULL),
(2, 'S002', 'Juan Santos', 102, 'Database Systems', '2025-10-20', 'Unreturned', NULL),
(10, 'S005', 'Liza Ramos', 110, 'Principles of Marketing', '2025-10-24', 'Unreturned', NULL),
(11, '22-08564', 'arianne paula tayag esteron', 545678, 'math', '2025-10-22', 'Unreturned', NULL),
(12, '22-08564', 'abba tayag esteron', 545678, 'englsih', '2025-10-22', 'Unreturned', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
CREATE TABLE IF NOT EXISTS `students` (
  `student_id` varchar(50) NOT NULL,
  `fullname` varchar(255) NOT NULL,
  PRIMARY KEY (`student_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`student_id`, `fullname`) VALUES
('S001', 'Maria Dela Cruz'),
('S002', 'Juan Santos'),
('S005', 'Liza Ramos'),
('22-08564', 'arianne paula tayag esteron');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
