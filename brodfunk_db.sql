-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 11, 2026 at 03:39 AM
-- Server version: 10.11.14-MariaDB-0ubuntu0.24.04.1
-- PHP Version: 8.3.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `brodfunk_db`
--
CREATE DATABASE IF NOT EXISTS `brodfunk_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `brodfunk_db`;

-- --------------------------------------------------------

--
-- Table structure for table `CLUB`
--

DROP TABLE IF EXISTS `CLUB`;
CREATE TABLE `CLUB` (
  `CLUB_ID` int(11) NOT NULL,
  `CLUB_NAME` varchar(30) NOT NULL,
  `CLUB_LEAGUE_ID` smallint(6) NOT NULL
) ;

--
-- Dumping data for table `CLUB`
--

INSERT INTO `CLUB` (`CLUB_ID`, `CLUB_NAME`, `CLUB_LEAGUE_ID`) VALUES
(1, 'Bayern Munich', 1),
(2, 'Real Madrid', 2),
(3, 'Inter Miami', 7),
(4, 'Tottenham', 3),
(5, 'Liverpool', 3),
(6, 'Barcelona', 2),
(7, 'Leicester City', 5),
(8, 'Inter Milan', 4);

-- --------------------------------------------------------

--
-- Table structure for table `COUNTRY`
--

DROP TABLE IF EXISTS `COUNTRY`;
CREATE TABLE `COUNTRY` (
  `COUNTRY_ID` smallint(6) NOT NULL,
  `COUNTRY_NAME` varchar(30) NOT NULL,
  `COUNTRY_FIFA_RANK` smallint(6) NOT NULL,
  `COUNTRY_COMP` varchar(30) NOT NULL,
  `COUNTRY_GROUP` char(1) NOT NULL,
  `COUNTRY_MANAGER_LAST` varchar(30) NOT NULL,
  `COUNTRY_MANAGER_FIRST` varchar(30) NOT NULL
) ;

--
-- Dumping data for table `COUNTRY`
--

INSERT INTO `COUNTRY` (`COUNTRY_ID`, `COUNTRY_NAME`, `COUNTRY_FIFA_RANK`, `COUNTRY_COMP`, `COUNTRY_GROUP`, `COUNTRY_MANAGER_LAST`, `COUNTRY_MANAGER_FIRST`) VALUES
(2, 'Argentina', 1, 'CONMEBOL Qualifiers', 'J', 'Scaloni', 'Lionel'),
(5, 'England', 4, 'UEFA Qualifiers', 'L', 'Tuchel', 'Thomas'),
(12, 'Netherlands', 8, 'UEFA Qualifiers', 'F', 'Koeman', 'Ronald'),
(18, 'Spain', 2, 'UEFA Qualifiers', 'H', 'de la Fuente', 'Luis'),
(19, 'Sweden', 38, 'UEFA Play-offs', 'F', 'Potter', 'Graham'),
(21, 'Croatia', 11, 'UEFA Qualifiers', 'L', 'Dalic', 'Zlatko'),
(22, 'Ghana', 73, 'CAF Qualifiers', 'L', 'Queiroz', 'Carlos'),
(23, 'Algeria', 28, 'CAF Qualifiers', 'J', 'Petkovic', 'Vladimir'),
(24, 'Austria', 24, 'UEFA Qualifiers', 'J', 'Rangnick', 'Ralf'),
(25, 'Tunisia', 45, 'CAF Qualifiers', 'F', 'Lamouchi', 'Sabri');

-- --------------------------------------------------------

--
-- Table structure for table `GOAL`
--

DROP TABLE IF EXISTS `GOAL`;
CREATE TABLE `GOAL` (
  `GOAL_ID` smallint(6) NOT NULL,
  `MATCH_ID` smallint(6) NOT NULL,
  `GOAL_BODY_PART` varchar(30) NOT NULL,
  `GOAL_SCORING_PLAYER_ID` int(11) NOT NULL,
  `GOAL_ASSISTING_PLAYER_ID` int(11) DEFAULT NULL
) ;

--
-- Dumping data for table `GOAL`
--

INSERT INTO `GOAL` (`GOAL_ID`, `MATCH_ID`, `GOAL_BODY_PART`, `GOAL_SCORING_PLAYER_ID`, `GOAL_ASSISTING_PLAYER_ID`) VALUES
(1, 1, 'Right foot (penalty)', 1, NULL),
(2, 1, 'Header', 1, NULL),
(3, 1, 'Not recorded', 2, NULL),
(4, 19, 'Not recorded', 37, NULL),
(5, 19, 'Not recorded', 37, NULL),
(6, 19, 'Not recorded', 37, NULL),
(7, 20, 'Not recorded', 37, NULL),
(8, 20, 'Not recorded', 37, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `INJURY`
--

DROP TABLE IF EXISTS `INJURY`;
CREATE TABLE `INJURY` (
  `INJURY_ID` int(11) NOT NULL,
  `PLAYER_ID` int(11) NOT NULL,
  `MATCH_ID` smallint(6) NOT NULL,
  `INJURY_TYPE` varchar(30) NOT NULL,
  `INJURY_MATCHES_MISSED` tinyint(4) NOT NULL
) ;

--
-- Dumping data for table `INJURY`
--

INSERT INTO `INJURY` (`INJURY_ID`, `PLAYER_ID`, `MATCH_ID`, `INJURY_TYPE`, `INJURY_MATCHES_MISSED`) VALUES
(1, 2, 2, 'Hamstring strain', 1),
(2, 37, 20, 'Calf tightness', 0);

-- --------------------------------------------------------

--
-- Table structure for table `LEAGUE`
--

DROP TABLE IF EXISTS `LEAGUE`;
CREATE TABLE `LEAGUE` (
  `LEAGUE_ID` smallint(6) NOT NULL,
  `LEAGUE_NAME` varchar(30) NOT NULL,
  `LEAGUE_LOCATION` varchar(30) NOT NULL,
  `LEAGUE_TIER` tinyint(4) NOT NULL,
  `LEAGUE_UEFA_COEF` decimal(6,3) NOT NULL,
  `LEAGUE_CLUBS_IN_UCL` tinyint(4) NOT NULL
) ;

--
-- Dumping data for table `LEAGUE`
--

INSERT INTO `LEAGUE` (`LEAGUE_ID`, `LEAGUE_NAME`, `LEAGUE_LOCATION`, `LEAGUE_TIER`, `LEAGUE_UEFA_COEF`, `LEAGUE_CLUBS_IN_UCL`) VALUES
(1, 'Bundesliga', 'Germany', 1, 84.973, 4),
(2, 'La Liga', 'Spain', 1, 86.493, 5),
(3, 'Premier League', 'England', 1, 107.685, 6),
(4, 'Serie A', 'Italy', 1, 93.446, 4),
(5, 'Championship', 'England', 2, 0.000, 0),
(7, 'Major League Soccer', 'United States', 1, 0.000, 0);

-- --------------------------------------------------------

--
-- Table structure for table `MATCH`
--

DROP TABLE IF EXISTS `MATCH`;
CREATE TABLE `MATCH` (
  `MATCH_ID` smallint(6) NOT NULL,
  `STADIUM_ID` smallint(6) NOT NULL,
  `MATCH_TEAM_ONE_ID` smallint(6) NOT NULL,
  `MATCH_TEAM_TWO_ID` smallint(6) NOT NULL,
  `MATCH_TIME` datetime NOT NULL,
  `MATCH_WEATHER` varchar(20) NOT NULL,
  `MATCH_ROUND` varchar(20) NOT NULL,
  `REFEREE_ID` smallint(6) NOT NULL
) ;

--
-- Dumping data for table `MATCH`
--

INSERT INTO `MATCH` (`MATCH_ID`, `STADIUM_ID`, `MATCH_TEAM_ONE_ID`, `MATCH_TEAM_TWO_ID`, `MATCH_TIME`, `MATCH_WEATHER`, `MATCH_ROUND`, `REFEREE_ID`) VALUES
(1, 1, 5, 21, '2026-06-17 15:00:00', 'Hot, 33C', 'Group L', 1),
(2, 2, 5, 22, '2026-06-23 16:00:00', 'Rain', 'Group L', 2),
(19, 3, 2, 23, '2026-06-16 20:00:00', 'Not reported', 'Group J', 3),
(20, 1, 2, 24, '2026-06-22 12:00:00', 'Not reported', 'Group J', 4),
(22, 4, 19, 25, '2026-06-14 20:00:00', 'Not reported', 'Group F', 5),
(61, 5, 18, 2, '2026-07-19 15:00:00', 'Not reported', 'Final', 6);

-- --------------------------------------------------------

--
-- Stand-in structure for view `MATCH_DETAILS`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `MATCH_DETAILS`;
CREATE TABLE `MATCH_DETAILS` (
`MATCH_ID` smallint(6)
,`MATCH_ROUND` varchar(20)
,`MATCH_TIME` datetime
,`TEAM_ONE` varchar(30)
,`TEAM_TWO` varchar(30)
,`STADIUM_NAME` varchar(30)
,`STADIUM_CITY` varchar(20)
,`STADIUM_COUNTRY` varchar(20)
,`REFEREE_NAME` varchar(61)
,`MATCH_WEATHER` varchar(20)
);

-- --------------------------------------------------------

--
-- Table structure for table `PLAYER`
--

DROP TABLE IF EXISTS `PLAYER`;
CREATE TABLE `PLAYER` (
  `PLAYER_ID` int(11) NOT NULL,
  `COUNTRY_ID` smallint(6) NOT NULL,
  `PLAYER_DOB` date NOT NULL,
  `PLAYER_FIRST` varchar(30) NOT NULL,
  `PLAYER_LAST` varchar(30) NOT NULL,
  `PLAYER_SHIRT_NUM` tinyint(4) NOT NULL,
  `PLAYER_PREFERRED_FOOT` char(1) NOT NULL,
  `PLAYER_HEIGHT` decimal(4,1) NOT NULL,
  `PLAYER_TRANSFER_VALUE` int(11) DEFAULT NULL,
  `CLUB_ID` int(11) DEFAULT NULL,
  `PLAYER_POSITION` char(2) NOT NULL
) ;

--
-- Dumping data for table `PLAYER`
--

INSERT INTO `PLAYER` (`PLAYER_ID`, `COUNTRY_ID`, `PLAYER_DOB`, `PLAYER_FIRST`, `PLAYER_LAST`, `PLAYER_SHIRT_NUM`, `PLAYER_PREFERRED_FOOT`, `PLAYER_HEIGHT`, `PLAYER_TRANSFER_VALUE`, `CLUB_ID`, `PLAYER_POSITION`) VALUES
(1, 5, '1993-07-28', 'Harry', 'Kane', 9, 'R', 188.0, 60000000, 1, 'FW'),
(2, 5, '2003-06-29', 'Jude', 'Bellingham', 10, 'R', 186.0, 160000000, 2, 'MF'),
(8, 12, '2001-04-19', 'Micky', 'van de Ven', 15, 'L', 193.0, 60000000, 4, 'DF'),
(37, 2, '1987-06-24', 'Lionel', 'Messi', 10, 'L', 170.0, 15000000, 3, 'FW'),
(328, 12, '1999-05-07', 'Cody', 'Gakpo', 11, 'R', 193.0, 60000000, 5, 'FW'),
(672, 19, '2006-02-02', 'Lucas', 'Bergvall', 7, 'R', 187.0, 35000000, 4, 'MF'),
(954, 18, '1999-09-13', 'Pedro', 'Porro', 12, 'R', 173.0, 45000000, 4, 'DF');

-- --------------------------------------------------------

--
-- Stand-in structure for view `PLAYER_INFO`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `PLAYER_INFO`;
CREATE TABLE `PLAYER_INFO` (
`PLAYER_ID` int(11)
,`PLAYER_NAME` varchar(61)
,`PLAYER_POSITION` char(2)
,`PLAYER_SHIRT_NUM` tinyint(4)
,`PLAYER_DOB` date
,`PLAYER_HEIGHT` decimal(4,1)
,`PLAYER_PREFERRED_FOOT` char(1)
,`PLAYER_TRANSFER_VALUE` int(11)
,`COUNTRY_NAME` varchar(30)
,`COUNTRY_GROUP` char(1)
,`CLUB_NAME` varchar(30)
,`LEAGUE_NAME` varchar(30)
);

-- --------------------------------------------------------

--
-- Table structure for table `PLAYER_STATS`
--

DROP TABLE IF EXISTS `PLAYER_STATS`;
CREATE TABLE `PLAYER_STATS` (
  `PLAYER_ID` int(11) NOT NULL,
  `MATCH_ID` smallint(6) NOT NULL,
  `PLAYER_STATS_GOALS` tinyint(4) NOT NULL,
  `PLAYER_STATS_ASSISTS` tinyint(4) NOT NULL DEFAULT 0,
  `PLAYER_STATS_DISTANCE_COVERED` decimal(4,2) NOT NULL,
  `PLAYER_STATS_PASSES` smallint(6) NOT NULL,
  `PLAYER_STATS_DEFENSIVE_ACTIONS` tinyint(4) NOT NULL,
  `PLAYER_STATS_DRIBBLES_COMP` tinyint(4) NOT NULL,
  `PLAYER_STATS_DRIBBLES_ATT` tinyint(4) NOT NULL,
  `PLAYER_STATS_SHOTS` tinyint(4) NOT NULL,
  `PLAYER_STATS_SHOTS_ON_TARGET` tinyint(4) NOT NULL,
  `PLAYER_STATS_SAVES` tinyint(4) NOT NULL,
  `PLAYER_STATS_STARTED` tinyint(1) NOT NULL,
  `PLAYER_STATS_MINUTES_PLAYED` smallint(6) NOT NULL
) ;

--
-- Dumping data for table `PLAYER_STATS`
--

INSERT INTO `PLAYER_STATS` (`PLAYER_ID`, `MATCH_ID`, `PLAYER_STATS_GOALS`, `PLAYER_STATS_ASSISTS`, `PLAYER_STATS_DISTANCE_COVERED`, `PLAYER_STATS_PASSES`, `PLAYER_STATS_DEFENSIVE_ACTIONS`, `PLAYER_STATS_DRIBBLES_COMP`, `PLAYER_STATS_DRIBBLES_ATT`, `PLAYER_STATS_SHOTS`, `PLAYER_STATS_SHOTS_ON_TARGET`, `PLAYER_STATS_SAVES`, `PLAYER_STATS_STARTED`, `PLAYER_STATS_MINUTES_PLAYED`) VALUES
(1, 1, 2, 0, 9.80, 28, 2, 1, 2, 3, 2, 0, 1, 90),
(1, 2, 3, 0, 6.90, 20, 1, 0, 1, 3, 3, 0, 1, 62),
(2, 1, 0, 1, 11.20, 52, 6, 3, 5, 0, 0, 0, 1, 90),
(2, 2, 0, 0, 6.40, 30, 3, 2, 3, 3, 1, 0, 1, 51),
(37, 19, 3, 0, 6.80, 38, 1, 4, 8, 7, 4, 0, 1, 71),
(37, 20, 0, 2, 5.70, 30, 1, 2, 4, 2, 2, 0, 1, 60),
(37, 61, 0, 0, 7.90, 40, 1, 2, 5, 2, 0, 0, 1, 90),
(328, 2, 2, 1, 9.60, 30, 2, 3, 6, 5, 4, 0, 1, 89),
(672, 22, 0, 0, 4.10, 18, 3, 1, 2, 0, 0, 0, 0, 34),
(954, 61, 0, 1, 3.90, 22, 3, 0, 1, 1, 0, 0, 0, 31);

--
-- Triggers `PLAYER_STATS`
--
DROP TRIGGER IF EXISTS `TRG_CAP_MINUTES`;
DELIMITER $$
CREATE TRIGGER `TRG_CAP_MINUTES` BEFORE INSERT ON `PLAYER_STATS` FOR EACH ROW SET NEW.PLAYER_STATS_MINUTES_PLAYED = LEAST(NEW.PLAYER_STATS_MINUTES_PLAYED, 120)
$$
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `REFEREE`
--

DROP TABLE IF EXISTS `REFEREE`;
CREATE TABLE `REFEREE` (
  `REFEREE_ID` smallint(6) NOT NULL,
  `REF_FIRST` varchar(30) NOT NULL,
  `REF_LAST` varchar(30) NOT NULL,
  `REF_HOME_COUNTRY` varchar(30) NOT NULL,
  `REF_DOB` date NOT NULL
) ;

--
-- Dumping data for table `REFEREE`
--

INSERT INTO `REFEREE` (`REFEREE_ID`, `REF_FIRST`, `REF_LAST`, `REF_HOME_COUNTRY`, `REF_DOB`) VALUES
(1, 'Clement', 'Turpin', 'France', '1982-05-16'),
(2, 'Said', 'Martinez', 'Honduras', '1991-08-07'),
(3, 'Szymon', 'Marciniak', 'Poland', '1981-01-07'),
(4, 'Amin', 'Omar', 'Egypt', '1985-09-25'),
(5, 'Yael', 'Falcon Perez', 'Argentina', '1988-12-15'),
(6, 'Slavko', 'Vincic', 'Slovenia', '1979-11-25');

-- --------------------------------------------------------

--
-- Table structure for table `STADIUM`
--

DROP TABLE IF EXISTS `STADIUM`;
CREATE TABLE `STADIUM` (
  `STADIUM_ID` smallint(6) NOT NULL,
  `STADIUM_CITY` varchar(20) NOT NULL,
  `STADIUM_CAPACITY` int(11) NOT NULL,
  `STADIUM_NAME` varchar(30) NOT NULL,
  `STADIUM_COUNTRY` varchar(20) NOT NULL
) ;

--
-- Dumping data for table `STADIUM`
--

INSERT INTO `STADIUM` (`STADIUM_ID`, `STADIUM_CITY`, `STADIUM_CAPACITY`, `STADIUM_NAME`, `STADIUM_COUNTRY`) VALUES
(1, 'Arlington', 80000, 'AT&T Stadium', 'United States'),
(2, 'Foxborough', 65878, 'Gillette Stadium', 'United States'),
(3, 'Kansas City', 76416, 'Arrowhead Stadium', 'United States'),
(4, 'Guadalupe', 53500, 'Estadio BBVA', 'Mexico'),
(5, 'East Rutherford', 82500, 'MetLife Stadium', 'United States');

-- --------------------------------------------------------

--
-- Table structure for table `TEAM_STATS`
--

DROP TABLE IF EXISTS `TEAM_STATS`;
CREATE TABLE `TEAM_STATS` (
  `COUNTRY_ID` smallint(6) NOT NULL,
  `MATCH_ID` smallint(6) NOT NULL,
  `TEAM_STATS_POSSESSION` tinyint(4) NOT NULL,
  `TEAM_STATS_CORNERS` smallint(6) NOT NULL,
  `TEAM_STATS_PASSES_IN_FINAL_THIRD` smallint(6) NOT NULL
) ;

--
-- Dumping data for table `TEAM_STATS`
--

INSERT INTO `TEAM_STATS` (`COUNTRY_ID`, `MATCH_ID`, `TEAM_STATS_POSSESSION`, `TEAM_STATS_CORNERS`, `TEAM_STATS_PASSES_IN_FINAL_THIRD`) VALUES
(2, 19, 48, 2, 60),
(2, 20, 54, 1, 80),
(2, 61, 35, 4, 45),
(5, 1, 52, 8, 95),
(5, 2, 79, 9, 150),
(18, 61, 65, 9, 170),
(19, 22, 49, 4, 50),
(21, 1, 48, 2, 70),
(22, 2, 21, 2, 25),
(23, 19, 52, 2, 75),
(24, 20, 46, 3, 55),
(25, 22, 51, 2, 55);

-- --------------------------------------------------------

--
-- Structure for view `MATCH_DETAILS`
--
DROP TABLE IF EXISTS `MATCH_DETAILS`;

DROP VIEW IF EXISTS `MATCH_DETAILS`;
CREATE ALGORITHM=UNDEFINED DEFINER=`brodfunk`@`localhost` SQL SECURITY DEFINER VIEW `MATCH_DETAILS`  AS SELECT `M`.`MATCH_ID` AS `MATCH_ID`, `M`.`MATCH_ROUND` AS `MATCH_ROUND`, `M`.`MATCH_TIME` AS `MATCH_TIME`, `T1`.`COUNTRY_NAME` AS `TEAM_ONE`, `T2`.`COUNTRY_NAME` AS `TEAM_TWO`, `S`.`STADIUM_NAME` AS `STADIUM_NAME`, `S`.`STADIUM_CITY` AS `STADIUM_CITY`, `S`.`STADIUM_COUNTRY` AS `STADIUM_COUNTRY`, concat(`R`.`REF_FIRST`,' ',`R`.`REF_LAST`) AS `REFEREE_NAME`, `M`.`MATCH_WEATHER` AS `MATCH_WEATHER` FROM ((((`MATCH` `M` join `COUNTRY` `T1` on(`M`.`MATCH_TEAM_ONE_ID` = `T1`.`COUNTRY_ID`)) join `COUNTRY` `T2` on(`M`.`MATCH_TEAM_TWO_ID` = `T2`.`COUNTRY_ID`)) join `STADIUM` `S` on(`M`.`STADIUM_ID` = `S`.`STADIUM_ID`)) join `REFEREE` `R` on(`M`.`REFEREE_ID` = `R`.`REFEREE_ID`)) ;

-- --------------------------------------------------------

--
-- Structure for view `PLAYER_INFO`
--
DROP TABLE IF EXISTS `PLAYER_INFO`;

DROP VIEW IF EXISTS `PLAYER_INFO`;
CREATE ALGORITHM=UNDEFINED DEFINER=`brodfunk`@`localhost` SQL SECURITY DEFINER VIEW `PLAYER_INFO`  AS SELECT `P`.`PLAYER_ID` AS `PLAYER_ID`, concat(`P`.`PLAYER_FIRST`,' ',`P`.`PLAYER_LAST`) AS `PLAYER_NAME`, `P`.`PLAYER_POSITION` AS `PLAYER_POSITION`, `P`.`PLAYER_SHIRT_NUM` AS `PLAYER_SHIRT_NUM`, `P`.`PLAYER_DOB` AS `PLAYER_DOB`, `P`.`PLAYER_HEIGHT` AS `PLAYER_HEIGHT`, `P`.`PLAYER_PREFERRED_FOOT` AS `PLAYER_PREFERRED_FOOT`, `P`.`PLAYER_TRANSFER_VALUE` AS `PLAYER_TRANSFER_VALUE`, `CO`.`COUNTRY_NAME` AS `COUNTRY_NAME`, `CO`.`COUNTRY_GROUP` AS `COUNTRY_GROUP`, `CL`.`CLUB_NAME` AS `CLUB_NAME`, `L`.`LEAGUE_NAME` AS `LEAGUE_NAME` FROM (((`PLAYER` `P` join `COUNTRY` `CO` on(`P`.`COUNTRY_ID` = `CO`.`COUNTRY_ID`)) left join `CLUB` `CL` on(`P`.`CLUB_ID` = `CL`.`CLUB_ID`)) left join `LEAGUE` `L` on(`CL`.`CLUB_LEAGUE_ID` = `L`.`LEAGUE_ID`)) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `CLUB`
--
ALTER TABLE `CLUB`
  ADD PRIMARY KEY (`CLUB_ID`),
  ADD KEY `FK_CLUB_LEAGUE` (`CLUB_LEAGUE_ID`);

--
-- Indexes for table `COUNTRY`
--
ALTER TABLE `COUNTRY`
  ADD PRIMARY KEY (`COUNTRY_ID`);

--
-- Indexes for table `GOAL`
--
ALTER TABLE `GOAL`
  ADD PRIMARY KEY (`GOAL_ID`),
  ADD KEY `FK_GOAL_MATCH` (`MATCH_ID`),
  ADD KEY `FK_GOAL_SCORER` (`GOAL_SCORING_PLAYER_ID`),
  ADD KEY `FK_GOAL_ASSISTER` (`GOAL_ASSISTING_PLAYER_ID`);

--
-- Indexes for table `INJURY`
--
ALTER TABLE `INJURY`
  ADD PRIMARY KEY (`INJURY_ID`),
  ADD KEY `FK_INJURY_PLAYER` (`PLAYER_ID`),
  ADD KEY `FK_INJURY_MATCH` (`MATCH_ID`);

--
-- Indexes for table `LEAGUE`
--
ALTER TABLE `LEAGUE`
  ADD PRIMARY KEY (`LEAGUE_ID`);

--
-- Indexes for table `MATCH`
--
ALTER TABLE `MATCH`
  ADD PRIMARY KEY (`MATCH_ID`),
  ADD KEY `FK_MATCH_STADIUM` (`STADIUM_ID`),
  ADD KEY `FK_MATCH_TEAM_ONE` (`MATCH_TEAM_ONE_ID`),
  ADD KEY `FK_MATCH_TEAM_TWO` (`MATCH_TEAM_TWO_ID`),
  ADD KEY `FK_MATCH_REFEREE` (`REFEREE_ID`);

--
-- Indexes for table `PLAYER`
--
ALTER TABLE `PLAYER`
  ADD PRIMARY KEY (`PLAYER_ID`),
  ADD KEY `FK_PLAYER_COUNTRY` (`COUNTRY_ID`),
  ADD KEY `FK_PLAYER_CLUB` (`CLUB_ID`);

--
-- Indexes for table `PLAYER_STATS`
--
ALTER TABLE `PLAYER_STATS`
  ADD PRIMARY KEY (`PLAYER_ID`,`MATCH_ID`),
  ADD KEY `FK_PSTATS_MATCH` (`MATCH_ID`);

--
-- Indexes for table `REFEREE`
--
ALTER TABLE `REFEREE`
  ADD PRIMARY KEY (`REFEREE_ID`);

--
-- Indexes for table `STADIUM`
--
ALTER TABLE `STADIUM`
  ADD PRIMARY KEY (`STADIUM_ID`);

--
-- Indexes for table `TEAM_STATS`
--
ALTER TABLE `TEAM_STATS`
  ADD PRIMARY KEY (`COUNTRY_ID`,`MATCH_ID`),
  ADD KEY `FK_TSTATS_MATCH` (`MATCH_ID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `CLUB`
