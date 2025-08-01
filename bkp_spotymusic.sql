-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: spotymusic_114
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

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
-- Table structure for table `album`
--

DROP TABLE IF EXISTS `album`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `album` (
  `IdAlbum` int(11) NOT NULL AUTO_INCREMENT,
  `TituloAlbum` varchar(40) NOT NULL,
  `AnoLancamento` year(4) NOT NULL,
  `fk_Artista` int(11) DEFAULT NULL,
  PRIMARY KEY (`IdAlbum`),
  KEY `fk_Artista` (`fk_Artista`),
  CONSTRAINT `album_ibfk_1` FOREIGN KEY (`fk_Artista`) REFERENCES `artista` (`idArtista`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `album`
--

LOCK TABLES `album` WRITE;
/*!40000 ALTER TABLE `album` DISABLE KEYS */;
INSERT INTO `album` VALUES (1,'BRAVE NEW WORLD',2000,1),(2,'Powerslave',1984,1),(3,'1989',2014,2),(4,'Midnights',2022,2),(5,'Kind of Blue',1959,3),(6,'Bitches Brew',1970,3),(7,'Live at the Regal',1965,4),(8,'Completely Well',1969,4),(9,'To Pimp a Butterfly',2015,5),(10,'DAMN.',2017,5),(11,'Symphony No. 5',1950,6),(12,'Symphony No. 9',1950,6),(13,'Mass in B Minor',1920,7),(14,'St Matthew Passion',1910,7),(15,'Exodus',1977,8),(16,'Legend',1984,8),(17,'Zeca Pagodinho',1986,9),(18,'Deixa a Vida Me Levar',2002,9),(19,'At Folsom Prison',1968,10),(20,'American IV: The Man Comes Around',2002,10);
/*!40000 ALTER TABLE `album` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER INSERIR_ALBUM
AFTER INSERT ON Album
FOR EACH ROW
BEGIN 
	INSERT INTO BKPALBUM (TituloAlbum, AnoLancamento, fk_ARTISTA)
    VALUES (NEW.TituloAlbum, NEW.AnoLancamento, new.fk_ARTISTA);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `artista`
--

DROP TABLE IF EXISTS `artista`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `artista` (
  `idArtista` int(11) NOT NULL AUTO_INCREMENT,
  `NomeArtista` varchar(30) NOT NULL,
  `fk_genero` int(11) DEFAULT NULL,
  PRIMARY KEY (`idArtista`),
  KEY `fk_genero` (`fk_genero`),
  CONSTRAINT `artista_ibfk_1` FOREIGN KEY (`fk_genero`) REFERENCES `genero` (`IdGenero`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `artista`
--

LOCK TABLES `artista` WRITE;
/*!40000 ALTER TABLE `artista` DISABLE KEYS */;
INSERT INTO `artista` VALUES (1,'IRON MAIDEN',1),(2,'Taylor Swift',2),(3,'Miles Davis',3),(4,'B.B. King',4),(5,'Kendrick Lamar',5),(6,'Ludwig van Beethoven',6),(7,'Bach',7),(8,'Bob Marley',8),(9,'Zeca Pagodinho',9),(10,'Johnny Cash',10);
/*!40000 ALTER TABLE `artista` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER INSERIR_ARTISTA
AFTER INSERT ON Artista
FOR EACH ROW
BEGIN 
	INSERT INTO BKPARTISTA (NomeArtista, fk_GENERO)
    VALUES (NEW.NomeArtista, new.fk_GENERO);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `bkpalbum`
--

DROP TABLE IF EXISTS `bkpalbum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bkpalbum` (
  `IDBKPALBUM` int(11) NOT NULL AUTO_INCREMENT,
  `TituloAlbum` varchar(40) NOT NULL,
  `AnoLancamento` year(4) NOT NULL,
  `fk_ARTISTA` int(11) DEFAULT NULL,
  PRIMARY KEY (`IDBKPALBUM`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bkpalbum`
--

LOCK TABLES `bkpalbum` WRITE;
/*!40000 ALTER TABLE `bkpalbum` DISABLE KEYS */;
INSERT INTO `bkpalbum` VALUES (1,'BRAVE NEW WORLD',2000,1),(2,'Powerslave',1984,1),(3,'1989',2014,2),(4,'Midnights',2022,2),(5,'Kind of Blue',1959,3),(6,'Bitches Brew',1970,3),(7,'Live at the Regal',1965,4),(8,'Completely Well',1969,4),(9,'To Pimp a Butterfly',2015,5),(10,'DAMN.',2017,5),(11,'Symphony No. 5',1950,6),(12,'Symphony No. 9',1950,6),(13,'Mass in B Minor',1920,7),(14,'St Matthew Passion',1910,7),(15,'Exodus',1977,8),(16,'Legend',1984,8),(17,'Zeca Pagodinho',1986,9),(18,'Deixa a Vida Me Levar',2002,9),(19,'At Folsom Prison',1968,10),(20,'American IV: The Man Comes Around',2002,10);
/*!40000 ALTER TABLE `bkpalbum` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bkpartista`
--

DROP TABLE IF EXISTS `bkpartista`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bkpartista` (
  `IDBKPARTISTA` int(11) NOT NULL AUTO_INCREMENT,
  `NomeArtista` varchar(30) NOT NULL,
  `fk_GENERO` int(11) DEFAULT NULL,
  PRIMARY KEY (`IDBKPARTISTA`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bkpartista`
--

LOCK TABLES `bkpartista` WRITE;
/*!40000 ALTER TABLE `bkpartista` DISABLE KEYS */;
INSERT INTO `bkpartista` VALUES (1,'IRON MAIDEN',1),(2,'Taylor Swift',2),(3,'Miles Davis',3),(4,'B.B. King',4),(5,'Kendrick Lamar',5),(6,'Ludwig van Beethoven',6),(7,'Bach',7),(8,'Bob Marley',8),(9,'Zeca Pagodinho',9),(10,'Johnny Cash',10);
/*!40000 ALTER TABLE `bkpartista` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bkpcompositores`
--

DROP TABLE IF EXISTS `bkpcompositores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bkpcompositores` (
  `IDBKPCOMPOSITORES` int(11) NOT NULL AUTO_INCREMENT,
  `NomeCompositor` varchar(40) NOT NULL,
  `SobreNomeCompositor` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`IDBKPCOMPOSITORES`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bkpcompositores`
--

LOCK TABLES `bkpcompositores` WRITE;
/*!40000 ALTER TABLE `bkpcompositores` DISABLE KEYS */;
INSERT INTO `bkpcompositores` VALUES (1,'Bruce','Dickinson'),(2,'Adrian','Smith'),(3,'Taylor','Swift'),(4,'Taylor','Swift'),(5,'Miles','Davis'),(6,'Miles','Davis'),(7,'Riley','King'),(8,'Riley','King'),(9,'Kendrick','Lamar'),(10,'Kendrick','Lamar'),(11,'Ludwig','Beethoven'),(12,'Ludwig','Beethoven'),(13,'Johann','Bach'),(14,'Johann','Bach'),(15,'Bob','Marley'),(16,'Bob','Marley'),(17,'Zeca','Pagodinho'),(18,'Zeca','Pagodinho'),(19,'Johnny','Cash'),(20,'Johnny','Cash');
/*!40000 ALTER TABLE `bkpcompositores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bkpgenero`
--

DROP TABLE IF EXISTS `bkpgenero`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bkpgenero` (
  `IDBKPGENERO` int(11) NOT NULL AUTO_INCREMENT,
  `NomeGenero` varchar(30) NOT NULL,
  PRIMARY KEY (`IDBKPGENERO`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bkpgenero`
--

LOCK TABLES `bkpgenero` WRITE;
/*!40000 ALTER TABLE `bkpgenero` DISABLE KEYS */;
INSERT INTO `bkpgenero` VALUES (1,'ROCK'),(2,'Pop'),(3,'Jazz'),(4,'Blues'),(5,'Hip Hop'),(6,'Música Clássica'),(7,'Música Sacra'),(8,'Reggae'),(9,'Samba'),(10,'Country');
/*!40000 ALTER TABLE `bkpgenero` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bkpmusica`
--

DROP TABLE IF EXISTS `bkpmusica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bkpmusica` (
  `IDBKPMUSICA` int(11) NOT NULL AUTO_INCREMENT,
  `Duracao` time NOT NULL,
  `NomeMusica` varchar(50) NOT NULL,
  `fk_ALBUM` int(11) DEFAULT NULL,
  `fk_COMPOSITOR` int(11) DEFAULT NULL,
  PRIMARY KEY (`IDBKPMUSICA`)
) ENGINE=InnoDB AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bkpmusica`
--

LOCK TABLES `bkpmusica` WRITE;
/*!40000 ALTER TABLE `bkpmusica` DISABLE KEYS */;
INSERT INTO `bkpmusica` VALUES (1,'00:06:18','Brave New World',1,1),(2,'00:04:35','The Wicker Man',1,1),(3,'00:06:01','Ghost of the Navigator',1,2),(4,'00:07:00','Blood Brothers',1,1),(5,'00:05:03','The Mercenary',1,1),(6,'00:07:26','Dream of Mirrors',1,2),(7,'00:00:48','Return of the Jedi',1,1),(8,'00:06:45','The Nomad',1,1),(9,'00:06:42','Out of the Silent Planet',1,2),(10,'00:03:46','Rainmaker',1,2),(11,'00:04:31','Aces High',2,1),(12,'00:06:04','2 Minutes to Midnight',2,2),(13,'00:04:12','Losfer Words (Big \'Orra)',2,1),(14,'00:04:09','Flash of the Blade',2,2),(15,'00:05:52','The Duellists',2,1),(16,'00:04:17','Back in the Village',2,1),(17,'00:06:46','Powerslave',2,1),(18,'00:13:45','Rime of the Ancient Mariner',2,1),(19,'00:06:23','Where Eagles Dare',2,2),(20,'00:05:20','King of Twilight',2,2),(21,'00:03:55','Welcome to New York',3,3),(22,'00:04:31','Blank Space',3,3),(23,'00:03:41','Style',3,3),(24,'00:04:11','Out of the Woods',3,3),(25,'00:03:37','All Too Well',3,3),(26,'00:04:01','Shake It Off',3,3),(27,'00:04:25','I Wish You Would',3,3),(28,'00:03:52','Bad Blood',3,3),(29,'00:03:55','Wildest Dreams',3,3),(30,'00:03:40','Clean',3,3),(31,'00:03:29','Lavender Haze',4,3),(32,'00:03:31','Maroon',4,3),(33,'00:03:28','Anti-Hero',4,3),(34,'00:03:48','Snow on the Beach',4,3),(35,'00:04:02','You\'re on Your Own, Kid',4,3),(36,'00:03:54','Midnight Rain',4,3),(37,'00:03:40','Question...?',4,3),(38,'00:03:24','Vigilante Shit',4,3),(39,'00:03:39','Bejeweled',4,3),(40,'00:04:07','Labyrinth',4,3),(41,'00:04:35','So What',5,4),(42,'00:09:22','Freddie Freeloader',5,4),(43,'00:09:43','Blue in Green',5,4),(44,'00:05:37','All Blues',5,4),(45,'00:11:33','Flamenco Sketches',5,4),(46,'00:07:17','Freddie Freeloader (alt)',5,4),(47,'00:06:55','Blue Rondo',5,4),(48,'00:05:15','Solar',5,4),(49,'00:07:30','Freddie Jam',5,4),(50,'00:06:00','Miles Groove',5,4),(51,'00:27:00','Pharaoh\'s Dance',6,4),(52,'00:20:00','Bitches Brew',6,4),(53,'00:11:00','Spanish Key',6,4),(54,'00:12:00','Sanctuary',6,4),(55,'00:15:00','John McLaughlin',6,4),(56,'00:10:00','Miles Davis Jam',6,4),(57,'00:08:00','In a Silent Way',6,4),(58,'00:09:00','Miles Davis Reprise',6,4),(59,'00:05:00','Jazz Jam',6,4),(60,'00:07:00','Classic Miles',6,4),(61,'00:05:00','Every Day I Have the Blues',7,5),(62,'00:04:30','Sweet Little Angel',7,5),(63,'00:03:40','How Blue Can You Get',7,5),(64,'00:06:00','Woke Up This Morning',7,5),(65,'00:04:50','Please Love Me',7,5),(66,'00:05:20','3 O\'Clock Blues',7,5),(67,'00:06:10','Goin\' Down Slow',7,5),(68,'00:04:15','You Upset Me Baby',7,5),(69,'00:05:30','Don\'t Answer the Door',7,5),(70,'00:04:05','You Know I Love You',7,5),(71,'00:03:15','I Got Some Help I Don\'t Need',8,5),(72,'00:04:25','Reconsider Baby',8,5),(73,'00:05:10','Walking Dr. Bill',8,5),(74,'00:06:00','Hummingbird',8,5),(75,'00:04:50','You Done Lost Your Good Thing Now',8,5),(76,'00:04:05','Nothing to Lose',8,5),(77,'00:03:55','Neighborhood Affair',8,5),(78,'00:05:20','Help the Poor',8,5),(79,'00:04:40','Blind Love',8,5),(80,'00:03:35','Same Old Blues',8,5),(81,'00:04:30','Wesley\'s Theory',9,6),(82,'00:05:12','For Free?',9,6),(83,'00:04:10','King Kunta',9,6),(84,'00:03:53','Institutionalized',9,6),(85,'00:04:28','These Walls',9,6),(86,'00:03:45','U',9,6),(87,'00:04:15','Alright',9,6),(88,'00:04:00','For Sale?',9,6),(89,'00:04:55','Momma',9,6),(90,'00:05:05','Hood Politics',9,6),(91,'00:04:30','BLOOD.',10,6),(92,'00:03:55','DNA.',10,6),(93,'00:04:12','YAH.',10,6),(94,'00:03:56','ELEMENT.',10,6),(95,'00:04:30','FEEL.',10,6),(96,'00:04:45','LOYALTY.',10,6),(97,'00:03:50','PRIDE.',10,6),(98,'00:04:15','HUMBLE.',10,6),(99,'00:04:00','LUST.',10,6),(100,'00:04:10','XXX.',10,6),(101,'00:07:20','Allegro con brio',11,7),(102,'00:10:15','Andante con moto',11,7),(103,'00:08:30','Scherzo: Allegro',11,7),(104,'00:09:45','Adagio cantabile',11,7),(105,'00:06:55','Rondo: Allegro',11,7),(106,'00:07:40','Tema e Variazioni',11,7),(107,'00:11:00','Finale: Presto',11,7),(108,'00:09:10','Introduzione',11,7),(109,'00:06:50','Allegretto',11,7),(110,'00:08:20','Coda',11,7),(111,'00:08:30','Allegro ma non troppo',12,7),(112,'00:10:05','Scherzo: Molto vivace',12,7),(113,'00:09:15','Adagio molto e cantabile',12,7),(114,'00:07:55','Presto - Allegro assai',12,7),(115,'00:06:30','Ode to Joy',12,7),(116,'00:08:20','Finale: Choral',12,7),(117,'00:07:45','Molto vivace',12,7),(118,'00:09:10','Maestoso',12,7),(119,'00:08:00','Andante con moto',12,7),(120,'00:06:55','Allegretto scherzando',12,7),(121,'00:05:20','Kyrie Eleison',13,8),(122,'00:06:10','Gloria in Excelsis Deo',13,8),(123,'00:07:00','Credo in unum Deum',13,8),(124,'00:05:45','Sanctus',13,8),(125,'00:06:50','Benedictus',13,8),(126,'00:04:55','Agnus Dei',13,8),(127,'00:07:15','Et in Spiritum Sanctum',13,8),(128,'00:05:30','Qui Tollis Peccata Mundi',13,8),(129,'00:06:05','Domine Deus',13,8),(130,'00:07:20','Cum Sancto Spiritu',13,8),(131,'00:07:00','Kommt, ihr Töchter, helft mir klagen',14,8),(132,'00:08:25','Blute nur, du liebes Herz',14,8),(133,'00:06:50','Erbarme dich',14,8),(134,'00:05:55','Ich will bei meinem Jesu wachen',14,8),(135,'00:07:10','Mache dich, mein Herze, rein',14,8),(136,'00:06:20','Kreuzige, kreuzige',14,8),(137,'00:07:35','Wir setzen uns mit Tränen nieder',14,8),(138,'00:05:40','Es ist vollbracht',14,8),(139,'00:07:00','Ich folge dir gleichfalls',14,8),(140,'00:06:45','Wir müssen durch viel Trübsal',14,8),(141,'00:07:40','Natural Mystic',15,9),(142,'00:04:11','So Much Trouble in the World',15,9),(143,'00:04:02','Exodus',15,9),(144,'00:04:17','Jamming',15,9),(145,'00:03:54','Waiting in Vain',15,9),(146,'00:03:33','Turn Your Lights Down Low',15,9),(147,'00:04:15','Three Little Birds',15,9),(148,'00:03:45','One Love / People Get Ready',15,9),(149,'00:03:50','Guiltiness',15,9),(150,'00:03:20','Coming in from the Cold',15,9),(151,'00:03:53','Is This Love',16,9),(152,'00:04:11','No Woman, No Cry',16,9),(153,'00:03:35','Could You Be Loved',16,9),(154,'00:03:30','Three Little Birds',16,9),(155,'00:04:12','Buffalo Soldier',16,9),(156,'00:03:45','Get Up, Stand Up',16,9),(157,'00:04:05','Stir It Up',16,9),(158,'00:04:20','Waiting in Vain',16,9),(159,'00:03:55','Redemption Song',16,9),(160,'00:04:08','One Love / People Get Ready',16,9),(161,'00:04:05','Deixa a Vida Me Levar',17,10),(162,'00:03:58','Caviar',17,10),(163,'00:04:30','Verdade',17,10),(164,'00:05:00','Judia de Mim',17,10),(165,'00:03:45','Maneiras',17,10),(166,'00:04:15','Vai Vadiar',17,10),(167,'00:03:55','Agoniza Mas Não Morre',17,10),(168,'00:04:20','Pagode da Dona Dora',17,10),(169,'00:03:35','Foi Um Rio Que Passou em Minha Vida',17,10),(170,'00:04:00','Espelho',17,10),(171,'00:03:58','Deixa a Vida Me Levar',18,10),(172,'00:04:05','Dia de Sol',18,10),(173,'00:03:50','Pagode da Vila',18,10),(174,'00:04:10','Hoje Eu Quero Sambar',18,10),(175,'00:03:40','Samba do Arnesto',18,10),(176,'00:04:15','Coração Radiante',18,10),(177,'00:03:55','Velha Senhora',18,10),(178,'00:04:20','Deixa a Vida Me Levar (versão ao vivo)',18,10),(179,'00:03:35','É o Amor',18,10),(180,'00:04:00','Garota Sangue Bom',18,10),(181,'00:02:45','Folsom Prison Blues',19,11),(182,'00:03:20','Dark as the Dungeon',19,11),(183,'00:02:55','I Still Miss Someone',19,11),(184,'00:03:05','Cocaine Blues',19,11),(185,'00:03:10','25 Minutes to Go',19,11),(186,'00:02:50','Orange Blossom Special',19,11),(187,'00:02:30','The Long Black Veil',19,11),(188,'00:03:15','Jackson',19,11),(189,'00:03:40','Give My Love to Rose',19,11),(190,'00:03:00','Green, Green Grass of Home',19,11),(191,'00:04:35','Hurt',20,11),(192,'00:02:55','God’s Gonna Cut You Down',20,11),(193,'00:03:45','The Man Comes Around',20,11),(194,'00:03:15','Personal Jesus',20,11),(195,'00:04:10','Bridge Over Troubled Water',20,11),(196,'00:03:20','I Hung My Head',20,11),(197,'00:04:05','Give My Love to Rose',20,11),(198,'00:03:30','First Time Ever I Saw Your Face',20,11),(199,'00:03:50','Danny Boy',20,11),(200,'00:04:00','Tennessee Stud',20,11);
/*!40000 ALTER TABLE `bkpmusica` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bkpmusica_playlist`
--

DROP TABLE IF EXISTS `bkpmusica_playlist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bkpmusica_playlist` (
  `Fk_MUSICA` int(11) DEFAULT NULL,
  `Fk_PLAYLIST` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bkpmusica_playlist`
--

LOCK TABLES `bkpmusica_playlist` WRITE;
/*!40000 ALTER TABLE `bkpmusica_playlist` DISABLE KEYS */;
INSERT INTO `bkpmusica_playlist` VALUES (1,1),(3,1),(21,1),(41,1),(61,1),(81,1),(101,1),(121,1),(141,1),(161,1),(2,2),(6,2),(22,2),(42,2),(62,2),(82,2),(102,2),(122,2),(142,2),(162,2),(4,3),(9,3),(23,3),(43,3),(63,3),(83,3),(103,3),(123,3),(143,3),(163,3),(5,4),(12,4),(24,4),(44,4),(64,4),(84,4),(104,4),(124,4),(144,4),(164,4);
/*!40000 ALTER TABLE `bkpmusica_playlist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bkpplaylists`
--

DROP TABLE IF EXISTS `bkpplaylists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bkpplaylists` (
  `IDBKPPLAYLISTS` int(11) NOT NULL AUTO_INCREMENT,
  `Playlist` varchar(40) NOT NULL,
  PRIMARY KEY (`IDBKPPLAYLISTS`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bkpplaylists`
--

LOCK TABLES `bkpplaylists` WRITE;
/*!40000 ALTER TABLE `bkpplaylists` DISABLE KEYS */;
INSERT INTO `bkpplaylists` VALUES (1,'PLAYLIST1'),(2,'PLAYLIST2'),(3,'PLAYLIST3'),(4,'PLAYLIST4');
/*!40000 ALTER TABLE `bkpplaylists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `compositores`
--

DROP TABLE IF EXISTS `compositores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `compositores` (
  `IdCompositor` int(11) NOT NULL AUTO_INCREMENT,
  `NomeCompositor` varchar(40) NOT NULL,
  `SobreNomeCompositor` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`IdCompositor`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compositores`
--

LOCK TABLES `compositores` WRITE;
/*!40000 ALTER TABLE `compositores` DISABLE KEYS */;
INSERT INTO `compositores` VALUES (1,'Bruce','Dickinson'),(2,'Adrian','Smith'),(3,'Taylor','Swift'),(4,'Taylor','Swift'),(5,'Miles','Davis'),(6,'Miles','Davis'),(7,'Riley','King'),(8,'Riley','King'),(9,'Kendrick','Lamar'),(10,'Kendrick','Lamar'),(11,'Ludwig','Beethoven'),(12,'Ludwig','Beethoven'),(13,'Johann','Bach'),(14,'Johann','Bach'),(15,'Bob','Marley'),(16,'Bob','Marley'),(17,'Zeca','Pagodinho'),(18,'Zeca','Pagodinho'),(19,'Johnny','Cash'),(20,'Johnny','Cash');
/*!40000 ALTER TABLE `compositores` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER INSERIR_COMPOSITORES
AFTER INSERT ON compositores
FOR EACH ROW
BEGIN 
	INSERT INTO BKPCOMPOSITORES (NomeCompositor, SobreNomeCompositor)
    VALUES (NEW.NomeCompositor, NEW.SobreNomeCompositor);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `delete_bkbmusica`
--

DROP TABLE IF EXISTS `delete_bkbmusica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `delete_bkbmusica` (
  `IDDELETE_BKBMUSICA` int(11) NOT NULL AUTO_INCREMENT,
  `Duracao` time NOT NULL,
  `NomeMusica` varchar(50) NOT NULL,
  `fk_ALBUM` int(11) DEFAULT NULL,
  `fk_COMPOSITOR` int(11) DEFAULT NULL,
  PRIMARY KEY (`IDDELETE_BKBMUSICA`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `delete_bkbmusica`
--

LOCK TABLES `delete_bkbmusica` WRITE;
/*!40000 ALTER TABLE `delete_bkbmusica` DISABLE KEYS */;
/*!40000 ALTER TABLE `delete_bkbmusica` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `genero`
--

DROP TABLE IF EXISTS `genero`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genero` (
  `IdGenero` int(11) NOT NULL AUTO_INCREMENT,
  `NomeGenero` varchar(30) NOT NULL,
  PRIMARY KEY (`IdGenero`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `genero`
--

LOCK TABLES `genero` WRITE;
/*!40000 ALTER TABLE `genero` DISABLE KEYS */;
INSERT INTO `genero` VALUES (1,'ROCK'),(2,'Pop'),(3,'Jazz'),(4,'Blues'),(5,'Hip Hop'),(6,'Música Clássica'),(7,'Música Sacra'),(8,'Reggae'),(9,'Samba'),(10,'Country');
/*!40000 ALTER TABLE `genero` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER INSERIR_GENERO
AFTER INSERT ON genero
FOR EACH ROW
BEGIN 
	INSERT INTO BKPGENERO VALUES(NULL, NEW.NomeGenero);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `musica`
--

DROP TABLE IF EXISTS `musica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `musica` (
  `IdMusica` int(11) NOT NULL AUTO_INCREMENT,
  `Duracao` time NOT NULL,
  `NomeMusica` varchar(50) NOT NULL,
  `fk_Album` int(11) DEFAULT NULL,
  `fk_Compositor` int(11) DEFAULT NULL,
  PRIMARY KEY (`IdMusica`),
  KEY `fk_Album` (`fk_Album`),
  KEY `fk_Compositor` (`fk_Compositor`),
  CONSTRAINT `musica_ibfk_1` FOREIGN KEY (`fk_Album`) REFERENCES `album` (`IdAlbum`) ON DELETE CASCADE,
  CONSTRAINT `musica_ibfk_2` FOREIGN KEY (`fk_Compositor`) REFERENCES `compositores` (`IdCompositor`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `musica`
--

LOCK TABLES `musica` WRITE;
/*!40000 ALTER TABLE `musica` DISABLE KEYS */;
INSERT INTO `musica` VALUES (1,'00:06:18','Brave New World',1,1),(2,'00:04:35','The Wicker Man',1,1),(3,'00:06:01','Ghost of the Navigator',1,2),(4,'00:07:00','Blood Brothers',1,1),(5,'00:05:03','The Mercenary',1,1),(6,'00:07:26','Dream of Mirrors',1,2),(7,'00:00:48','Return of the Jedi',1,1),(8,'00:06:45','The Nomad',1,1),(9,'00:06:42','Out of the Silent Planet',1,2),(10,'00:03:46','Rainmaker',1,2),(11,'00:04:31','Aces High',2,1),(12,'00:06:04','2 Minutes to Midnight',2,2),(13,'00:04:12','Losfer Words (Big \'Orra)',2,1),(14,'00:04:09','Flash of the Blade',2,2),(15,'00:05:52','The Duellists',2,1),(16,'00:04:17','Back in the Village',2,1),(17,'00:06:46','Powerslave',2,1),(18,'00:13:45','Rime of the Ancient Mariner',2,1),(19,'00:06:23','Where Eagles Dare',2,2),(20,'00:05:20','King of Twilight',2,2),(21,'00:03:55','Welcome to New York',3,3),(22,'00:04:31','Blank Space',3,3),(23,'00:03:41','Style',3,3),(24,'00:04:11','Out of the Woods',3,3),(25,'00:03:37','All Too Well',3,3),(26,'00:04:01','Shake It Off',3,3),(27,'00:04:25','I Wish You Would',3,3),(28,'00:03:52','Bad Blood',3,3),(29,'00:03:55','Wildest Dreams',3,3),(30,'00:03:40','Clean',3,3),(31,'00:03:29','Lavender Haze',4,3),(32,'00:03:31','Maroon',4,3),(33,'00:03:28','Anti-Hero',4,3),(34,'00:03:48','Snow on the Beach',4,3),(35,'00:04:02','You\'re on Your Own, Kid',4,3),(36,'00:03:54','Midnight Rain',4,3),(37,'00:03:40','Question...?',4,3),(38,'00:03:24','Vigilante Shit',4,3),(39,'00:03:39','Bejeweled',4,3),(40,'00:04:07','Labyrinth',4,3),(41,'00:04:35','So What',5,4),(42,'00:09:22','Freddie Freeloader',5,4),(43,'00:09:43','Blue in Green',5,4),(44,'00:05:37','All Blues',5,4),(45,'00:11:33','Flamenco Sketches',5,4),(46,'00:07:17','Freddie Freeloader (alt)',5,4),(47,'00:06:55','Blue Rondo',5,4),(48,'00:05:15','Solar',5,4),(49,'00:07:30','Freddie Jam',5,4),(50,'00:06:00','Miles Groove',5,4),(51,'00:27:00','Pharaoh\'s Dance',6,4),(52,'00:20:00','Bitches Brew',6,4),(53,'00:11:00','Spanish Key',6,4),(54,'00:12:00','Sanctuary',6,4),(55,'00:15:00','John McLaughlin',6,4),(56,'00:10:00','Miles Davis Jam',6,4),(57,'00:08:00','In a Silent Way',6,4),(58,'00:09:00','Miles Davis Reprise',6,4),(59,'00:05:00','Jazz Jam',6,4),(60,'00:07:00','Classic Miles',6,4),(61,'00:05:00','Every Day I Have the Blues',7,5),(62,'00:04:30','Sweet Little Angel',7,5),(63,'00:03:40','How Blue Can You Get',7,5),(64,'00:06:00','Woke Up This Morning',7,5),(65,'00:04:50','Please Love Me',7,5),(66,'00:05:20','3 O\'Clock Blues',7,5),(67,'00:06:10','Goin\' Down Slow',7,5),(68,'00:04:15','You Upset Me Baby',7,5),(69,'00:05:30','Don\'t Answer the Door',7,5),(70,'00:04:05','You Know I Love You',7,5),(71,'00:03:15','I Got Some Help I Don\'t Need',8,5),(72,'00:04:25','Reconsider Baby',8,5),(73,'00:05:10','Walking Dr. Bill',8,5),(74,'00:06:00','Hummingbird',8,5),(75,'00:04:50','You Done Lost Your Good Thing Now',8,5),(76,'00:04:05','Nothing to Lose',8,5),(77,'00:03:55','Neighborhood Affair',8,5),(78,'00:05:20','Help the Poor',8,5),(79,'00:04:40','Blind Love',8,5),(80,'00:03:35','Same Old Blues',8,5),(81,'00:04:30','Wesley\'s Theory',9,6),(82,'00:05:12','For Free?',9,6),(83,'00:04:10','King Kunta',9,6),(84,'00:03:53','Institutionalized',9,6),(85,'00:04:28','These Walls',9,6),(86,'00:03:45','U',9,6),(87,'00:04:15','Alright',9,6),(88,'00:04:00','For Sale?',9,6),(89,'00:04:55','Momma',9,6),(90,'00:05:05','Hood Politics',9,6),(91,'00:04:30','BLOOD.',10,6),(92,'00:03:55','DNA.',10,6),(93,'00:04:12','YAH.',10,6),(94,'00:03:56','ELEMENT.',10,6),(95,'00:04:30','FEEL.',10,6),(96,'00:04:45','LOYALTY.',10,6),(97,'00:03:50','PRIDE.',10,6),(98,'00:04:15','HUMBLE.',10,6),(99,'00:04:00','LUST.',10,6),(100,'00:04:10','XXX.',10,6),(101,'00:07:20','Allegro con brio',11,7),(102,'00:10:15','Andante con moto',11,7),(103,'00:08:30','Scherzo: Allegro',11,7),(104,'00:09:45','Adagio cantabile',11,7),(105,'00:06:55','Rondo: Allegro',11,7),(106,'00:07:40','Tema e Variazioni',11,7),(107,'00:11:00','Finale: Presto',11,7),(108,'00:09:10','Introduzione',11,7),(109,'00:06:50','Allegretto',11,7),(110,'00:08:20','Coda',11,7),(111,'00:08:30','Allegro ma non troppo',12,7),(112,'00:10:05','Scherzo: Molto vivace',12,7),(113,'00:09:15','Adagio molto e cantabile',12,7),(114,'00:07:55','Presto - Allegro assai',12,7),(115,'00:06:30','Ode to Joy',12,7),(116,'00:08:20','Finale: Choral',12,7),(117,'00:07:45','Molto vivace',12,7),(118,'00:09:10','Maestoso',12,7),(119,'00:08:00','Andante con moto',12,7),(120,'00:06:55','Allegretto scherzando',12,7),(121,'00:05:20','Kyrie Eleison',13,8),(122,'00:06:10','Gloria in Excelsis Deo',13,8),(123,'00:07:00','Credo in unum Deum',13,8),(124,'00:05:45','Sanctus',13,8),(125,'00:06:50','Benedictus',13,8),(126,'00:04:55','Agnus Dei',13,8),(127,'00:07:15','Et in Spiritum Sanctum',13,8),(128,'00:05:30','Qui Tollis Peccata Mundi',13,8),(129,'00:06:05','Domine Deus',13,8),(130,'00:07:20','Cum Sancto Spiritu',13,8),(131,'00:07:00','Kommt, ihr Töchter, helft mir klagen',14,8),(132,'00:08:25','Blute nur, du liebes Herz',14,8),(133,'00:06:50','Erbarme dich',14,8),(134,'00:05:55','Ich will bei meinem Jesu wachen',14,8),(135,'00:07:10','Mache dich, mein Herze, rein',14,8),(136,'00:06:20','Kreuzige, kreuzige',14,8),(137,'00:07:35','Wir setzen uns mit Tränen nieder',14,8),(138,'00:05:40','Es ist vollbracht',14,8),(139,'00:07:00','Ich folge dir gleichfalls',14,8),(140,'00:06:45','Wir müssen durch viel Trübsal',14,8),(141,'00:07:40','Natural Mystic',15,9),(142,'00:04:11','So Much Trouble in the World',15,9),(143,'00:04:02','Exodus',15,9),(144,'00:04:17','Jamming',15,9),(145,'00:03:54','Waiting in Vain',15,9),(146,'00:03:33','Turn Your Lights Down Low',15,9),(147,'00:04:15','Three Little Birds',15,9),(148,'00:03:45','One Love / People Get Ready',15,9),(149,'00:03:50','Guiltiness',15,9),(150,'00:03:20','Coming in from the Cold',15,9),(151,'00:03:53','Is This Love',16,9),(152,'00:04:11','No Woman, No Cry',16,9),(153,'00:03:35','Could You Be Loved',16,9),(154,'00:03:30','Three Little Birds',16,9),(155,'00:04:12','Buffalo Soldier',16,9),(156,'00:03:45','Get Up, Stand Up',16,9),(157,'00:04:05','Stir It Up',16,9),(158,'00:04:20','Waiting in Vain',16,9),(159,'00:03:55','Redemption Song',16,9),(160,'00:04:08','One Love / People Get Ready',16,9),(161,'00:04:05','Deixa a Vida Me Levar',17,10),(162,'00:03:58','Caviar',17,10),(163,'00:04:30','Verdade',17,10),(164,'00:05:00','Judia de Mim',17,10),(165,'00:03:45','Maneiras',17,10),(166,'00:04:15','Vai Vadiar',17,10),(167,'00:03:55','Agoniza Mas Não Morre',17,10),(168,'00:04:20','Pagode da Dona Dora',17,10),(169,'00:03:35','Foi Um Rio Que Passou em Minha Vida',17,10),(170,'00:04:00','Espelho',17,10),(171,'00:03:58','Deixa a Vida Me Levar',18,10),(172,'00:04:05','Dia de Sol',18,10),(173,'00:03:50','Pagode da Vila',18,10),(174,'00:04:10','Hoje Eu Quero Sambar',18,10),(175,'00:03:40','Samba do Arnesto',18,10),(176,'00:04:15','Coração Radiante',18,10),(177,'00:03:55','Velha Senhora',18,10),(178,'00:04:20','Deixa a Vida Me Levar (versão ao vivo)',18,10),(179,'00:03:35','É o Amor',18,10),(180,'00:04:00','Garota Sangue Bom',18,10),(181,'00:02:45','Folsom Prison Blues',19,11),(182,'00:03:20','Dark as the Dungeon',19,11),(183,'00:02:55','I Still Miss Someone',19,11),(184,'00:03:05','Cocaine Blues',19,11),(185,'00:03:10','25 Minutes to Go',19,11),(186,'00:02:50','Orange Blossom Special',19,11),(187,'00:02:30','The Long Black Veil',19,11),(188,'00:03:15','Jackson',19,11),(189,'00:03:40','Give My Love to Rose',19,11),(190,'00:03:00','Green, Green Grass of Home',19,11),(191,'00:04:35','Hurt',20,11),(192,'00:02:55','God’s Gonna Cut You Down',20,11),(193,'00:03:45','The Man Comes Around',20,11),(194,'00:03:15','Personal Jesus',20,11),(195,'00:04:10','Bridge Over Troubled Water',20,11),(196,'00:03:20','I Hung My Head',20,11),(197,'00:04:05','Give My Love to Rose',20,11),(198,'00:03:30','First Time Ever I Saw Your Face',20,11),(199,'00:03:50','Danny Boy',20,11),(200,'00:04:00','Tennessee Stud',20,11);
/*!40000 ALTER TABLE `musica` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER INSERIR_MUSICA
AFTER INSERT ON Musica
FOR EACH ROW
BEGIN 
	INSERT INTO BKPMUSICA (Duracao, NomeMusica, fk_ALBUM, fk_COMPOSITOR)
    VALUES (NEW.Duracao, NEW.NomeMusica, new.fk_ALBUM, new.fk_COMPOSITOR);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER DELETE_BKBMUSICA
BEFORE DELETE ON Musica 
FOR EACH ROW
BEGIN 
	INSERT INTO DELETE_BKBMUSICA (Duracao, NomeMusica, fk_ALBUM, fk_COMPOSITOR)
    VALUES (old.Duracao, old.NomeMusica, OLD.fk_ALBUM, OLD.fk_COMPOSITOR);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `musica_playlist`
--

DROP TABLE IF EXISTS `musica_playlist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `musica_playlist` (
  `Fk_Musica` int(11) NOT NULL,
  `Fk_Playlist` int(11) NOT NULL,
  PRIMARY KEY (`Fk_Musica`,`Fk_Playlist`),
  KEY `Fk_Playlist` (`Fk_Playlist`),
  CONSTRAINT `musica_playlist_ibfk_1` FOREIGN KEY (`Fk_Musica`) REFERENCES `musica` (`IdMusica`) ON DELETE CASCADE,
  CONSTRAINT `musica_playlist_ibfk_2` FOREIGN KEY (`Fk_Playlist`) REFERENCES `playlists` (`IdPlaylist`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `musica_playlist`
--

LOCK TABLES `musica_playlist` WRITE;
/*!40000 ALTER TABLE `musica_playlist` DISABLE KEYS */;
INSERT INTO `musica_playlist` VALUES (1,1),(2,2),(3,1),(4,3),(5,4),(6,2),(9,3),(12,4),(21,1),(22,2),(23,3),(24,4),(41,1),(42,2),(43,3),(44,4),(61,1),(62,2),(63,3),(64,4),(81,1),(82,2),(83,3),(84,4),(101,1),(102,2),(103,3),(104,4),(121,1),(122,2),(123,3),(124,4),(141,1),(142,2),(143,3),(144,4),(161,1),(162,2),(163,3),(164,4);
/*!40000 ALTER TABLE `musica_playlist` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER INSERIR_BKPMUSICA_PLAYLIST
AFTER INSERT ON Musica_Playlist
FOR EACH ROW
BEGIN 
	INSERT INTO BKPMUSICA_PLAYLIST (Fk_MUSICA, Fk_PLAYLIST)
    VALUES (new.Fk_MUSICA, new.Fk_PLAYLIST);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `playlists`
--

DROP TABLE IF EXISTS `playlists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `playlists` (
  `IdPlaylist` int(11) NOT NULL AUTO_INCREMENT,
  `Playlist` varchar(40) NOT NULL,
  PRIMARY KEY (`IdPlaylist`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `playlists`
--

LOCK TABLES `playlists` WRITE;
/*!40000 ALTER TABLE `playlists` DISABLE KEYS */;
INSERT INTO `playlists` VALUES (1,'PLAYLIST1'),(2,'PLAYLIST2'),(3,'PLAYLIST3'),(4,'PLAYLIST4');
/*!40000 ALTER TABLE `playlists` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER INSERIR_PLAYLISTS
AFTER INSERT ON Playlists
FOR EACH ROW
BEGIN 
	INSERT INTO BKPPLAYLISTS (Playlist)
    VALUES (NEW.Playlist);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Dumping events for database 'spotymusic_114'
--

--
-- Dumping routines for database 'spotymusic_114'
--
/*!50003 DROP PROCEDURE IF EXISTS `P_INSERIR_ALBUM` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `P_INSERIR_ALBUM`(TA varchar (40), AL year, FKA INT)
begin
INSERT INTO ALBUM 
VALUES 
(null, TA, AL, FKA);
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `P_INSERIR_ARTISTA` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `P_INSERIR_ARTISTA`(NA varchar (30), FKG INT)
begin
INSERT INTO ARTISTA 
VALUES 
(null, NA, FKG);
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `P_INSERIR_COMPOSITORES` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `P_INSERIR_COMPOSITORES`(NC varchar (40), SN varchar (40))
begin
INSERT INTO COMPOSITORES 
VALUES 
(null, NC, SN);
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `P_INSERIR_GENERO` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `P_INSERIR_GENERO`(n VARCHAR (30))
begin
INSERT INTO GENERO 
VALUES 
(null, N);
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `P_INSERIR_MUSICA` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `P_INSERIR_MUSICA`(D time, NM varchar (40), FKAL INT, FKCOM INT)
begin
INSERT INTO MUSICA 
VALUES 
(null, D, NM, FKAl, FKCOM);
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `P_INSERIR_MUSICA_PLAYLIST` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `P_INSERIR_MUSICA_PLAYLIST`(FKM INT, FKPLAY INT)
begin
INSERT INTO MUSICA_PLAYLIST
VALUES 
(FKM, FKPLAY);
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `P_INSERIR_PLAYLISTS` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `P_INSERIR_PLAYLISTS`(PLAY varchar (50))
begin
INSERT INTO PLAYLISTS 
VALUES 
(null, PLAY);
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-07-31 17:20:58
