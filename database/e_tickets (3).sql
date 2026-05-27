-- phpMyAdmin SQL Dump
-- version 4.8.0.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 27, 2026 at 05:31 PM
-- Server version: 10.1.32-MariaDB
-- PHP Version: 5.6.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `e_tickets`
--

-- --------------------------------------------------------

--
-- Table structure for table `eventmanager`
--

CREATE TABLE `eventmanager` (
  `id` int(10) NOT NULL,
  `name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `eventmanager`
--

INSERT INTO `eventmanager` (`id`, `name`, `email`, `password`) VALUES
(3, 'Ujwal Bhalgat', 'ujwalbhalgat19@gmail.com', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `eventmaster`
--

CREATE TABLE `eventmaster` (
  `eid` int(5) NOT NULL,
  `ename` varchar(100) NOT NULL,
  `date` varchar(20) NOT NULL,
  `prize` varchar(100) NOT NULL,
  `image` varchar(1000) NOT NULL,
  `quote` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `eventmaster`
--

INSERT INTO `eventmaster` (`eid`, `ename`, `date`, `prize`, `image`, `quote`) VALUES
(6, 'Solo Dance', '10 Feb 2026', 'Trophy + &#8377;2000, &#8377;1000, &#8377;500 for Top 3', 'solodance.jpeg', 'Show off your energy and moves in a high-energy solo dance competition. Any style allowed. Max 2 min'),
(8, 'Rampwalk', '11 Feb 2026', 'Best male & female: &#8377;1500 + certificates', 'rampwalk.jpeg', 'Showcase confidence and personality on the ramp with ethnic and western themes! Walk, spin, and shin'),
(9, 'Stand Up', '11 Feb 2026', 'Winner: &#8377;1200, Runner: &#8377;700\"', 'standup.jpg', 'Make the college laugh! New jokes, original humor. Up to 4 mins?best act wins!'),
(10, 'Traditional Look Day', '12 Feb 2026', 'Best Dressed: Gift Hampers', 'tradational.jpg', 'Wear your best ethnic attire. Selfie booths, best dressed polls, and spot prizes every hour.'),
(11, 'Rangoli', '12 Feb 2026', 'Top 2: &#8377;1700 & &#8377;1000 + certificates', 'rangoli.jpg', 'Draw vibrant rangolis! Teams of 2, all material provided. Surprise design themes on the day!'),
(12, 'Photography', '13 Feb 2026', 'Best Photo: &#8377;1200 + certificate', 'photography.jpeg', 'Capture the campus buzz! On-spot themes, print display wall. Bring DSLR/phone. Creativity above tech'),
(13, 'Best Reel of Event', '14 Feb 2026', 'Winners: College Feature + special rewards', 'reel.jpg', 'Make Insta reels that go viral! Max 90 sec. Must tag college page. Top reels get featured!'),
(14, 'Robotics', '14 Feb 2026', 'Prizes: &#8377;3000, &#8377;2000, &#8377;1000 + medals', 'robot.jpg', 'Make, code and compete with bots! Line following, maze & sumo. Demo booth for all techies.'),
(15, 'Hackathon', '15-16 Feb 2026', 'Winners: &#8377;7000, &#8377;4000, &#8377;2000 + internship offers', 'hacakaton.jpg', '24-hr marathon. Code against clock, with snacks, music & mentors. Real-world IT challenges. Team up!'),
(16, 'Tug of War', '16 Feb 2026', 'Winning Team: Certificate + Memento', 'tugofwar.jpg', 'Strength meets teamwork in this classic favorite! Teams of 8, knockout rounds?roaring crowd!'),
(17, 'Treasure Hunt', '17 Feb 2026', 'Winners: Trophies + &#8377;2000', 'treasurehunt.jpg', 'Solve clues, race all across campus, unlock hidden prizes! Max 4 per team. Super fun!'),
(18, 'Online Games', '17 Feb 2026', 'Top 2: Certificates + game merchandise', 'online.jpg', 'BGMI, FIFA & CoD online! Multiplayer elimination. Gaming cafe atmosphere?live commentary.'),
(19, 'Chess', '18 Feb 2026', 'Top 3: Trophies + &#8377;1500, &#8377;1000, &#8377;700', 'chess.jpeg', 'Rapid chess tourney in Swiss format. All skill levels. Chill-out zone for waiting players.');

-- --------------------------------------------------------

--
-- Table structure for table `participantregistration`
--

CREATE TABLE `participantregistration` (
  `rid` int(5) NOT NULL,
  `eid` int(5) NOT NULL,
  `id` int(5) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `mobile` varchar(10) NOT NULL,
  `tid` int(20) NOT NULL,
  `paymentss` varchar(1000) NOT NULL,
  `review` varchar(1000) NOT NULL,
  `qr` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `participantregistration`
--

INSERT INTO `participantregistration` (`rid`, `eid`, `id`, `name`, `email`, `mobile`, `tid`, `paymentss`, `review`, `qr`) VALUES
(1, 6, 51, 'Ujwal Yogesh Bhalgat', 'ujwalbhalgat19@gmail.com', '7030899000', 2342, 'images (5).jpeg', '', '1010001.png');

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `id` int(10) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(30) NOT NULL,
  `cpassword` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`id`, `name`, `email`, `password`, `cpassword`) VALUES
(51, 'Ujwal Yogesh Bhalgat', 'ujwalbhalgat19@gmail.com', 'Ujwal@2007', 'Ujwal@2007'),
(52, 'Vaishali Bhalgat', 'vaishalibhalgat4507@gmail.com', 'Vai@123', 'Vai@123'),
(53, 'Yogesh Bhalgat', 'ujwalbhalgat9000@gmail.com', 'Yogi@2007', 'Yogi@2007'),
(54, 'Yogesh Bhalgat', 'ujwalbhalgat9000@gmail.com', 'Yogi@2007', 'Yogi@2007'),
(55, 'Yogesh Bhalgat', 'yogeshbhalgat4501@gmail.com', 'Yogi@2007', 'Yogi@2007'),
(56, 'Dulari Bhalgat', 'dulari1@gmail.com', 'Dulari@2007', 'Dulari@2007'),
(57, 'sbe', 'egge@gmail.com', 'Ujju@123', 'Uju@2002'),
(58, 'JBSC', 'hed@gmail.com', 'Ujwal@123', 'Ujwal@123');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `eventmanager`
--
ALTER TABLE `eventmanager`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `eventmaster`
--
ALTER TABLE `eventmaster`
  ADD PRIMARY KEY (`eid`);

--
-- Indexes for table `participantregistration`
--
ALTER TABLE `participantregistration`
  ADD PRIMARY KEY (`rid`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `eventmanager`
--
ALTER TABLE `eventmanager`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `eventmaster`
--
ALTER TABLE `eventmaster`
  MODIFY `eid` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `participantregistration`
--
ALTER TABLE `participantregistration`
  MODIFY `rid` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `student`
--
ALTER TABLE `student`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