--
ALTER TABLE `CLUB`
  ADD CONSTRAINT `FK_CLUB_LEAGUE` FOREIGN KEY (`CLUB_LEAGUE_ID`) REFERENCES `LEAGUE` (`LEAGUE_ID`);

--
-- Constraints for table `GOAL`
--
ALTER TABLE `GOAL`
  ADD CONSTRAINT `FK_GOAL_ASSISTER` FOREIGN KEY (`GOAL_ASSISTING_PLAYER_ID`) REFERENCES `PLAYER` (`PLAYER_ID`),
  ADD CONSTRAINT `FK_GOAL_MATCH` FOREIGN KEY (`MATCH_ID`) REFERENCES `MATCH` (`MATCH_ID`),
  ADD CONSTRAINT `FK_GOAL_SCORER` FOREIGN KEY (`GOAL_SCORING_PLAYER_ID`) REFERENCES `PLAYER` (`PLAYER_ID`);

--
-- Constraints for table `INJURY`
--
ALTER TABLE `INJURY`
  ADD CONSTRAINT `FK_INJURY_MATCH` FOREIGN KEY (`MATCH_ID`) REFERENCES `MATCH` (`MATCH_ID`),
  ADD CONSTRAINT `FK_INJURY_PLAYER` FOREIGN KEY (`PLAYER_ID`) REFERENCES `PLAYER` (`PLAYER_ID`);

