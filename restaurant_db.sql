-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: restaurant_db
-- ------------------------------------------------------
-- Server version	8.0.42

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `description` text,
  `is_veg` tinyint(1) DEFAULT NULL,
  `available` tinyint(1) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (2,'Briyani ','1',150.00,'.',0,1,'1771579969851.jpg'),(11,'Idli ','1',50.00,'.',1,1,'1771584026779.jpg'),(12,'Fried rice ','1',100.00,'.',0,1,'1771589455115.jpg');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `table_id` int DEFAULT NULL,
  `menu_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,11,11,1,'Ready','2026-02-21 11:22:40'),(2,11,12,2,'Ready','2026-02-21 11:22:41'),(3,10,11,2,'Ready','2026-02-21 11:56:24'),(4,10,12,2,'Ready','2026-02-21 11:56:24'),(5,11,12,1,'Ready','2026-02-21 12:07:39'),(6,11,12,1,'Ready','2026-02-21 12:19:32'),(7,11,12,2,'Ready','2026-02-23 08:44:47'),(8,11,12,2,'Ready','2026-02-23 08:52:17'),(9,11,12,2,'Ready','2026-02-23 08:52:31'),(10,11,2,1,'Ready','2026-02-23 08:55:23'),(11,11,12,1,'Ready','2026-02-23 08:57:32'),(12,11,12,1,'Ready','2026-02-23 08:59:40'),(13,11,2,1,'Ready','2026-02-23 09:01:32'),(14,11,12,1,'Ready','2026-02-23 09:03:20'),(15,11,11,1,'Ready','2026-02-23 09:09:36'),(16,11,12,2,'Ready','2026-02-23 09:09:36'),(17,7,11,2,'Pending','2026-02-23 09:20:57'),(18,11,12,2,'Cooking','2026-02-23 10:16:00'),(19,1,2,1,'Pending','2026-02-23 11:48:06'),(20,7,2,1,'Pending','2026-02-24 08:45:37');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tables`
--

DROP TABLE IF EXISTS `tables`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tables` (
  `id` int NOT NULL AUTO_INCREMENT,
  `table_number` varchar(10) NOT NULL,
  `capacity` int NOT NULL,
  `table_type` varchar(50) NOT NULL,
  `status` enum('Available','Reserved','Occupied') DEFAULT 'Available',
  `notes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tables`
--

LOCK TABLES `tables` WRITE;
/*!40000 ALTER TABLE `tables` DISABLE KEYS */;
INSERT INTO `tables` VALUES (1,'T11',5,'Outdoor','Available','-','2026-02-19 09:51:11'),(2,'T12',5,'High-top','Reserved','.','2026-02-19 10:09:23'),(3,'T13',5,'Outdoor','Available','.','2026-02-19 11:48:12'),(4,'T14',5,'Outdoor','Available','.','2026-02-19 12:06:44'),(5,'T12',4,'Indoor','Available','','2026-02-19 16:15:33'),(6,'T15',5,'High-top','Reserved','.','2026-02-19 16:18:13'),(7,'T12',4,'Indoor','Occupied','','2026-02-20 11:06:20'),(10,'T18',5,'Booth','Available','.','2026-02-21 09:24:42'),(11,'T20',3,'Indoor','Available','.','2026-02-21 09:36:22');
/*!40000 ALTER TABLE `tables` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) DEFAULT NULL,
  `mobile` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `role` enum('admin','manager','chef','waiter','cashier') DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `profile_image` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'Smith ','1234512345','Smith@gmail.com','123456','waiter',1,'2026-02-19 07:17:17',NULL),(2,'Siva ','1234512345','Siva@gmail.com','123456','cashier',1,'2026-02-19 07:54:57',NULL),(3,'Manager Admin','9876543210','manager@gmail.com','1234','manager',1,'2026-02-19 08:58:22',NULL),(4,'Vijay ','1234512345','vijay@gmail.com','123456','manager',0,'2026-02-19 09:32:10','1771493530137.jpg'),(5,'Admim','1234512345','admin@gmail.com','123456','admin',1,'2026-02-19 11:44:53',NULL),(6,'Ravi','1234512345','ravi10@gmail.com','123456','chef',1,'2026-02-19 12:03:13',NULL),(7,'Mohan','9485623489','mohan@gmail.com','123456','waiter',0,'2026-02-19 16:09:07',NULL),(8,'Ajith ','96852325693','ajith@gmail.com','123456','waiter',0,'2026-02-20 11:05:07',NULL);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('admin','manager','chef','waiter','cashier') DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin','rayesharayesha61@gmail.com','123456','admin','2026-02-18 07:23:42'),(2,'Manager','manager@gmail.com','123456','manager','2026-02-18 07:23:42'),(3,'Chef','chef@gmail.com','123456','chef','2026-02-18 07:23:42'),(4,'Waiter','waiter@gmail.com','123456','waiter','2026-02-18 07:23:42'),(5,'Cashier','cashier@gmail.com','123456','cashier','2026-02-18 07:23:42');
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

-- Dump completed on 2026-02-24 14:35:36
