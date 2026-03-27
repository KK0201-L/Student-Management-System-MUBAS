-- phpMyAdmin SQL Dump

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

-- Database: `schoolnew1`

-- Table structure for table `attendance`

CREATE TABLE `attendance` (
  `sid` int(10) NOT NULL,
  `date` date NOT NULL,
  `aid` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
--
-- Dumping data for table `attendance`
--
INSERT INTO `attendance` (`sid`, `date`, `aid`) VALUES
(2, '2020-05-25', 3),
(1, '2020-05-30', 4),
(2, '2020-05-02', 5),
(2, '1975-09-17', 6),
(3, '2005-06-30', 7);

-- --------------------------------------------------------

--
-- Table structure for table `attendancereport`
--

CREATE TABLE `attendancereport` (
  `aid` int(20) NOT NULL,
  `sid` varchar(50) NOT NULL,
  `status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `attendancereport`
--

INSERT INTO `attendancereport` (`aid`, `sid`, `status`) VALUES
(3, 'ST1000010001', 'Absent'),
(3, 'ST1000010002', 'Present'),
(4, 'ST1000010003', 'Present'),
(4, 'ST1000010004', 'Present');

-- --------------------------------------------------------

--
-- Table structure for table `classroom`
--

CREATE TABLE `classroom` (
  `rid` varchar(50) NOT NULL,
  `title` varchar(50) NOT NULL,
  `location` varchar(50) NOT NULL,
  `capacity` int(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `classroom`
--

INSERT INTO `classroom` (`rid`, `title`, `location`, `capacity`) VALUES
('4-B', 'Associate', 'Block-D', 50),
('3-A', 'Finale', 'Block-A', 12),
('5-D', 'Continue', 'Block-B', 48);

-- --------------------------------------------------------
--
-- Table structure for table `exam`
--

CREATE TABLE `exam` (
  `id` int(11) NOT NULL,
  `subject` varchar(50) NOT NULL,
  `teacher` varchar(50) NOT NULL,
  `classroom` varchar(50) NOT NULL,
  `date` date NOT NULL,
  `stime` time NOT NULL,
  `etime` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `exam`
--

INSERT INTO `exam` (`id`, `subject`, `teacher`, `classroom`, `date`, `stime`, `etime`) VALUES
(1, 'SCM4251', 'TC1000020000', '4-B', '2020-05-26', '11:45:00', '12:45:00'),
(2, '', 'Andrew', '4-B', '2022-05-20', '00:00:00', '00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `examresult`
--

CREATE TABLE `examresult` (
  `exam` int(11) NOT NULL,
  `student` varchar(50) NOT NULL,
  `marks` int(10) NOT NULL,
  `grade` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `examresult`
--

INSERT INTO `examresult` (`exam`, `student`, `marks`, `grade`) VALUES
(1, 'Brittany', 44, 'C-'),
(1, 'ST1000010001', 55, 'C+'),
(1, 'ST1000010002', 77, 'A+'),
(2, 'Kiayada', 91, 'C+');

-- --------------------------------------------------------

--
-- Table structure for table `notice`
--

CREATE TABLE `notice` (
  `id` int(11) NOT NULL,
  `notice` varchar(1500) NOT NULL,
  `audience` varchar(100) NOT NULL,
  `date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `notice`
--

INSERT INTO `notice` (`id`, `notice`, `audience`, `date`) VALUES
(5, 'Class at 8am. ', 'student', '2022-05-30 10:52:24'),
(6, 'Dolores suscipit qui', 'Select audience', '2022-05-30 10:52:27');

-- --------------------------------------------------------
-- Table structure for table `schedule`
--

CREATE TABLE `schedule` (
  `id` int(11) NOT NULL,
  `subject` varchar(50) NOT NULL,
  `teacher` varchar(50) NOT NULL,
  `day` varchar(50) NOT NULL,
  `stime` time NOT NULL,
  `class` varchar(50) NOT NULL,
  `etime` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `schedule`
--

INSERT INTO `schedule` (`id`, `subject`, `teacher`, `day`, `stime`, `class`, `etime`) VALUES
(1, 'SCM4251', 'TC1000020000', 'Wendsday', '04:15:00', '4-B', '04:15:00'),
(2, 'SCM4251', 'TC1000020000', 'Thursday', '05:30:00', '4-B', '07:45:00'),
(3, 'Voluptatem Consequa', 'Andrew', 'Monday', '01:21:23', '4-B', '00:01:23'),
(4, 'Quas laudantium nem', 'TC1000020000', 'Thursday', '12:31:23', 'Aute in irure autem ', '00:01:23'),
(5, 'Sequi fugiat molliti', 'Andrew', 'Sunday', '00:00:00', 'Select Class Room', '00:00:00'),
(6, '', 'TC1000020000', 'Saturday', '00:00:00', 'Aute in irure autem ', '00:00:00'),
(7, 'Select Subject', 'Andrew', 'Monday', '00:00:00', 'Select Class Room', '00:00:00'),
(8, 'Quaerat illum nesci', 'Andrew', 'Wendsday', '00:00:00', 'Aute in irure autem ', '00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `sid` varchar(25) NOT NULL,
  `fname` varchar(50) NOT NULL,
  `lname` varchar(50) NOT NULL,
  `bday` date NOT NULL,
  `address` varchar(250) NOT NULL,
  `parent` int(10) NOT NULL,
   `gender` varchar(10) NOT NULL,
  `classroom` varchar(25) NOT NULL,
  `email` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`sid`, `fname`, `lname`, `bday`, `address`,`parent`,`gender`, `classroom`, `email`) VALUES
('0010', 'Omega', 'Chihana', '2003-02-23', 'Blantyre', 0, 'Female', 'Select Class Room', 'OmChihana@gmail.com'),
('0025', 'Brian', 'Banda', '2000-08-22', 'Lilongwe', 0, 'Male', 'Select Class Room', 'BBanda@gmail.com'),
('0040', 'Euphemia', 'Sulaiman', '1999-01-11', 'Blantyre', 0,'Female', '4-B', 'Euphemia11@gmail.com'),
('0055', 'Monace', 'Chiwaya', '2002-04-06', 'Blantyre', 0, 'Female', '4-B', 'Mnance@gmail.com'),
('0070', 'James', 'Thompson', '1999-05-31', 'Lilongwe', 0, 'Male', '4-B', 'Jamil@gmail.com'),
('0085', 'Allen', 'Kaluwa', '2000-10-17', 'Lilongwe', 0, 'Male', '4-B', 'AK@gmail.com'),
('0100', 'Zendi', 'Gwaza', '2001-09-23', 'Blantyre', 0, 'Male', 'Select Class Room', 'Anzunga@gmail.com'),
('0115', 'Marywanga', 'Ganda', '2004-06-18', 'Lilongwe', 0, 'Female', '4-B', 'MaryG@gmail.com'),
('0130', 'Sopani', 'Mchawe', '2001-10-26', 'Blantyre',  0, 'Male', '4-B', 'SopsMchawe@gmails'),
('0145', 'Towera', 'Munthali', '2000-07-19', 'Lilongwe', 0, 'Female', '4-B', 'Toweezy@gmail.com'),
('0165', 'Lusungu', 'Ngwira', '2000-05-17', 'Lilongwe', 0, 'Female', 'Select Class Room', 'Lusungwira@gmail.com'),
('0180', 'Tarisai', 'Imaan', '2002-02-18', 'Lilongwe', 0, 'Female', 'Select Class Room', 'Tarie@gmail.com'),
('0195', 'Britney', 'Mabulekesi', '2002-01-17', 'Blantyre', 0, 'Female', 'Select Class Room', 'BritsMabu@gmail.com'),
('0210', 'Elapo','Trigu', '2002-10-25', 'Blantyre', 0, 'Female', 'Select Class Room', 'ElapoTri@gmail.com'),
('0225', 'Sibu','Chatima', '2001-09-25', 'Blantyre', 0, 'Female', 'Select Class Room', 'SibChatima@gmail.com');
-- --------------------------------------------------------

--
-- Table structure for table `subject`
--

CREATE TABLE `subject` (
  `sid` varchar(50) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `subject`
--

INSERT INTO `subject` (`sid`, `title`, `description`) VALUES
('SCM4351', 'Chemistry', 'Detailed Chemistry '),
('COMP1074 ', 'Mathematics', 'Advanced Calculas');


-- --------------------------------------------------------

--
-- Table structure for table `teacher`
--

CREATE TABLE `teacher` (
  `tid` varchar(50) NOT NULL,
  `fname` varchar(50) NOT NULL,
  `lname` varchar(50) NOT NULL,
  `address` varchar(50) NOT NULL,
  `contact` varchar(50) NOT NULL,
  `bday` date NOT NULL,
  `skill` varchar(500) NOT NULL,
  `gender` varchar(25) NOT NULL,
  `email` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `teacher`
--

INSERT INTO `teacher` (`tid`, `fname`, `lname`, `address`, `contact`, `bday`, `skill`, `gender`, `email`) VALUES
('Lec01', 'Lawrence', 'Banda', 'Blantyre', '0999586945', '2022-05-19', 'Ut voluptatem dolor', 'Female', 'hina@mailinator.com'),
('Lec02', 'Raphael', 'Phiri', 'Zomba', '0948493849', '1978-09-27', 'Rerum dolor et nulla', 'Male', 'gojewili@mailinator.com'),
('Lec03', 'Nimal ', 'Ziwone', 'Kasungu', '0893467940', '2022-05-21', 'Science\r\nMathematics\r\nHistory', 'Male', 'tea@tea.tea');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `role` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`role`, `email`, `password`) VALUES
('Student', 'student@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055'),
('Teacher', 'teacher@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`aid`);

--
-- Indexes for table `attendancereport`
--
ALTER TABLE `attendancereport`
  ADD PRIMARY KEY (`aid`,`sid`);

--
-- Indexes for table `classroom`
--
ALTER TABLE `classroom`
  ADD PRIMARY KEY (`rid`);

--
-- Indexes for table `exam`
--
ALTER TABLE `exam`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `examresult`
--
ALTER TABLE `examresult`
  ADD PRIMARY KEY (`exam`,`student`);

--
-- Indexes for table `notice`
--
ALTER TABLE `notice`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `parent`
--

--
-- Indexes for table `schedule`
--
ALTER TABLE `schedule`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`sid`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `subject`
--
ALTER TABLE `subject`
  ADD PRIMARY KEY (`sid`);

--
-- Indexes for table `teacher`
--
ALTER TABLE `teacher`
  ADD PRIMARY KEY (`tid`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `aid` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;
--
-- AUTO_INCREMENT for table `exam`
--
ALTER TABLE `exam`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
--
-- AUTO_INCREMENT for table `notice`
--
ALTER TABLE `notice`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

ALTER TABLE `schedule`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
