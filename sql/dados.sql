CREATE DATABASE  IF NOT EXISTS `dados` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `dados`;
-- MySQL dump 10.13  Distrib 8.0.31, for Win64 (x86_64)
--
-- Host: localhost    Database: dados
-- ------------------------------------------------------
-- Server version	8.0.31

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
-- Table structure for table `routes`
--

DROP TABLE IF EXISTS `routes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `routes` (
  `route_id` varchar(3) NOT NULL,
  `route_short_name` varchar(32) NOT NULL,
  `route_long_name` varchar(64) NOT NULL,
  `route_type` int NOT NULL,
  `route_color` varchar(7) DEFAULT NULL,
  PRIMARY KEY (`route_id`),
  UNIQUE KEY `route_id` (`route_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `routes`
--

LOCK TABLES `routes` WRITE;
/*!40000 ALTER TABLE `routes` DISABLE KEYS */;
INSERT INTO `routes` VALUES ('A','A','Linha Azul',1,'00ADEF'),('B','B','Linha Vermelha',1,'EF412F'),('Bex','B Expresso','Linha Vermelha Expresso',1,'EF412F'),('C','C','Linha Verde',1,'8DC63F'),('D','D','Linha Amarela',1,'FFC20E'),('E','E','Linha Violeta',1,'937CB9'),('F','F','Linha Laranja',1,'FF9900'),('FG','Funicular','Funicular dos Guindais',7,'');
/*!40000 ALTER TABLE `routes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stops`
--

DROP TABLE IF EXISTS `stops`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stops` (
  `stop_id` int NOT NULL,
  `stop_name` varchar(128) NOT NULL,
  `stop_lat` float NOT NULL,
  `stop_lon` float NOT NULL,
  `zone_id` varchar(7) NOT NULL,
  PRIMARY KEY (`stop_id`),
  UNIQUE KEY `stop_id` (`stop_id`),
  KEY `zone_id` (`zone_id`),
  CONSTRAINT `stops_ibfk_1` FOREIGN KEY (`zone_id`) REFERENCES `zones` (`zone_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stops`
--

LOCK TABLES `stops` WRITE;
/*!40000 ALTER TABLE `stops` DISABLE KEYS */;
INSERT INTO `stops` VALUES (1,'Estadio do Dragao',41.1607,-8.58242,'PRT1'),(2,'Campanha',41.1505,-8.58624,'PRT1'),(3,'Heroismo',41.1467,-8.59298,'PRT1'),(4,'24 de Agosto',41.1488,-8.59835,'PRT1'),(5,'Bolhao',41.1498,-8.6059,'PRT1'),(6,'Trindade',41.1523,-8.6093,'PRT1'),(7,'Lapa',41.1571,-8.61672,'PRT1'),(8,'Carolina Michaelis',41.1586,-8.62225,'PRT1'),(9,'Casa da Musica',41.1606,-8.62828,'PRT1'),(10,'Francos',41.1656,-8.63635,'PRT1'),(11,'Ramalde',41.173,-8.64177,'PRT2'),(12,'Via Rapida Viso',41.1773,-8.6465,'PRT2'),(13,'Sete Bicas',41.1824,-8.65215,'PRT2'),(14,'Senhora da Hora',41.1881,-8.65447,'PRT2'),(15,'Vasco da Gama',41.1902,-8.66104,'MTS1'),(16,'Estadio do Mar',41.1858,-8.66119,'MTS1'),(17,'Hospital Pedro Hispano',41.1804,-8.66623,'MTS1'),(18,'Parque de Real',41.1791,-8.67355,'MTS1'),(19,'Camara de Matosinhos',41.1807,-8.68123,'MTS1'),(20,'Matosinhos Sul',41.1802,-8.68855,'MTS1'),(21,'Brito Capelo',41.1839,-8.69147,'MTS1'),(22,'Mercado',41.1875,-8.69339,'MTS1'),(23,'Senhor de Matosinhos',41.1882,-8.68512,'MTS1'),(24,'Fonte do Cuco',41.1942,-8.65577,'MAI1'),(25,'Custoias',41.2003,-8.65556,'MAI1'),(26,'Esposade',41.2161,-8.65454,'MAI1'),(27,'Crestins',41.233,-8.65659,'VCD8'),(28,'Verdes',41.2382,-8.65821,'VCD8'),(29,'Pedras Rubras',41.2462,-8.66181,'VCD8'),(30,'Lidador',41.255,-8.66802,'VCD8'),(31,'Vilar Pinheiro',41.2703,-8.67951,'VCD8'),(32,'Modivas Sul',41.2853,-8.6937,'VCD8'),(33,'Modivas Centro',41.2937,-8.69924,'VCD8'),(34,'Mindelo',41.3151,-8.71421,'VCD3'),(35,'Espaco Natureza',41.3212,-8.71868,'VCD3'),(36,'Varziela',41.3342,-8.72072,'VCD3'),(37,'Arvore',41.3404,-8.72556,'VCD3'),(38,'Azurara',41.346,-8.72812,'VCD3'),(39,'Santa Clara',41.354,-8.73583,'PV_VC'),(40,'Vila do Conde',41.3591,-8.73987,'PV_VC'),(41,'Alto de Pega',41.3646,-8.74522,'PV_VC'),(42,'Portas Fronhas',41.369,-8.74956,'PV_VC'),(43,'Sao Bras',41.3735,-8.75412,'PV_VC'),(44,'Povoa de Varzim',41.3781,-8.75808,'PV_VC'),(45,'Candido dos Reis',41.2007,-8.6497,'MAI1'),(46,'Pias',41.2082,-8.64712,'MAI1'),(47,'Araujo',41.2169,-8.64098,'MAI1'),(48,'Custio',41.2223,-8.639,'MAI1'),(49,'Parque da Maia',41.229,-8.6269,'MAI1'),(50,'Forum Maia',41.2346,-8.62394,'MAI1'),(51,'Zona Industrial',41.244,-8.62856,'MAI2'),(52,'Mandim',41.2536,-8.62831,'MAI2'),(53,'Castelo da Maia',41.2627,-8.61699,'MAI2'),(54,'ISMAI',41.2689,-8.61539,'MAI2'),(55,'Dom Joao II',41.1197,-8.60623,'VNG1'),(56,'Joao de Deus',41.1261,-8.60563,'VNG1'),(57,'Camara de Gaia',41.1297,-8.60612,'VNG1'),(58,'General Torres',41.1339,-8.60749,'VNG1'),(59,'Jardim do Morro',41.1376,-8.60865,'VNG1'),(60,'Sao Bento',41.1449,-8.61082,'PRT1'),(61,'Aliados',41.1486,-8.61094,'PRT1'),(62,'Faria Guimaraes',41.1572,-8.60914,'PRT1'),(63,'Marques',41.1611,-8.60427,'PRT1'),(64,'Combatentes',41.1653,-8.59846,'PRT1'),(65,'Salgueiros',41.1697,-8.59874,'PRT1'),(66,'Polo Universitario',41.1742,-8.60361,'PRT3'),(67,'I.P.O.',41.1813,-8.60452,'PRT3'),(68,'Hospital de Sao Joao',41.1833,-8.60224,'PRT3'),(69,'Botica',41.2375,-8.66521,'VCD8'),(70,'Aeroporto',41.2371,-8.66944,'VCD8'),(71,'Batalha',41.1433,-8.60818,'PRT1'),(72,'Ribeira',41.141,-8.60948,'PRT1'),(73,'Contumil',41.1657,-8.57864,'PRT3'),(74,'Nasoni',41.1708,-8.57732,'PRT3'),(75,'Nau Vitoria',41.1741,-8.57353,'PRT3'),(76,'Levada',41.1758,-8.56212,'MAI4'),(77,'Rio Tinto',41.1794,-8.56026,'MAI4'),(78,'Campainha',41.1835,-8.55396,'MAI4'),(79,'Baguim',41.1856,-8.54589,'MAI4'),(80,'Carreira',41.1798,-8.5436,'MAI4'),(81,'Venda Nova',41.1752,-8.54196,'GDM1'),(82,'Fanzeres',41.1713,-8.54294,'GDM1'),(83,'Santo Ovidio',41.1155,-8.60655,'VNG1'),(84,'VC Fashion Outlet Modivas',41.3005,-8.704,'VCD8');
/*!40000 ALTER TABLE `stops` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ticket_rules`
--

DROP TABLE IF EXISTS `ticket_rules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_rules` (
  `fare_id` char(2) NOT NULL,
  `route_id` varchar(3) DEFAULT NULL,
  `zonai` varchar(6) NOT NULL,
  `zonaf` varchar(6) NOT NULL,
  KEY `fare_id` (`fare_id`),
  KEY `route_id` (`route_id`),
  KEY `zonai` (`zonai`),
  KEY `zonaf` (`zonaf`),
  CONSTRAINT `ticket_rules_ibfk_1` FOREIGN KEY (`fare_id`) REFERENCES `tickets` (`fare_id`),
  CONSTRAINT `ticket_rules_ibfk_2` FOREIGN KEY (`route_id`) REFERENCES `routes` (`route_id`),
  CONSTRAINT `ticket_rules_ibfk_3` FOREIGN KEY (`zonai`) REFERENCES `zones` (`zone_id`),
  CONSTRAINT `ticket_rules_ibfk_4` FOREIGN KEY (`zonaf`) REFERENCES `zones` (`zone_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ticket_rules`
--

LOCK TABLES `ticket_rules` WRITE;
/*!40000 ALTER TABLE `ticket_rules` DISABLE KEYS */;
INSERT INTO `ticket_rules` VALUES ('Z2',NULL,'PRT1','PRT1'),('Z2',NULL,'PRT1','PRT2'),('Z2',NULL,'PRT1','PRT3'),('Z2',NULL,'PRT1','VNG1'),('Z2',NULL,'PRT2','PRT1'),('Z2',NULL,'PRT2','PRT2'),('Z2',NULL,'PRT2','MTS1'),('Z2',NULL,'PRT2','MAI1'),('Z2',NULL,'PRT2','PRT3'),('Z2',NULL,'PRT2','VNG1'),('Z2',NULL,'MTS1','PRT2'),('Z2',NULL,'MTS1','MTS1'),('Z2',NULL,'MTS1','MAI1'),('Z2',NULL,'MAI1','PRT2'),('Z2',NULL,'MAI1','MTS1'),('Z2',NULL,'MAI1','MAI1'),('Z2',NULL,'MAI1','PRT3'),('Z2',NULL,'MAI1','MAI4'),('Z2',NULL,'MAI1','VCD8'),('Z2',NULL,'MAI1','MAI2'),('Z2',NULL,'PRT3','PRT1'),('Z2',NULL,'PRT3','PRT2'),('Z2',NULL,'PRT3','MAI1'),('Z2',NULL,'PRT3','PRT3'),('Z2',NULL,'PRT3','GDM1'),('Z2',NULL,'PRT3','MAI4'),('Z2',NULL,'PRT3','VNG1'),('Z2',NULL,'GDM1','PRT3'),('Z2',NULL,'GDM1','GDM1'),('Z2',NULL,'GDM1','MAI4'),('Z2',NULL,'MAI4','MAI1'),('Z2',NULL,'MAI4','PRT3'),('Z2',NULL,'MAI4','GDM1'),('Z2',NULL,'MAI4','MAI4'),('Z3',NULL,'MAI4','MAI2'),('Z2','B','VCD8','MAI1'),('Z2',NULL,'VCD8','VCD8'),('Z2','B','VCD8','MAI2'),('Z2',NULL,'VCD8','VCD3'),('Z2',NULL,'MAI2','MAI1'),('Z4',NULL,'MAI2','MAI4'),('Z2',NULL,'MAI2','VCD8'),('Z2',NULL,'MAI2','MAI2'),('Z2',NULL,'VCD3','VCD8'),('Z2',NULL,'VCD3','VCD3'),('Z2',NULL,'VCD3','PV_VC'),('Z2',NULL,'PV_VC','VCD3'),('Z2',NULL,'PV_VC','PV_VC'),('Z2',NULL,'VNG1','PRT1'),('Z2',NULL,'VNG1','PRT2'),('Z2',NULL,'VNG1','PRT3'),('Z2',NULL,'VNG1','VNG1'),('Z3',NULL,'PRT1','MTS1'),('Z3',NULL,'PRT1','MAI1'),('Z3',NULL,'PRT1','GDM1'),('Z3',NULL,'PRT1','MAI4'),('Z3',NULL,'PRT2','GDM1'),('Z3',NULL,'PRT2','MAI4'),('Z3',NULL,'PRT2','VCD8'),('Z3',NULL,'PRT2','MAI2'),('Z3',NULL,'MTS1','PRT1'),('Z3',NULL,'MTS1','PRT3'),('Z3',NULL,'MTS1','MAI4'),('Z3',NULL,'MTS1','VCD8'),('Z3',NULL,'MTS1','MAI2'),('Z3',NULL,'MTS1','VNG1'),('Z3',NULL,'MAI1','PRT1'),('Z3',NULL,'MAI1','GDM1'),('Z3',NULL,'MAI1','VCD3'),('Z3',NULL,'MAI1','VNG1'),('Z3',NULL,'PRT3','MTS1'),('Z3',NULL,'PRT3','VCD8'),('Z3',NULL,'PRT3','MAI2'),('Z3',NULL,'GDM1','PRT1'),('Z3',NULL,'GDM1','PRT2'),('Z3',NULL,'GDM1','MAI1'),('Z3',NULL,'GDM1','MAI2'),('Z3',NULL,'GDM1','VNG1'),('Z3',NULL,'MAI4','PRT1'),('Z3',NULL,'MAI4','PRT2'),('Z3',NULL,'MAI4','MTS1'),('Z3',NULL,'MAI4','VCD8'),('Z3',NULL,'MAI4','VNG1'),('Z3',NULL,'VCD8','PRT2'),('Z3',NULL,'VCD8','MTS1'),('Z4',NULL,'VCD8','PRT3'),('Z4',NULL,'VCD8','MAI4'),('Z3',NULL,'VCD8','PV_VC'),('Z3',NULL,'MAI2','PRT2'),('Z3',NULL,'MAI2','MTS1'),('Z4',NULL,'MAI2','PRT3'),('Z4',NULL,'MAI2','GDM1'),('Z3',NULL,'MAI2','VCD3'),('Z3','B','VCD3','MAI1'),('Z3','B','VCD3','MAI2'),('Z3',NULL,'PV_VC','VCD8'),('Z3',NULL,'VNG1','MTS1'),('Z3',NULL,'VNG1','MAI1'),('Z3',NULL,'VNG1','GDM1'),('Z3',NULL,'VNG1','MAI4'),('Z4',NULL,'PRT1','VCD8'),('Z4',NULL,'PRT1','MAI2'),('Z4',NULL,'PRT2','VCD3'),('Z4',NULL,'MTS1','GDM1'),('Z4',NULL,'MTS1','VCD3'),('Z4',NULL,'MAI1','PV_VC'),('Z4',NULL,'PRT3','VCD3'),('Z4',NULL,'GDM1','MTS1'),('Z4',NULL,'GDM1','VCD8'),('Z4',NULL,'MAI4','VCD3'),('Z4',NULL,'VCD8','PRT1'),('Z4',NULL,'VCD8','GDM1'),('Z4',NULL,'VCD8','VNG1'),('Z4',NULL,'MAI2','PRT1'),('Z4',NULL,'MAI2','PV_VC'),('Z4',NULL,'MAI2','VNG1'),('Z4',NULL,'VCD3','PRT2'),('Z4',NULL,'VCD3','MTS1'),('Z5',NULL,'VCD3','PRT3'),('Z5',NULL,'VCD3','MAI4'),('Z5','B','PV_VC','MAI1'),('Z5','B','PV_VC','MAI2'),('Z4',NULL,'VNG1','VCD8'),('Z4',NULL,'VNG1','MAI2'),('Z5',NULL,'PRT1','VCD3'),('Z5',NULL,'PRT2','PV_VC'),('Z5',NULL,'MTS1','PV_VC'),('Z5',NULL,'PRT3','PV_VC'),('Z5',NULL,'GDM1','VCD3'),('Z5',NULL,'MAI4','PV_VC'),('Z5',NULL,'VCD3','PRT1'),('Z5',NULL,'VCD3','GDM1'),('Z5',NULL,'VCD3','VNG1'),('Z5',NULL,'PV_VC','PRT2'),('Z5',NULL,'PV_VC','MTS1'),('Z6',NULL,'PV_VC','PRT3'),('Z6',NULL,'PV_VC','MAI4'),('Z5',NULL,'VNG1','VCD3'),('Z6',NULL,'PRT1','PV_VC'),('Z6',NULL,'GDM1','PV_VC'),('Z6',NULL,'PV_VC','PRT1'),('Z6',NULL,'PV_VC','GDM1'),('Z6',NULL,'PV_VC','VNG1'),('Z6',NULL,'VNG1','PV_VC'),('Z3','Bex','VCD8','MAI1'),('Z3','Bex','VCD8','MAI2'),('Z4','Bex','VCD3','MAI1'),('Z4','Bex','VCD3','MAI2'),('Z5','Bex','PV_VC','MAI1'),('Z5','Bex','PV_VC','MAI2');
/*!40000 ALTER TABLE `ticket_rules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tickets`
--

DROP TABLE IF EXISTS `tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tickets` (
  `fare_id` char(2) NOT NULL,
  `price` decimal(3,2) NOT NULL,
  `currency_type` char(3) NOT NULL,
  `payment_method` int NOT NULL,
  PRIMARY KEY (`fare_id`),
  UNIQUE KEY `fare_id` (`fare_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tickets`
--

LOCK TABLES `tickets` WRITE;
/*!40000 ALTER TABLE `tickets` DISABLE KEYS */;
INSERT INTO `tickets` VALUES ('Z2',1.20,'EUR',1),('Z3',1.60,'EUR',1),('Z4',2.00,'EUR',1),('Z5',2.40,'EUR',1),('Z6',2.80,'EUR',1),('Z7',3.20,'EUR',1),('Z8',3.60,'EUR',1),('Z9',4.00,'EUR',1);
/*!40000 ALTER TABLE `tickets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zones`
--

DROP TABLE IF EXISTS `zones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `zones` (
  `zone_id` varchar(8) NOT NULL,
  `concelho` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`zone_id`),
  UNIQUE KEY `zone_id` (`zone_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zones`
--

LOCK TABLES `zones` WRITE;
/*!40000 ALTER TABLE `zones` DISABLE KEYS */;
INSERT INTO `zones` VALUES ('GDM1','Gondomar'),('MAI1','Maia'),('MAI2','Maia'),('MAI4','Maia'),('MTS1','Matosinhos'),('PRT1','Porto'),('PRT2','Porto'),('PRT3','Porto'),('PV_VC','Póvoa de Varzim'),('VCD3','Vila do Conde'),('VCD8','Vila do Conde'),('VNG1','Vila Nova de Gaia');
/*!40000 ALTER TABLE `zones` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2022-12-27 21:10:30
