-- MySQL dump 10.13  Distrib 8.4.10, for Linux (x86_64)
--
-- Host: localhost    Database: edicola
-- ------------------------------------------------------
-- Server version	8.4.10-0ubuntu0.26.04.1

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
-- Table structure for table `Contiene`
--

DROP TABLE IF EXISTS `Contiene`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Contiene` (
  `CodProdotto` varchar(10) NOT NULL,
  `IdVendita` int NOT NULL,
  `QuantitaVenduta` int NOT NULL,
  `PrezzoUnitario` decimal(6,2) NOT NULL,
  PRIMARY KEY (`CodProdotto`,`IdVendita`),
  KEY `IdVendita` (`IdVendita`),
  CONSTRAINT `Contiene_ibfk_1` FOREIGN KEY (`CodProdotto`) REFERENCES `Prodotto` (`CodProdotto`) ON UPDATE CASCADE,
  CONSTRAINT `Contiene_ibfk_2` FOREIGN KEY (`IdVendita`) REFERENCES `Vendita` (`IdVendita`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Contiene`
--

LOCK TABLES `Contiene` WRITE;
/*!40000 ALTER TABLE `Contiene` DISABLE KEYS */;
INSERT INTO `Contiene` VALUES ('P001',1,1,1.50),('P001',7,1,1.50),('P001',10,1,1.50),('P001',15,2,1.50),('P001',22,1,1.50),('P001',27,1,1.50),('P002',2,1,1.50),('P002',8,1,1.50),('P002',14,1,1.50),('P002',20,2,1.50),('P002',23,1,1.50),('P002',29,1,1.50),('P002',31,1,1.50),('P003',3,1,2.50),('P003',11,1,2.50),('P003',18,1,2.50),('P003',24,1,2.50),('P004',1,1,4.90),('P004',4,1,4.90),('P004',9,1,4.90),('P004',16,1,4.90),('P004',22,1,4.90),('P004',28,1,4.90),('P005',5,1,5.90),('P005',12,1,5.90),('P005',20,1,5.90),('P005',26,1,5.90),('P006',6,2,3.50),('P006',12,1,3.50),('P006',17,1,3.50),('P006',25,1,3.50),('P006',30,1,3.50),('P006',31,1,3.50),('P007',5,1,2.00),('P007',8,2,2.00),('P007',13,1,2.00),('P007',18,1,2.00),('P007',23,1,2.00),('P007',28,1,2.00),('P007',31,1,2.00),('P008',7,1,12.00),('P008',19,1,12.00),('P009',14,1,10.00),('P009',27,1,10.00),('P010',3,1,5.00),('P010',10,1,5.00),('P010',16,1,5.00),('P010',21,1,5.00),('P010',25,1,5.00),('P010',30,2,5.00),('P012',31,1,7.90);
/*!40000 ALTER TABLE `Contiene` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Prodotto`
--

DROP TABLE IF EXISTS `Prodotto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Prodotto` (
  `CodProdotto` varchar(10) NOT NULL,
  `Nome` varchar(100) NOT NULL,
  `Tipo` varchar(20) NOT NULL,
  `Prezzo` decimal(6,2) NOT NULL,
  `Quantita` int NOT NULL,
  PRIMARY KEY (`CodProdotto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Prodotto`
--

LOCK TABLES `Prodotto` WRITE;
/*!40000 ALTER TABLE `Prodotto` DISABLE KEYS */;
INSERT INTO `Prodotto` VALUES ('P001','Corriere della Sera','giornale',1.80,30),('P002','La Repubblica','giornale',1.50,24),('P003','Il Sole 24 Ore','giornale',2.50,15),('P004','Focus','rivista',4.90,20),('P005','National Geographic','rivista',5.90,12),('P006','Topolino','rivista',3.50,17),('P007','Enigmistica piu','rivista',2.00,21),('P008','Harry Potter e la pietra','libro',12.00,3),('P009','Il nome della rosa','libro',10.00,4),('P010','Carte pokemon','altro',5.00,50),('P012','Album panini','altro',7.90,19);
/*!40000 ALTER TABLE `Prodotto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Vendita`
--

DROP TABLE IF EXISTS `Vendita`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Vendita` (
  `IdVendita` int NOT NULL,
  `DataOra` timestamp NOT NULL,
  `MetodoPagamento` varchar(20) NOT NULL,
  PRIMARY KEY (`IdVendita`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Vendita`
--

LOCK TABLES `Vendita` WRITE;
/*!40000 ALTER TABLE `Vendita` DISABLE KEYS */;
INSERT INTO `Vendita` VALUES (1,'2026-05-01 06:15:00','contanti'),(2,'2026-05-02 07:30:00','carta'),(3,'2026-05-03 08:00:00','contanti'),(4,'2026-05-04 06:05:00','carta'),(5,'2026-05-05 09:20:00','contanti'),(6,'2026-05-06 06:45:00','contanti'),(7,'2026-05-07 10:10:00','carta'),(8,'2026-05-08 07:00:00','contanti'),(9,'2026-05-09 12:30:00','carta'),(10,'2026-05-10 06:20:00','contanti'),(11,'2026-05-11 07:10:00','carta'),(12,'2026-05-12 08:40:00','contanti'),(13,'2026-05-13 06:55:00','carta'),(14,'2026-05-14 09:30:00','contanti'),(15,'2026-05-15 06:25:00','contanti'),(16,'2026-05-16 10:05:00','carta'),(17,'2026-05-17 07:45:00','contanti'),(18,'2026-05-18 08:15:00','carta'),(19,'2026-05-19 06:35:00','contanti'),(20,'2026-05-20 09:50:00','carta'),(21,'2026-05-21 07:20:00','contanti'),(22,'2026-05-22 06:10:00','carta'),(23,'2026-05-23 08:25:00','contanti'),(24,'2026-05-24 07:05:00','carta'),(25,'2026-05-25 09:15:00','contanti'),(26,'2026-05-26 06:50:00','carta'),(27,'2026-05-27 08:30:00','contanti'),(28,'2026-05-28 10:00:00','carta'),(29,'2026-05-29 07:40:00','contanti'),(30,'2026-05-30 06:35:00','carta'),(31,'2026-05-31 06:30:00','contanti');
/*!40000 ALTER TABLE `Vendita` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-24 10:04:49
