-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: vendicosespa
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `categorie`
--

DROP TABLE IF EXISTS `categorie`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorie` (
  `id_categoria` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorie`
--

LOCK TABLES `categorie` WRITE;
/*!40000 ALTER TABLE `categorie` DISABLE KEYS */;
INSERT INTO `categorie` VALUES (1,'Cosmetica'),(2,'Casalinghi'),(3,'Giochi'),(4,'Elettronica'),(5,'Accessori');
/*!40000 ALTER TABLE `categorie` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dettagliovendita`
--

DROP TABLE IF EXISTS `dettagliovendita`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dettagliovendita` (
  `id_vendita` int NOT NULL,
  `id_prodotto` int NOT NULL,
  `quantita_venduta` int DEFAULT NULL,
  `Totale_vendite` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_vendita`,`id_prodotto`),
  KEY `FK_Prodotti_DettagloVendite` (`id_prodotto`),
  CONSTRAINT `FK_Prodotti_DettagloVendite` FOREIGN KEY (`id_prodotto`) REFERENCES `prodotti` (`id_prodotto`),
  CONSTRAINT `FK_Vendite_DettagloVendite` FOREIGN KEY (`id_vendita`) REFERENCES `vendite` (`id_vendita`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dettagliovendita`
--

LOCK TABLES `dettagliovendita` WRITE;
/*!40000 ALTER TABLE `dettagliovendita` DISABLE KEYS */;
INSERT INTO `dettagliovendita` VALUES (1,1,2,37.80),(1,25,1,35.00),(1,31,1,89.00),(2,2,1,24.50),(2,7,3,44.97),(2,32,2,39.80),(3,4,3,15.00),(3,13,2,39.80),(3,33,1,69.90),(4,10,1,55.00),(4,20,2,39.80),(4,34,2,48.00),(5,8,1,29.90),(5,23,1,45.00),(5,26,1,22.90),(6,14,1,39.99),(6,22,1,24.00),(6,35,1,45.00),(7,1,1,18.90),(7,20,3,59.70),(7,28,1,55.00),(8,11,4,34.00),(8,19,1,89.00),(8,36,1,29.90),(11,1,3,56.70),(11,37,1,65.00),(12,4,5,25.00),(12,19,1,89.00),(20,25,1,35.00),(20,38,1,39.00),(21,19,1,89.00),(21,39,1,32.00),(23,2,1,24.50),(23,10,1,55.00),(24,4,4,20.00),(24,14,1,39.99),(25,27,1,49.00),(25,40,1,27.50),(27,23,1,45.00),(27,41,1,35.00),(29,1,2,37.80),(29,42,1,22.90),(30,19,1,89.00),(30,43,2,98.00),(32,10,1,55.00),(32,13,2,39.80),(34,25,2,70.00),(34,44,1,55.00),(35,27,1,49.00),(35,45,2,25.00),(37,21,1,59.90),(37,46,1,45.00),(40,25,1,35.00),(40,47,3,45.00),(41,8,1,29.90),(41,48,1,18.00),(42,28,1,55.00),(42,49,1,65.00),(43,9,2,44.00),(43,50,2,19.80),(44,22,2,48.00),(44,31,1,89.00),(45,1,3,56.70),(45,33,2,139.80),(46,7,1,14.99),(46,21,1,59.90),(47,2,1,24.50),(47,35,1,45.00),(48,14,2,79.98),(48,37,1,65.00),(49,20,5,99.50),(49,41,1,35.00),(50,1,1,18.90),(50,19,1,89.00),(51,32,2,39.80),(52,43,2,98.00),(53,44,1,55.00),(54,34,2,48.00),(55,36,1,29.90),(56,38,1,39.00),(57,39,1,32.00),(58,40,1,27.50),(59,42,1,22.90),(60,47,3,45.00),(61,33,1,49.90),(62,33,1,49.90),(63,33,1,49.90),(64,33,1,49.90),(65,33,1,49.90),(66,33,1,49.90),(67,33,1,49.90),(68,33,1,49.90),(69,33,1,49.90),(70,33,1,49.90),(71,33,1,49.90),(72,33,1,49.90),(73,33,1,49.90),(74,33,1,49.90),(75,33,1,49.90),(76,33,1,49.90),(77,33,1,49.90),(78,33,1,49.90),(79,33,1,49.90),(80,33,1,49.90),(82,3,1,12.00),(84,3,1,12.00),(85,3,1,12.00);
/*!40000 ALTER TABLE `dettagliovendita` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `magazzini`
--

DROP TABLE IF EXISTS `magazzini`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `magazzini` (
  `id_magazzino` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `indirizzo` varchar(100) NOT NULL,
  PRIMARY KEY (`id_magazzino`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `magazzini`
--

LOCK TABLES `magazzini` WRITE;
/*!40000 ALTER TABLE `magazzini` DISABLE KEYS */;
INSERT INTO `magazzini` VALUES (1,'Magazzino Nord','Via Dante 5, Milano'),(2,'Magazzino Sud','Via Toledo 25, Napoli'),(3,'Magazzino Centro','Via del Blocco 5, Bologna');
/*!40000 ALTER TABLE `magazzini` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `negozi`
--

DROP TABLE IF EXISTS `negozi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `negozi` (
  `id_negozio` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `indirizzo` varchar(100) NOT NULL,
  `id_magazzino` int DEFAULT NULL,
  PRIMARY KEY (`id_negozio`),
  KEY `FK_Negozi_Magazzini` (`id_magazzino`),
  CONSTRAINT `FK_Negozi_Magazzini` FOREIGN KEY (`id_magazzino`) REFERENCES `magazzini` (`id_magazzino`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `negozi`
--

LOCK TABLES `negozi` WRITE;
/*!40000 ALTER TABLE `negozi` DISABLE KEYS */;
INSERT INTO `negozi` VALUES (1,'VendiCose Torino','Via Roma 120, Torino',1),(2,'VendiCose Milano','Corso Vittorio Emanuele 8, Milano',1),(3,'VendiCose Genova','Via XX Settembre 42, Genova',1),(4,'VendiCose Roma','Via del Corso 15, Roma',2),(5,'VendiCose Napoli','Via Chiaia 12, Napoli',2),(6,'VendiCose Bologna','Via Indipendenza 7, Bologna',3),(7,'VendiCose Firenze','Via dei Calzaiuoli 15, Firenze',3),(8,'VendiCose Ancona','Corso Giuseppe Garibaldi 59, Ancona',3),(9,'VendiCose Bari','Via Sparano 80, Bari',2),(10,'VendiCose Palermo','Via della Libertà 35, Palermo',2);
/*!40000 ALTER TABLE `negozi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prodotti`
--

DROP TABLE IF EXISTS `prodotti`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prodotti` (
  `id_prodotto` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `id_categoria` int DEFAULT NULL,
  `costo_prodotto` decimal(10,2) DEFAULT NULL,
  `prezzo_unitario` decimal(10,2) DEFAULT NULL,
  `ProdottoFinito` tinyint DEFAULT NULL,
  PRIMARY KEY (`id_prodotto`),
  KEY `FK_Prodotti_Categorie` (`id_categoria`),
  CONSTRAINT `FK_Prodotti_Categorie` FOREIGN KEY (`id_categoria`) REFERENCES `categorie` (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prodotti`
--

LOCK TABLES `prodotti` WRITE;
/*!40000 ALTER TABLE `prodotti` DISABLE KEYS */;
INSERT INTO `prodotti` VALUES (1,'Crema Viso Idratante',1,5.50,18.90,1),(2,'Siero Acido Ialuronico',1,8.20,24.50,1),(3,'Shampoo Ristrutturante',1,3.10,12.00,1),(4,'Balsamo Labbra Bio',1,1.50,5.00,1),(5,'Maschera Argilla Argilla',1,4.00,15.00,1),(6,'Tonico Viso Purificante',1,4.20,14.00,1),(7,'Crema Mani Karitè',1,2.10,7.50,1),(8,'Olio Corpo Argan',1,9.50,22.00,1),(9,'Scrub Esfoliante Sale Rose',1,5.80,16.50,1),(10,'Crema Solare SPF 50 Prototype',1,6.00,22.00,0),(11,'Set 4 Bicchieri Vetro',2,6.00,14.99,1),(12,'Padella Antiaderente 24cm',2,12.50,29.90,1),(13,'Moka 3 Tazze',2,9.00,22.00,1),(14,'Set Posate Acciaio (24 pz)',2,25.00,55.00,1),(15,'Contenitore Ermetico XL',2,2.80,8.50,1),(16,'Coltello Chef Professionale',2,14.00,35.00,1),(17,'Bilancia Cucina Digitale',2,5.50,12.90,1),(18,'Tostapane 2 Fette',2,18.00,39.90,1),(19,'Bollitore Elettrico 1.5L',2,11.00,25.00,1),(20,'Robot Aspirapolvere V2',2,120.00,299.99,0),(21,'Puzzle 1000 Pezzi - Paesaggio',3,4.50,19.90,1),(22,'Macchinina Radiocomandata',3,15.00,39.99,1),(23,'Set Costruzioni Mattoncini',3,22.00,49.90,1),(24,'Gioco da Tavolo \"Strategia\"',3,11.00,29.50,1),(25,'Peluche Orsetto 30cm',3,5.20,15.00,1),(26,'Carte da Gioco Poker',3,1.20,5.50,1),(27,'Drone Entry Level',3,42.00,99.00,1),(28,'Cucina Giocattolo Legno',3,38.00,85.00,1),(29,'Set Colori a Tempera',3,6.00,15.00,1),(30,'Casa Barbie Parlante',3,35.00,89.90,0),(31,'Cuffie Bluetooth Over-Ear',4,35.00,89.00,1),(32,'Caricabatterie Rapido USB-C',4,4.20,19.90,1),(33,'Smartwatch Fitness Entry',4,28.00,69.90,1),(34,'Mouse Wireless Ottico',4,7.50,24.00,1),(35,'Speaker Bluetooth Portatile',4,18.00,45.00,1),(36,'Tastiera Meccanica RGB',4,25.00,65.00,1),(37,'Webcam HD 1080p',4,15.00,39.00,1),(38,'Lampada Scrivania LED',4,12.50,32.00,1),(39,'Power Bank 10000mAh',4,10.00,29.90,1),(40,'Visore AR Traduttore Real-Time',4,180.00,450.00,0),(41,'Portafoglio in Pelle Nera',5,12.00,35.00,1),(42,'Cintura Classica Uomo',5,8.50,22.90,1),(43,'Occhiali da Sole UV400',5,10.00,49.00,1),(44,'Zaino Porta PC 15\"',5,20.00,55.00,1),(45,'Ombrello Antivento Mini',5,3.50,12.50,1),(46,'Sciarpa Lana Cashmere',5,18.00,45.00,1),(47,'Guanti Touch Screen',5,4.50,15.00,1),(48,'Cappello Invernale Beanie',5,6.00,18.00,1),(49,'Portachiavi Acciaio Lux',5,3.00,9.90,1),(50,'Borsa da Viaggio Eco-Leather',5,30.00,85.00,0);
/*!40000 ALTER TABLE `prodotti` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `restock`
--

DROP TABLE IF EXISTS `restock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `restock` (
  `id_magazzino` int NOT NULL,
  `id_categoria` int NOT NULL,
  `soglia_minima` int NOT NULL,
  PRIMARY KEY (`id_magazzino`,`id_categoria`),
  KEY `FK_Categorie_Restock` (`id_categoria`),
  CONSTRAINT `FK_Categorie_Restock` FOREIGN KEY (`id_categoria`) REFERENCES `categorie` (`id_categoria`),
  CONSTRAINT `FK_Magazzini_Restock` FOREIGN KEY (`id_magazzino`) REFERENCES `magazzini` (`id_magazzino`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `restock`
--

LOCK TABLES `restock` WRITE;
/*!40000 ALTER TABLE `restock` DISABLE KEYS */;
INSERT INTO `restock` VALUES (1,1,150),(1,2,100),(1,3,120),(1,4,60),(1,5,80),(2,1,100),(2,2,70),(2,3,80),(2,4,40),(2,5,50),(3,1,80),(3,2,50),(3,3,60),(3,4,40),(3,5,40);
/*!40000 ALTER TABLE `restock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock`
--

DROP TABLE IF EXISTS `stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock` (
  `id_prodotto` int NOT NULL,
  `id_magazzino` int NOT NULL,
  `quantita` int NOT NULL,
  PRIMARY KEY (`id_magazzino`,`id_prodotto`),
  KEY `FK_Prodotto_Stock` (`id_prodotto`),
  CONSTRAINT `FK_Magazzini_Stock` FOREIGN KEY (`id_magazzino`) REFERENCES `magazzini` (`id_magazzino`),
  CONSTRAINT `FK_Prodotto_Stock` FOREIGN KEY (`id_prodotto`) REFERENCES `prodotti` (`id_prodotto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock`
--

LOCK TABLES `stock` WRITE;
/*!40000 ALTER TABLE `stock` DISABLE KEYS */;
INSERT INTO `stock` VALUES (1,1,50),(2,1,40),(3,1,99),(4,1,200),(5,1,30),(6,1,3),(7,1,45),(8,1,55),(9,1,40),(10,1,60),(11,1,60),(12,1,1),(13,1,100),(14,1,20),(15,1,35),(16,1,50),(17,1,80),(18,1,3),(19,1,15),(20,1,150),(21,1,25),(22,1,40),(23,1,20),(24,1,2),(25,1,45),(26,1,30),(27,1,100),(28,1,15),(29,1,70),(30,1,3),(31,1,30),(32,1,100),(33,1,25),(34,1,60),(35,1,40),(36,1,80),(37,1,20),(38,1,25),(39,1,35),(40,1,50),(41,1,40),(42,1,55),(43,1,30),(44,1,25),(45,1,110),(46,1,20),(47,1,70),(48,1,50),(49,1,25),(50,1,130),(1,2,30),(2,2,40),(3,2,80),(4,2,150),(5,2,25),(7,2,30),(8,2,40),(9,2,35),(10,2,50),(11,2,40),(13,2,100),(14,2,15),(15,2,30),(16,2,50),(17,2,60),(19,2,10),(20,2,150),(21,2,20),(22,2,35),(23,2,20),(25,2,50),(26,2,30),(27,2,80),(28,2,12),(29,2,60),(31,2,20),(32,2,85),(33,2,30),(34,2,50),(35,2,35),(36,2,70),(37,2,15),(38,2,20),(39,2,30),(40,2,40),(41,2,40),(42,2,45),(43,2,25),(44,2,20),(45,2,90),(46,2,15),(47,2,60),(48,2,45),(49,2,20),(50,2,110),(1,3,20),(2,3,15),(3,3,60),(4,3,100),(5,3,20),(7,3,25),(8,3,35),(9,3,30),(10,3,40),(11,3,30),(13,3,100),(14,3,10),(15,3,40),(16,3,50),(17,3,40),(19,3,5),(20,3,150),(21,3,15),(22,3,30),(23,3,15),(25,3,30),(26,3,30),(27,3,120),(28,3,10),(29,3,55),(31,3,15),(32,3,70),(33,3,20),(34,3,40),(35,3,25),(36,3,60),(37,3,10),(38,3,15),(39,3,20),(40,3,30),(41,3,30),(42,3,35),(43,3,40),(44,3,15),(45,3,80),(46,3,10),(47,3,50),(48,3,30),(49,3,15),(50,3,90);
/*!40000 ALTER TABLE `stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendite`
--

DROP TABLE IF EXISTS `vendite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendite` (
  `id_vendita` int NOT NULL AUTO_INCREMENT,
  `data_vendita` date DEFAULT NULL,
  `id_negozio` int DEFAULT NULL,
  PRIMARY KEY (`id_vendita`),
  KEY `FK_Vendite_Negozi` (`id_negozio`),
  CONSTRAINT `FK_Vendite_Negozi` FOREIGN KEY (`id_negozio`) REFERENCES `negozi` (`id_negozio`)
) ENGINE=InnoDB AUTO_INCREMENT=86 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendite`
--

LOCK TABLES `vendite` WRITE;
/*!40000 ALTER TABLE `vendite` DISABLE KEYS */;
INSERT INTO `vendite` VALUES (1,'2025-01-10',1),(2,'2025-03-15',1),(3,'2025-06-15',1),(4,'2025-09-15',1),(5,'2025-12-20',1),(6,'2026-02-14',1),(7,'2026-04-14',1),(8,'2025-01-15',2),(9,'2025-04-10',2),(10,'2025-07-20',2),(11,'2025-10-10',2),(12,'2025-12-24',2),(13,'2026-01-15',2),(14,'2026-03-25',2),(15,'2025-02-05',3),(16,'2025-05-20',3),(17,'2025-08-15',3),(18,'2025-11-10',3),(19,'2026-02-20',3),(20,'2025-01-20',4),(21,'2025-04-25',4),(22,'2025-08-05',4),(23,'2025-12-15',4),(24,'2026-01-25',4),(25,'2026-04-05',4),(26,'2025-03-15',6),(27,'2025-07-10',6),(28,'2025-10-25',6),(29,'2025-12-20',6),(30,'2026-04-10',6),(31,'2025-03-20',7),(32,'2025-06-01',7),(33,'2025-09-01',7),(34,'2025-12-23',7),(35,'2026-03-05',7),(36,'2025-03-01',5),(37,'2025-06-10',5),(38,'2025-09-20',5),(39,'2025-12-24',5),(40,'2026-02-10',5),(41,'2026-04-08',5),(42,'2025-05-05',8),(43,'2025-08-30',8),(44,'2025-11-20',8),(45,'2026-03-15',8),(46,'2025-05-20',9),(47,'2025-12-24',9),(48,'2026-03-10',9),(49,'2025-06-01',10),(50,'2025-11-05',10),(51,'2025-12-31',10),(52,'2026-03-20',10),(53,'2026-04-15',1),(54,'2026-04-15',2),(55,'2026-04-16',3),(56,'2026-04-16',4),(57,'2026-04-17',5),(58,'2026-04-17',6),(59,'2026-04-18',7),(60,'2026-04-18',8),(61,'2026-04-15',1),(62,'2026-04-15',1),(63,'2026-04-15',1),(64,'2026-04-15',1),(65,'2026-04-15',1),(66,'2026-04-15',1),(67,'2026-04-15',1),(68,'2026-04-15',1),(69,'2026-04-15',1),(70,'2026-04-15',1),(71,'2026-04-15',1),(72,'2026-04-15',1),(73,'2026-04-15',1),(74,'2026-04-15',1),(75,'2026-04-15',1),(76,'2026-04-15',1),(77,'2026-04-15',1),(78,'2026-04-15',1),(79,'2026-04-15',1),(80,'2026-04-15',1),(82,'2026-04-15',1),(84,'2026-04-17',1),(85,'2026-04-17',1);
/*!40000 ALTER TABLE `vendite` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'vendicosespa'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-21 17:29:49
