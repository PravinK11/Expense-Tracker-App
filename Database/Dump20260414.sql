-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: expensetracker
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Table structure for table `budget`
--

DROP TABLE IF EXISTS `budget`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `budget` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `budget_amount` decimal(10,2) NOT NULL,
  `month` date NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_user_budget` (`user_id`),
  CONSTRAINT `fk_user_budget` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `budget`
--

LOCK TABLES `budget` WRITE;
/*!40000 ALTER TABLE `budget` DISABLE KEYS */;
INSERT INTO `budget` VALUES (1,1,15000.00,'2026-01-01','2026-03-12 02:43:35'),(2,2,18000.00,'2026-01-01','2026-03-12 02:43:35'),(3,3,12000.00,'2026-01-01','2026-03-12 02:43:35'),(4,4,20000.00,'2026-01-01','2026-03-12 02:43:35'),(5,5,14000.00,'2026-01-01','2026-03-12 02:43:35'),(6,1,16000.00,'2026-02-01','2026-03-12 02:43:35'),(7,2,17000.00,'2026-02-01','2026-03-12 02:43:35'),(8,3,13000.00,'2026-02-01','2026-03-12 02:43:35'),(9,4,21000.00,'2026-02-01','2026-03-12 02:43:35'),(10,5,15000.00,'2026-02-01','2026-03-12 02:43:35'),(11,1,17000.00,'2026-03-01','2026-03-12 02:43:35'),(12,2,17500.00,'2026-03-01','2026-03-12 02:43:35'),(13,3,13500.00,'2026-03-01','2026-03-12 02:43:35'),(14,4,22000.00,'2026-03-01','2026-03-12 02:43:35'),(15,5,15500.00,'2026-03-01','2026-03-12 02:43:35'),(16,2,20000.00,'2026-04-01','2026-04-13 08:01:39'),(17,6,15000.00,'2026-04-13','2026-04-13 09:18:23');
/*!40000 ALTER TABLE `budget` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,'Groceries'),(2,'Food & Drinks'),(3,'Travel'),(4,'Health');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expenses`
--

DROP TABLE IF EXISTS `expenses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expenses` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `expense` varchar(100) DEFAULT NULL,
  `expense_amount` decimal(10,2) NOT NULL,
  `expense_date` date NOT NULL,
  `category_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_user_expense` (`user_id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `expenses_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`),
  CONSTRAINT `fk_user_expense` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expenses`
--

LOCK TABLES `expenses` WRITE;
/*!40000 ALTER TABLE `expenses` DISABLE KEYS */;
INSERT INTO `expenses` VALUES (3,3,'Rice and Pulses',780.75,'2026-03-02',1,'2026-03-14 12:07:13'),(4,4,'Supermarket Groceries',1450.00,'2026-03-02',1,'2026-03-14 12:07:13'),(5,1,'Restaurant Dinner',950.00,'2026-03-03',2,'2026-03-14 12:07:13'),(7,3,'Lunch Combo',320.00,'2026-03-04',2,'2026-03-14 12:07:13'),(8,4,'Pizza Order',620.00,'2026-03-04',2,'2026-03-14 12:07:13'),(9,5,'Cafe Sandwich',210.00,'2026-03-05',2,'2026-03-14 12:07:13'),(10,1,'Bus Ticket',60.00,'2026-03-05',3,'2026-03-14 12:07:13'),(11,2,'Train Ticket',450.00,'2026-03-06',3,'2026-03-14 12:07:13'),(12,3,'Taxi Fare',350.00,'2026-03-06',3,'2026-03-14 12:07:13'),(13,4,'Metro Recharge',500.00,'2026-03-07',3,'2026-03-14 12:07:13'),(14,5,'Flight Ticket',5200.00,'2026-03-07',3,'2026-03-14 12:07:13'),(15,1,'Doctor Visit',800.00,'2026-03-08',4,'2026-03-14 12:07:13'),(16,2,'Medicines',420.00,'2026-03-08',4,'2026-03-14 12:07:13'),(17,3,'Health Checkup',1500.00,'2026-03-09',4,'2026-03-14 12:07:13'),(18,4,'Dental Treatment',2200.00,'2026-03-09',4,'2026-03-14 12:07:13'),(19,5,'Pharmacy Purchase',300.00,'2026-03-10',4,'2026-03-14 12:07:13'),(20,3,'Protein Supplements',1800.00,'2026-03-10',4,'2026-03-14 12:07:13'),(21,3,'Dinner at restaurant',650.50,'2026-03-14',2,'2026-03-14 13:33:48'),(26,1,'something ',544.00,'2026-04-03',2,'2026-04-07 02:51:45'),(28,6,'Food',5000.00,'2026-04-13',2,'2026-04-13 07:47:11'),(31,6,'Drinks',200.00,'2026-04-13',1,'2026-04-13 07:52:15'),(32,6,'medicine',400.00,'2026-04-13',3,'2026-04-13 09:28:28');
/*!40000 ALTER TABLE `expenses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `dob` date DEFAULT NULL,
  `contact` varchar(15) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `is_active` tinyint(1) DEFAULT '1',
  `budget` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Krish Jadhav','krish.jadhav@email.com','2002-05-20','9876543210','Mumbai','2026-03-12 02:38:24','2026-03-14 11:40:53',1,17000),(2,'Rahul Sharma','rahul.sharma@email.com','1999-08-15','9123456780','Delhi','2026-03-12 02:38:24','2026-03-14 11:40:53',1,17500),(3,'Ankit Verma','ankit.verma@email.com','2001-01-10','9988776655','Pune','2026-03-12 02:38:24','2026-03-14 11:40:53',1,13500),(4,'Priya Singh','priya.singh@email.com','2000-03-25','9871234560','Bangalore','2026-03-12 02:38:24','2026-03-14 11:40:53',1,22000),(5,'Neha Patel','neha.patel@email.com','1998-11-05','9090909090','Ahmedabad','2026-03-12 02:38:24','2026-03-14 11:40:53',1,15500),(6,'Kartik','kartik@gmail.com',NULL,NULL,NULL,'2026-04-13 07:18:25','2026-04-13 07:18:25',1,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-14  8:47:12
