-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: student_grading
-- ------------------------------------------------------
-- Server version	8.0.44

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `attendance`
--

DROP TABLE IF EXISTS `attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendance` (
  `Attendance_Id` varchar(10) NOT NULL,
  `Student_Id` varchar(10) DEFAULT NULL,
  `Date` date DEFAULT NULL,
  `Status` varchar(10) DEFAULT NULL,
  `Remarks` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Attendance_Id`),
  KEY `Student_Id` (`Student_Id`),
  CONSTRAINT `attendance_ibfk_1` FOREIGN KEY (`Student_Id`) REFERENCES `students` (`Student_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance`
--

LOCK TABLES `attendance` WRITE;
/*!40000 ALTER TABLE `attendance` DISABLE KEYS */;
INSERT INTO `attendance` VALUES ('A001','ST101','2026-05-20','Present','On time'),('A002','ST102','2026-05-20','Absent','Sick leave'),('A003','ST103','2026-05-20','Present','On time'),('A004','ST104','2026-05-20','Present','Late'),('A005','ST105','2026-05-20','Absent','Family leave');
/*!40000 ALTER TABLE `attendance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `classes`
--

DROP TABLE IF EXISTS `classes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `classes` (
  `Class_Id` varchar(10) NOT NULL,
  `Class_name` varchar(20) DEFAULT NULL,
  `Teacher_Id` varchar(10) DEFAULT NULL,
  `Room_no` varchar(10) DEFAULT NULL,
  `Strength` int DEFAULT NULL,
  PRIMARY KEY (`Class_Id`),
  KEY `Teacher_Id` (`Teacher_Id`),
  CONSTRAINT `classes_ibfk_1` FOREIGN KEY (`Teacher_Id`) REFERENCES `teachers` (`Teacher_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `classes`
--

LOCK TABLES `classes` WRITE;
/*!40000 ALTER TABLE `classes` DISABLE KEYS */;
INSERT INTO `classes` VALUES ('C001','10-A','T001','R101',40),('C002','10-B','T002','R102',38),('C003','11-C','T003','R103',35),('C004','12-A','T004','R104',42),('C005','12-B','T005','R105',37);
/*!40000 ALTER TABLE `classes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grades`
--

DROP TABLE IF EXISTS `grades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grades` (
  `Grade_Id` varchar(10) NOT NULL,
  `Student_Id` varchar(10) DEFAULT NULL,
  `Subject_Id` varchar(10) DEFAULT NULL,
  `Marks` int DEFAULT NULL,
  `Grade` varchar(5) DEFAULT NULL,
  `Exam_type` varchar(20) DEFAULT NULL,
  `Exam_date` date DEFAULT NULL,
  PRIMARY KEY (`Grade_Id`),
  KEY `Student_Id` (`Student_Id`),
  KEY `Subject_Id` (`Subject_Id`),
  CONSTRAINT `grades_ibfk_1` FOREIGN KEY (`Student_Id`) REFERENCES `students` (`Student_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `grades_ibfk_2` FOREIGN KEY (`Subject_Id`) REFERENCES `subjects` (`Subject_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grades`
--

LOCK TABLES `grades` WRITE;
/*!40000 ALTER TABLE `grades` DISABLE KEYS */;
INSERT INTO `grades` VALUES ('G001','ST101','SUB01',95,'A','Midterm','2026-03-15'),('G002','ST102','SUB01',88,'B+','Midterm','2026-03-15'),('G003','ST103','SUB02',72,'B','Midterm','2026-03-16'),('G004','ST104','SUB03',45,'C','Midterm','2026-03-16'),('G005','ST105','SUB01',60,'C+','Midterm','2026-03-15');
/*!40000 ALTER TABLE `grades` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `students` (
  `Student_Id` varchar(10) NOT NULL,
  `Student_name` varchar(100) NOT NULL,
  `Gender` char(1) DEFAULT NULL,
  `DOB` date DEFAULT NULL,
  `Class` int DEFAULT NULL,
  `Section` char(1) DEFAULT NULL,
  `Admission_date` date DEFAULT NULL,
  `Parent_name` varchar(100) DEFAULT NULL,
  `Contact_no` varchar(15) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Student_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES ('ST101','Rahul Mehta','M','2009-05-12',10,'A','2021-06-15','Sunil Mehta','9876543210','45 MG Road, Vizag'),('ST102','Priya Singh','F','2009-09-23',10,'B','2021-06-15','Anjali Singh','9123456789','12 RK Colony, Vizag'),('ST103','Arjun Reddy','M','2008-11-02',11,'C','2020-07-01','Kiran Reddy','9988776655','78 Beach Road, Vizag'),('ST104','Sneha Sharma','F','2007-03-18',12,'A','2019-06-20','Manoj Sharma','9876501234','34 Green Park, Vizag'),('ST105','Vikram Das','M','2009-01-25',10,'C','2021-06-15','Rajesh Das','9123409876','56 Lotus Colony, Vizag');
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subjects`
--

DROP TABLE IF EXISTS `subjects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subjects` (
  `Subject_Id` varchar(10) NOT NULL,
  `Subject_name` varchar(100) NOT NULL,
  `Credits` int DEFAULT NULL,
  `Subject_type` varchar(20) DEFAULT NULL,
  `Max_marks` int DEFAULT NULL,
  PRIMARY KEY (`Subject_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subjects`
--

LOCK TABLES `subjects` WRITE;
/*!40000 ALTER TABLE `subjects` DISABLE KEYS */;
INSERT INTO `subjects` VALUES ('SUB01','Mathematics',4,'Core',100),('SUB02','Science',3,'Core',100),('SUB03','English',2,'Elective',50),('SUB04','History',3,'Core',100),('SUB05','Computer Sci',4,'Core',100);
/*!40000 ALTER TABLE `subjects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teachers`
--

DROP TABLE IF EXISTS `teachers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teachers` (
  `Teacher_Id` varchar(10) NOT NULL,
  `Teacher_name` varchar(100) NOT NULL,
  `Subject_Id` varchar(10) DEFAULT NULL,
  `Qualification` varchar(50) DEFAULT NULL,
  `Experience_years` int DEFAULT NULL,
  `Contact_no` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`Teacher_Id`),
  KEY `Subject_Id` (`Subject_Id`),
  CONSTRAINT `teachers_ibfk_1` FOREIGN KEY (`Subject_Id`) REFERENCES `subjects` (`Subject_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teachers`
--

LOCK TABLES `teachers` WRITE;
/*!40000 ALTER TABLE `teachers` DISABLE KEYS */;
INSERT INTO `teachers` VALUES ('T001','Anil Kumar','SUB01','M.Sc Math',12,'9876543210'),('T002','Neha Sharma','SUB02','M.Sc Science',8,'9123456789'),('T003','Rajesh Patel','SUB03','M.A English',10,'9988123456'),('T004','Kavita Rao','SUB04','M.A History',9,'9876598765'),('T005','Suresh Babu','SUB05','M.Tech CS',7,'9123476543');
/*!40000 ALTER TABLE `teachers` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-23 10:40:05