--
-- Constraints for table `MATCH`
--
ALTER TABLE `MATCH`
  ADD CONSTRAINT `FK_MATCH_REFEREE` FOREIGN KEY (`REFEREE_ID`) REFERENCES `REFEREE` (`REFEREE_ID`),
  ADD CONSTRAINT `FK_MATCH_STADIUM` FOREIGN KEY (`STADIUM_ID`) REFERENCES `STADIUM` (`STADIUM_ID`),
  ADD CONSTRAINT `FK_MATCH_TEAM_ONE` FOREIGN KEY (`MATCH_TEAM_ONE_ID`) REFERENCES `COUNTRY` (`COUNTRY_ID`),
  ADD CONSTRAINT `FK_MATCH_TEAM_TWO` FOREIGN KEY (`MATCH_TEAM_TWO_ID`) REFERENCES `COUNTRY` (`COUNTRY_ID`);

--
-- Constraints for table `PLAYER`
--
ALTER TABLE `PLAYER`
  ADD CONSTRAINT `FK_PLAYER_CLUB` FOREIGN KEY (`CLUB_ID`) REFERENCES `CLUB` (`CLUB_ID`),
  ADD CONSTRAINT `FK_PLAYER_COUNTRY` FOREIGN KEY (`COUNTRY_ID`) REFERENCES `COUNTRY` (`COUNTRY_ID`);

--
-- Constraints for table `PLAYER_STATS`
--
ALTER TABLE `PLAYER_STATS`
  ADD CONSTRAINT `FK_PSTATS_MATCH` FOREIGN KEY (`MATCH_ID`) REFERENCES `MATCH` (`MATCH_ID`),
  ADD CONSTRAINT `FK_PSTATS_PLAYER` FOREIGN KEY (`PLAYER_ID`) REFERENCES `PLAYER` (`PLAYER_ID`);

--
-- Constraints for table `TEAM_STATS`
--
ALTER TABLE `TEAM_STATS`
  ADD CONSTRAINT `FK_TSTATS_COUNTRY` FOREIGN KEY (`COUNTRY_ID`) REFERENCES `COUNTRY` (`COUNTRY_ID`),
  ADD CONSTRAINT `FK_TSTATS_MATCH` FOREIGN KEY (`MATCH_ID`) REFERENCES `MATCH` (`MATCH_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
