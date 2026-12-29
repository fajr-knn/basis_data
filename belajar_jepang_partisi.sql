/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.20-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: belajar_jepang_partisi
-- ------------------------------------------------------
-- Server version	10.11.20-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `kelas`
--

DROP TABLE IF EXISTS `kelas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `kelas` (
  `id_kelas` int(11) NOT NULL AUTO_INCREMENT,
  `nama_kelas` varchar(100) NOT NULL,
  `level_kelas` varchar(5) NOT NULL,
  `nama_pengajar` varchar(100) NOT NULL,
  `hari` varchar(20) DEFAULT NULL,
  `jam_mulai` time DEFAULT NULL,
  `jam_selesai` time DEFAULT NULL,
  PRIMARY KEY (`id_kelas`,`level_kelas`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
 PARTITION BY LIST  COLUMNS(`level_kelas`)
(PARTITION `p_pemula` VALUES IN ('N5','N4') ENGINE = InnoDB,
 PARTITION `p_menengah` VALUES IN ('N3','N2') ENGINE = InnoDB,
 PARTITION `p_mahir` VALUES IN ('N1') ENGINE = InnoDB);
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kelas`
--

LOCK TABLES `kelas` WRITE;
/*!40000 ALTER TABLE `kelas` DISABLE KEYS */;
INSERT INTO `kelas` VALUES
(1,'Bahasa Jepang Dasar A','N5','Tanaka Sensei','Senin','08:00:00','10:00:00'),
(2,'Bahasa Jepang Dasar B','N5','Tanaka Sensei','Rabu','08:00:00','10:00:00'),
(3,'Percakapan Dasar','N4','Sato Sensei','Selasa','10:00:00','12:00:00'),
(4,'Tata Bahasa Menengah','N3','Yamada Sensei','Kamis','13:00:00','15:00:00'),
(5,'Persiapan JLPT N2','N2','Suzuki Sensei','Jumat','13:00:00','15:00:00'),
(6,'Bahasa Jepang Lanjutan','N1','Takahashi Sensei','Sabtu','09:00:00','11:00:00');
/*!40000 ALTER TABLE `kelas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kosakata`
--

DROP TABLE IF EXISTS `kosakata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `kosakata` (
  `id_kosakata` int(11) NOT NULL AUTO_INCREMENT,
  `id_materi` int(11) NOT NULL,
  `kata_jepang` varchar(100) NOT NULL,
  `romaji` varchar(100) NOT NULL,
  `arti` varchar(150) NOT NULL,
  `contoh_kalimat` text DEFAULT NULL,
  PRIMARY KEY (`id_kosakata`,`kata_jepang`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
 PARTITION BY KEY (`kata_jepang`)
PARTITIONS 4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kosakata`
--

LOCK TABLES `kosakata` WRITE;
/*!40000 ALTER TABLE `kosakata` DISABLE KEYS */;
INSERT INTO `kosakata` VALUES
(1,1,'こんにちは','konnichiwa','halo / selamat siang','Konnichiwa, genki desu ka.'),
(3,2,'たべる','taberu','makan','Ramen o taberu.'),
(5,3,'がっこう','gakkou','sekolah','Gakkou e ikimasu.'),
(7,4,'せんせい','sensei','guru / dosen','Sensei ni shitsumon shimasu.'),
(4,2,'みず','mizu','air','Mizu o nomimasu.'),
(6,3,'ともだち','tomodachi','teman','Tomodachi to benkyou shimasu.'),
(8,4,'ほん','hon','buku','Nihongo no hon o yomimasu.'),
(2,1,'ありがとう','arigatou','terima kasih','Tetsudatte kurete arigatou.');
/*!40000 ALTER TABLE `kosakata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nilai`
--

DROP TABLE IF EXISTS `nilai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `nilai` (
  `id_nilai` int(11) NOT NULL AUTO_INCREMENT,
  `id_pelajar` int(11) NOT NULL,
  `id_tes` int(11) NOT NULL,
  `skor` decimal(5,2) NOT NULL,
  `tanggal_input` date NOT NULL,
  PRIMARY KEY (`id_nilai`,`id_pelajar`),
  UNIQUE KEY `uq_pelajar_tes` (`id_pelajar`,`id_tes`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
 PARTITION BY HASH (`id_pelajar`)
PARTITIONS 6;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nilai`
--

LOCK TABLES `nilai` WRITE;
/*!40000 ALTER TABLE `nilai` DISABLE KEYS */;
INSERT INTO `nilai` VALUES
(6,6,2,95.00,'2026-12-10'),
(1,1,1,88.50,'2026-12-01'),
(7,7,2,82.75,'2026-12-10'),
(2,2,1,91.00,'2026-12-01'),
(8,8,2,87.50,'2026-12-10'),
(3,3,1,76.25,'2026-12-01'),
(4,4,1,84.00,'2026-12-01'),
(5,5,2,90.50,'2026-12-10');
/*!40000 ALTER TABLE `nilai` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pelajar`
--

DROP TABLE IF EXISTS `pelajar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pelajar` (
  `id_pelajar` int(11) NOT NULL AUTO_INCREMENT,
  `nama_pelajar` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `no_hp` varchar(15) DEFAULT NULL,
  `level_saat_ini` enum('N5','N4','N3','N2','N1') DEFAULT 'N5',
  `tanggal_daftar` date NOT NULL,
  PRIMARY KEY (`id_pelajar`,`tanggal_daftar`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
 PARTITION BY RANGE (year(`tanggal_daftar`))
(PARTITION `p2024` VALUES LESS THAN (2025) ENGINE = InnoDB,
 PARTITION `p2025` VALUES LESS THAN (2026) ENGINE = InnoDB,
 PARTITION `p2026` VALUES LESS THAN (2027) ENGINE = InnoDB,
 PARTITION `p2027` VALUES LESS THAN (2028) ENGINE = InnoDB,
 PARTITION `p_max` VALUES LESS THAN MAXVALUE ENGINE = InnoDB);
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pelajar`
--

LOCK TABLES `pelajar` WRITE;
/*!40000 ALTER TABLE `pelajar` DISABLE KEYS */;
INSERT INTO `pelajar` VALUES
(1,'Andi Pratama','andi@mail.com','081234567801','N4','2024-03-10'),
(2,'Budi Santoso','budi@mail.com','081234567802','N3','2024-11-22'),
(3,'Citra Lestari','citra@mail.com','081234567803','N5','2025-02-14'),
(4,'Dina Rahma','dina@mail.com','081234567804','N4','2025-09-05'),
(5,'Eko Wijaya','eko@mail.com','081234567805','N5','2026-01-18'),
(6,'Fajar Kurniawan','fajar@mail.com','081234567806','N3','2026-06-20'),
(7,'Gita Permata','gita@mail.com','081234567807','N2','2026-10-12'),
(8,'Hadi Saputra','hadi@mail.com','081234567808','N1','2027-01-08');
/*!40000 ALTER TABLE `pelajar` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-29 21:43:27
