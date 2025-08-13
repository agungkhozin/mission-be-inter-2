-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: localhost    Database: mission_db
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.22-MariaDB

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
-- Table structure for table `genres`
--

DROP TABLE IF EXISTS `genres`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genres` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `genres`
--

LOCK TABLES `genres` WRITE;
/*!40000 ALTER TABLE `genres` DISABLE KEYS */;
INSERT INTO `genres` VALUES (1,'Aksi'),(2,'Animasi'),(3,'Anime'),(4,'Drama'),(5,'Fantasi'),(6,'Fiksi Ilmiah'),(7,'Horor'),(8,'Keluarga'),(9,'Komedi'),(10,'Kriminal'),(11,'Misteri'),(12,'Musikal'),(13,'Olahraga'),(14,'Petualangan'),(15,'Remaja'),(16,'Romantis'),(17,'Superhero'),(18,'Survival'),(19,'Thriller'),(20,'Zombie');
/*!40000 ALTER TABLE `genres` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movie_genres`
--

DROP TABLE IF EXISTS `movie_genres`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movie_genres` (
  `movie_id` int(11) NOT NULL,
  `genre_id` int(11) NOT NULL,
  PRIMARY KEY (`movie_id`,`genre_id`),
  KEY `genre_id` (`genre_id`),
  CONSTRAINT `movie_genres_ibfk_1` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`movie_id`) ON DELETE CASCADE,
  CONSTRAINT `movie_genres_ibfk_2` FOREIGN KEY (`genre_id`) REFERENCES `genres` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movie_genres`
--

LOCK TABLES `movie_genres` WRITE;
/*!40000 ALTER TABLE `movie_genres` DISABLE KEYS */;
INSERT INTO `movie_genres` VALUES (1,4),(1,6),(1,18),(1,19),(2,4),(2,7),(2,15),(2,20),(3,1),(3,5),(3,6),(3,14),(4,1),(4,4),(4,10),(4,11),(5,2),(5,6),(5,8),(5,9),(6,1),(6,2),(6,6),(6,8),(6,9),(7,1),(7,5),(7,6),(7,17),(8,3),(8,4),(8,13),(9,1),(9,3),(9,14),(9,17),(10,4),(10,10),(10,19),(11,4),(11,16),(12,1),(12,5),(12,7),(12,14),(13,4),(13,6),(13,9),(14,1),(14,10),(14,14),(15,1),(15,6),(15,9),(15,14),(16,4),(16,5),(16,19),(17,1),(17,6),(17,14),(18,4),(18,11),(19,6),(19,7),(19,19),(20,5),(20,8),(20,12),(20,14),(21,4),(21,11),(21,19),(22,4),(22,9),(23,1),(23,6),(23,9),(23,14),(24,2),(24,8),(24,9),(24,14),(25,1),(25,5),(25,9),(25,14),(26,1),(26,8),(26,9),(26,14),(27,1),(27,2),(27,6),(27,14),(28,5),(28,8),(28,9),(28,14),(29,3),(29,4),(29,5),(29,14),(30,4),(30,9),(30,13),(31,1),(31,6),(31,14),(31,19);
/*!40000 ALTER TABLE `movie_genres` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movies`
--

DROP TABLE IF EXISTS `movies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movies` (
  `movie_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(255) NOT NULL,
  `type` varchar(50) NOT NULL,
  `age_rating` varchar(10) DEFAULT NULL,
  `duration` varchar(20) DEFAULT NULL,
  `episodes` int(11) DEFAULT NULL,
  PRIMARY KEY (`movie_id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movies`
--

LOCK TABLES `movies` WRITE;
/*!40000 ALTER TABLE `movies` DISABLE KEYS */;
INSERT INTO `movies` VALUES (1,'card Alice in Borderland','Arisu Ryohei - seorang pria muda yang tidak memiliki pekerjaan dan terobsesi dengan video game—tiba-tiba menemukan dirinya berada dalam versi Tokyo yang aneh dan kosong di mana dia dan teman-temannya harus bersaing dalam permainan berbahaya untuk bertahan hidup. Di dunia yang aneh ini, Arisu bertemu dengan Usagi, seorang wanita muda yang menjelajahi game sendirian. Setelah permainan berbahaya yang menguji batas Arisu, keduanya berangkat bersama untuk mengungkap satu demi satu misteri saat mereka mempertaruhkan nyawa dan menghadapi apa artinya hidup.','/list-film/alice.png','Serial TV','18+',NULL,16),(2,'card All of Us Are Dead','Sekelompok siswa terjebak di sekolah menengah saat wabah zombie menyebar. Mereka harus berjuang untuk bertahan hidup dan menemukan cara untuk melarikan diri dari sekolah yang terisolasi.','/list-film/allofus.png','Serial TV','18+',NULL,12),(3,'card Avatar: The Way of Water','Jake Sully dan Neytiri membentuk keluarga dan berusaha untuk menjaga mereka tetap aman. Namun, mereka harus meninggalkan rumah dan menjelajahi bagian lain dari Pandora ketika ancaman baru muncul.','/list-film/avatar.png','Film','13+','3j 12m',NULL),(4,'card The Batman','Ketika seorang pembunuh berantai mulai menargetkan Gotham, Batman harus menyelidiki dan mengungkap kebenaran di balik kejahatan yang mengancam kota. Dalam prosesnya, ia menemukan korupsi yang mengakar di Gotham dan hubungan antara keluarganya dan para penjahat.','/list-film/batman.png','Film','17+','2j 56m',NULL),(5,'card Baymax','Baymax adalah robot perawat yang diciptakan untuk membantu orang-orang yang membutuhkan perawatan medis. Dalam serial ini, Baymax berkeliling kota San Fransokyo untuk membantu orang-orang dengan berbagai masalah kesehatan dan emosional.','/list-film/baymax.png','Serial TV','SU',NULL,6),(6,'card Big Hero 6','Setelah kehilangan kakaknya, Hiro Hamada, seorang jenius robotika, bergabung dengan sekelompok teman untuk membentuk tim superhero yang berjuang melawan penjahat yang mengancam kota mereka.','/list-film/bighero.png','Film','SU','1j 42m',NULL),(7,'card Black Adam','Film superhero aksi dari DC Universe.','/list-film/blackadam.png','Film','13+','2j 5m',NULL),(8,'card Blue Lock','Anime sepak bola intens menjelang piala dunia.','/list-film/bluelock.png','Serial TV','13+',NULL,24),(9,'card My Hero Academy','Kisah para pahlawan muda dengan kekuatan luar biasa.','/list-film/bokunohero.png','Serial TV','13+',NULL,138),(10,'card The Devil All The Time','Film thriller psikologi menegangkan.','/list-film/devilalltime.png','Film','17+','2j 18m',NULL),(11,'card Dilan 1991','Drama romansa anak remaja Indonesia.','/list-film/dilan.png','Film','13+','2j 1m',NULL),(12,'card Doctor Strange In The Multiverse of Madness','Aksi Doctor Strange melintasi multiverse.','/list-film/doctorstrange.png','Film','13+','2j 6m',NULL),(13,'card Don\'t Look Up','Drama komedi tentang peringatan bencana yang diabaikan.','/list-film/dontlookup.png','Film','17+','2j 18m',NULL),(14,'card Fast and Furious X','Aksi balap mobil gila-gilaan seri ke-10.','/list-film/fastx.png','Film','13+','2j 21m',NULL),(15,'card Guardian of Galaxy Vol 3','Aksi seru para penjaga galaksi di luar angkasa.','/list-film/guardian.png','Film','13+','2j 30m',NULL),(16,'card Happiness (Drakor)','Drama Korea bertahan hidup di tengah krisis.','/list-film/happiness.png','Serial TV','17+',NULL,12),(17,'card Jurassic World Dominion','Kembalinya dino di dunia modern.','/list-film/jurassic.png','Film','13+','2j 27m',NULL),(18,'card Drakor (belum tau judulnya)','Drama Korea misterius.','/list-film/korea.png','Serial TV',NULL,NULL,NULL),(19,'card Megan','Boneka AI yang menimbulkan teror.','/list-film/megan.png','Film','17+','1j 42m',NULL),(20,'card The Little Mermaid','Petualangan putri duyung mencari dunia baru.','/list-film/mermaid.png','Film','SU','2j 15m',NULL),(21,'card Missing','Kisah pencarian orang hilang misterius.','/list-film/missing.png','Film','13+','1j 51m',NULL),(22,'card A Man Called Otto','Drama lucu sekaligus menyentuh tentang tetangga pemarah.','/list-film/otto.png','Film','13+','2j 6m',NULL),(23,'card Ant Man & Wasp: Quantumania','Aksi pahlawan mini menjelajah quantum realm.','/list-film/quantum.png','Film','13+','2j 4m',NULL),(24,'card Rio','Film animasi tentang burung biru di Brasil.','/list-film/rio.png','Film','SU','1j 36m',NULL),(25,'card Shazam','Remaja dengan kekuatan dewa-dewa petir.','/list-film/shazam.png','Film','13+','2j 12m',NULL),(26,'card Sonic 2','Kelanjutan petualangan si landak biru super cepat.','/list-film/sonic.png','Film','SU','2j 2m',NULL),(27,'card Spiderman: Multiverse?','Aksi Spiderman Miles Morales di multiverse.','/list-film/spiderman.png','Film','SU','2j 20m',NULL),(28,'card Stuart Little','Petualangan seru tikus kecil bernama Stuart.','/list-film/stuart.png','Film','SU','1j 24m',NULL),(29,'card Suzume','Anime Jepang petualangan dan fantasi.','/list-film/suzume.png','Film','13+','2j 2m',NULL),(30,'card Ted Lasso','Pelatih bola unik dengan motivasi konyol.','/list-film/tedlasso.png','Serial TV','17+',NULL,34),(31,'card The Tomorrow War','Perang melawan alien masa depan.','/list-film/tomorrow.png','Film','13+','2j 18m',NULL),(32,'card Alice in Borderland','Arisu Ryohei - seorang pria muda yang tidak memiliki pekerjaan dan terobsesi dengan video game—tiba-tiba menemukan dirinya berada dalam versi Tokyo yang aneh dan kosong di mana dia dan teman-temannya harus bersaing dalam permainan berbahaya untuk bertahan hidup. Di dunia yang aneh ini, Arisu bertemu dengan Usagi, seorang wanita muda yang menjelajahi game sendirian. Setelah permainan berbahaya yang menguji batas Arisu, keduanya berangkat bersama untuk mengungkap satu demi satu misteri saat mereka mempertaruhkan nyawa dan menghadapi apa artinya hidup.','/list-film/alice.png','Serial TV','18+','45',16);
/*!40000 ALTER TABLE `movies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ratings`
--

DROP TABLE IF EXISTS `ratings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ratings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `movie_id` int(11) DEFAULT NULL,
  `imdb` varchar(10) DEFAULT NULL,
  `rotten_tomatoes` varchar(10) DEFAULT NULL,
  `my_anime_list` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `movie_id` (`movie_id`),
  CONSTRAINT `ratings_ibfk_1` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`movie_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ratings`
--

LOCK TABLES `ratings` WRITE;
/*!40000 ALTER TABLE `ratings` DISABLE KEYS */;
INSERT INTO `ratings` VALUES (1,1,'7.7/10','86%',NULL),(2,2,'7.6/10','89%',NULL),(3,3,'7.8/10','76%',NULL),(4,4,'7.8/10','85%',NULL),(5,5,'7.2/10','93%',NULL),(6,6,'7.8/10','90%',NULL),(7,7,'6.2/10','38%',NULL),(8,8,'8.1/10',NULL,'8.35/10'),(9,9,'8.2/10',NULL,'8.4/10'),(10,10,'7.1/10','65%',NULL),(11,11,'6.5/10',NULL,NULL),(12,12,'6.9/10','73%',NULL),(13,13,'7.2/10','56%',NULL),(14,14,'5.8/10','56%',NULL),(15,15,'7.9/10','82%',NULL),(16,16,'7.7/10',NULL,NULL),(17,17,'5.6/10','29%',NULL),(18,18,NULL,NULL,NULL),(19,19,'6.3/10','93%',NULL),(20,20,'7.2/10','67%',NULL),(21,21,'7.1/10','88%',NULL),(22,22,'7.5/10','70%',NULL),(23,23,'6.0/10','46%',NULL),(24,24,'6.9/10','72%',NULL),(25,25,'7.0/10','90%',NULL),(26,26,'6.5/10','69%',NULL),(27,27,'8.5/10','95%',NULL),(28,28,'6.0/10','67%',NULL),(29,29,'7.6/10','96%','8.32/10'),(30,30,'8.8/10','92%',NULL),(31,31,'6.5/10','52%',NULL);
/*!40000 ALTER TABLE `ratings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'mission_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-13 19:55:50
