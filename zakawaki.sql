-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: smartbooking
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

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
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `auth_group_permissions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',2,'add_permission'),(6,'Can change permission',2,'change_permission'),(7,'Can delete permission',2,'delete_permission'),(8,'Can view permission',2,'view_permission'),(9,'Can add group',3,'add_group'),(10,'Can change group',3,'change_group'),(11,'Can delete group',3,'delete_group'),(12,'Can view group',3,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add session',6,'add_session'),(22,'Can change session',6,'change_session'),(23,'Can delete session',6,'delete_session'),(24,'Can view session',6,'view_session'),(25,'Can add room',7,'add_room'),(26,'Can change room',7,'change_room'),(27,'Can delete room',7,'delete_room'),(28,'Can view room',7,'view_room'),(29,'Can add reservation',8,'add_reservation'),(30,'Can change reservation',8,'change_reservation'),(31,'Can delete reservation',8,'delete_reservation'),(32,'Can view reservation',8,'view_reservation'),(33,'Can add invoice',9,'add_invoice'),(34,'Can change invoice',9,'change_invoice'),(35,'Can delete invoice',9,'delete_invoice'),(36,'Can view invoice',9,'view_invoice'),(37,'Can add reserva',10,'add_reserva'),(38,'Can change reserva',10,'change_reserva'),(39,'Can delete reserva',10,'delete_reserva'),(40,'Can view reserva',10,'view_reserva'),(41,'Can add habitacion',11,'add_habitacion'),(42,'Can change habitacion',11,'change_habitacion'),(43,'Can delete habitacion',11,'delete_habitacion'),(44,'Can view habitacion',11,'view_habitacion');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$720000$2UyHsqsvdiMmmv9IVkfCOS$ueYPcz0KBlrwYiEy7VJXMkQ+K6NHCvfnEaM4kowF6KM=','2025-08-19 01:22:25.382858',1,'jose','jose','jose','jjionjose900@gmail.com',1,1,'2025-08-17 09:08:46.065817'),(2,'pbkdf2_sha256$720000$7ZXEAffJakkc5imeyuxpeV$LFpsy/XOPCX54AtcAGkF8tT9Hnv7M1bX99xjpMo5J94=',NULL,0,'demo','','','',0,1,'2025-08-17 10:47:22.977527'),(3,'pbkdf2_sha256$720000$lAPDR53D9OPvAqMj1W6YKa$H2lErB9va8cPUNnUehMQvUn4sAiHw92sO16ZaAD9AYM=','2025-08-17 16:31:04.194431',0,'zakawaki','jose','rivera','ence00@gmail.com55',0,1,'2025-08-17 16:30:45.004754'),(4,'pbkdf2_sha256$720000$0iGplNufGm3Fp8wracAKBn$QGtWsaqQSLwftZt5rnEzZkioGyzw3vXLcyA48JdgKFo=','2025-08-19 00:46:32.459468',0,'joseee','kola','encarnacion','encarnacionjose900@gmail.com',0,1,'2025-08-19 00:46:31.686734'),(5,'pbkdf2_sha256$720000$PRaMQPCug08CrlG8V71oNm$EUur92HVn6sbuaKvLNbxyJS7gyKwy60N4DFI0UXALdk=','2025-08-19 00:46:58.436135',0,'jjjj','eeee','eee','encarnacionjose900@gmail.com',0,1,'2025-08-19 00:46:57.700926'),(6,'pbkdf2_sha256$720000$hDSWGrzoX1D5Lt6iygDGB5$7wSyUqI6VSKANZluR0wNRFHt1cJuBLVP2nfl2PjnOVo=','2025-08-19 00:55:22.986271',0,'jsoejs','jseoose','eee','encarnacionjose900@gmail.com',0,1,'2025-08-19 00:55:22.213607'),(7,'pbkdf2_sha256$720000$fmz0eBhQDtCNAryI7IhSnW$DOPdqdHWNt6Mq3VneTBgFp6OsWK20JXCh7W/Hs2IFsg=','2025-08-19 00:56:29.294741',0,'jsoejose','seosjoe','123','encarnacionjose900@gmail.com',0,1,'2025-08-19 00:56:28.444430'),(8,'pbkdf2_sha256$720000$TddVxV3Vg0HMfYCCxmzsnU$zKt7dweIXAwW2iRhSsUfghw1lOHj/joAoqD1m9S6AiA=','2025-08-19 01:14:18.994683',0,'josee','josee','josee','ence00@gmail.com',0,1,'2025-08-19 01:14:04.097296'),(9,'pbkdf2_sha256$720000$Bfe9tCjMEofmb0M49D2vDE$cFjzTiOu+ahAMmUa0EbOWs1othCbkhZJfJCebGzDVK4=','2025-08-19 01:17:16.624439',0,'joseeeeee','joseeee','eeeee','encarnacionnjose900@gmail.com',0,1,'2025-08-19 01:17:15.569790');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `auth_user_groups` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `billing_invoice`
--

DROP TABLE IF EXISTS `billing_invoice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `billing_invoice` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `number` varchar(20) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `paid` tinyint(1) NOT NULL,
  `reservation_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `number` (`number`),
  UNIQUE KEY `reservation_id` (`reservation_id`),
  CONSTRAINT `billing_invoice_reservation_id_82716edd_fk_bookings_` FOREIGN KEY (`reservation_id`) REFERENCES `bookings_reservation` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `billing_invoice`
--

LOCK TABLES `billing_invoice` WRITE;
/*!40000 ALTER TABLE `billing_invoice` DISABLE KEYS */;
INSERT INTO `billing_invoice` VALUES (1,'INV-000001',150.00,'2025-08-17 10:48:42.786191',0,1),(2,'INV-000002',150.00,'2025-08-17 17:36:36.013631',1,2),(3,'INV-000003',480.00,'2025-08-17 17:36:57.784105',1,3),(4,'INV-000004',100.00,'2025-08-17 23:03:36.683263',1,4),(5,'INV-000005',100.00,'2025-08-18 21:09:09.857487',1,5),(6,'INV-000006',100.00,'2025-08-18 21:48:10.983362',1,6),(7,'INV-000007',1650.00,'2025-08-18 23:11:34.524671',1,7),(8,'INV-000008',450.00,'2025-08-18 23:19:41.135663',0,8),(9,'INV-000009',840.00,'2025-08-19 01:15:24.133359',0,9),(10,'INV-000010',80.00,'2025-08-19 01:18:12.289615',1,10);
/*!40000 ALTER TABLE `billing_invoice` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bookings_reservation`
--

DROP TABLE IF EXISTS `bookings_reservation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bookings_reservation` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `check_in` date NOT NULL,
  `check_out` date NOT NULL,
  `guests` int(10) unsigned NOT NULL CHECK (`guests` >= 0),
  `created_at` datetime(6) NOT NULL,
  `status` varchar(20) NOT NULL,
  `room_id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `bookings_reservation_room_id_de336418_fk_hotel_room_id` (`room_id`),
  KEY `bookings_reservation_user_id_98650a96_fk_auth_user_id` (`user_id`),
  CONSTRAINT `bookings_reservation_room_id_de336418_fk_hotel_room_id` FOREIGN KEY (`room_id`) REFERENCES `hotel_room` (`id`),
  CONSTRAINT `bookings_reservation_user_id_98650a96_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookings_reservation`
--

LOCK TABLES `bookings_reservation` WRITE;
/*!40000 ALTER TABLE `bookings_reservation` DISABLE KEYS */;
INSERT INTO `bookings_reservation` VALUES (1,'2025-08-20','2025-08-23',2,'2025-08-17 10:48:42.781199','CONFIRMADA',1,2),(2,'2025-08-17','2025-08-20',1,'2025-08-17 17:36:36.004122','CANCELADA',1,1),(3,'2025-08-17','2025-08-21',2,'2025-08-17 17:36:57.768482','CANCELADA',3,1),(4,'2025-08-18','2025-08-20',1,'2025-08-17 23:03:36.668755','CANCELADA',1,1),(5,'2025-08-25','2025-08-27',2,'2025-08-18 21:09:09.839860','CANCELADA',1,1),(6,'2025-09-04','2025-09-06',1,'2025-08-18 21:48:10.971351','CANCELADA',1,1),(7,'2025-09-06','2025-10-09',1,'2025-08-18 23:11:34.509043','CANCELADA',1,1),(8,'2025-09-04','2025-09-13',1,'2025-08-18 23:19:41.117815','CANCELADA',1,1),(9,'2025-08-19','2025-08-26',1,'2025-08-19 01:15:24.117353','CANCELADA',3,1),(10,'2025-09-04','2025-09-05',1,'2025-08-19 01:18:12.271614','CANCELADA',2,1);
/*!40000 ALTER TABLE `bookings_reservation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(3,'auth','group'),(2,'auth','permission'),(4,'auth','user'),(9,'billing','invoice'),(11,'bookings','habitacion'),(10,'bookings','reserva'),(8,'bookings','reservation'),(5,'contenttypes','contenttype'),(7,'hotel','room'),(6,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `django_migrations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2025-08-16 20:55:09.688409'),(2,'auth','0001_initial','2025-08-16 20:55:10.270335'),(3,'admin','0001_initial','2025-08-16 20:55:10.418770'),(4,'admin','0002_logentry_remove_auto_add','2025-08-16 20:55:10.430285'),(5,'admin','0003_logentry_add_action_flag_choices','2025-08-16 20:55:10.450356'),(6,'contenttypes','0002_remove_content_type_name','2025-08-16 20:55:10.540766'),(7,'auth','0002_alter_permission_name_max_length','2025-08-16 20:55:10.592442'),(8,'auth','0003_alter_user_email_max_length','2025-08-16 20:55:10.614684'),(9,'auth','0004_alter_user_username_opts','2025-08-16 20:55:10.622979'),(10,'auth','0005_alter_user_last_login_null','2025-08-16 20:55:10.674504'),(11,'auth','0006_require_contenttypes_0002','2025-08-16 20:55:10.674504'),(12,'auth','0007_alter_validators_add_error_messages','2025-08-16 20:55:10.688030'),(13,'auth','0008_alter_user_username_max_length','2025-08-16 20:55:10.707858'),(14,'auth','0009_alter_user_last_name_max_length','2025-08-16 20:55:10.723918'),(15,'auth','0010_alter_group_name_max_length','2025-08-16 20:55:10.737860'),(16,'auth','0011_update_proxy_permissions','2025-08-16 20:55:10.749098'),(17,'auth','0012_alter_user_first_name_max_length','2025-08-16 20:55:10.765621'),(18,'sessions','0001_initial','2025-08-16 20:55:10.791649'),(19,'hotel','0001_initial','2025-08-17 09:11:53.369756'),(20,'bookings','0001_initial','2025-08-17 09:11:53.509467'),(21,'billing','0001_initial','2025-08-17 09:11:53.629882'),(22,'hotel','0002_room_capacity','2025-08-17 10:48:37.123123'),(23,'billing','0002_initial','2025-08-18 21:06:44.452826');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES ('5d31wyqq9w4xs5poou4980zknwe9yyya','.eJxVjDsOwjAQBe_iGlnr7yaU9DmDtfHaOIAcKU4qxN1JpBTQvpl5bxFoW0vYWlrCxOIqlLj8biPFZ6oH4AfV-yzjXNdlGuWhyJM2OcycXrfT_Tso1Mpeg0WdvcnJQzTZkgUkq5lVn6OJXQJ0xNChd25XjMHMgEkxuuyc6bX4fAHWKTdI:1uoB3R:2a8W24YHYNf3wLVnG4DmhlU4vEkhclJco0cfVrdsvt4','2025-09-02 01:22:25.386432'),('b8wainpxl9l965rp8127mchc27gsftyf','e30:1ungnr:uX2oJGRMOWV2U-yPM0hzJ_uSoZd8gdHgswbeBg-GUpY','2025-08-31 17:04:19.317189'),('lh72fbnwrcr2beeboksobqbbv6dy422h','.eJxVjDsOwjAQBe_iGlnr7yaU9DmDtfHaOIAcKU4qxN1JpBTQvpl5bxFoW0vYWlrCxOIqlLj8biPFZ6oH4AfV-yzjXNdlGuWhyJM2OcycXrfT_Tso1Mpeg0WdvcnJQzTZkgUkq5lVn6OJXQJ0xNChd25XjMHMgEkxuuyc6bX4fAHWKTdI:1uo86r:7jQS2TnXDLmP9N5jZWrM_CXbK7X9GqHILVs3-Uy-UrA','2025-09-01 22:13:45.538340'),('n0qxyddg23dkiljmunw0gf192f20z7ti','.eJxVjDsOwjAQBe_iGlnr7yaU9DmDtfHaOIAcKU4qxN1JpBTQvpl5bxFoW0vYWlrCxOIqlLj8biPFZ6oH4AfV-yzjXNdlGuWhyJM2OcycXrfT_Tso1Mpeg0WdvcnJQzTZkgUkq5lVn6OJXQJ0xNChd25XjMHMgEkxuuyc6bX4fAHWKTdI:1uo85r:iNM9KIU7nzqgo_uD1WTjtxFlNVufV7r14sU7PiYikYw','2025-09-01 22:12:43.583112'),('o1fftg67zcfx9iyp6imxorkzttom05gs','.eJxVjDsOwjAQBe_iGlnr7yaU9DmDtfHaOIAcKU4qxN1JpBTQvpl5bxFoW0vYWlrCxOIqlLj8biPFZ6oH4AfV-yzjXNdlGuWhyJM2OcycXrfT_Tso1Mpeg0WdvcnJQzTZkgUkq5lVn6OJXQJ0xNChd25XjMHMgEkxuuyc6bX4fAHWKTdI:1uo82t:OGXdnuMsq6WTYXrdsq5h4S5-XRbcfxPZL6_EC64D6Yg','2025-09-01 22:09:39.589115'),('usfyz0bu3osdlvg67k82v04bqykkqfet','e30:1ungsp:LtBeR_kF81ez9q4ca1EnkE8JsEluWdLD6ejg3ldGNw8','2025-08-31 17:09:27.291982'),('uwr54t7vipw5xemlj05dvo6a5g05oogm','e30:1ungkf:q0ZByDoEGLhEdGjte9KWIz4f_6JCyq_9zU6s_ZVpEGc','2025-08-31 17:01:01.222664'),('yffo98d6sgbgazww00y5f508jokzz9b3','.eJxVjDsOwjAQBe_iGlnr7yaU9DmDtfHaOIAcKU4qxN1JpBTQvpl5bxFoW0vYWlrCxOIqlLj8biPFZ6oH4AfV-yzjXNdlGuWhyJM2OcycXrfT_Tso1Mpeg0WdvcnJQzTZkgUkq5lVn6OJXQJ0xNChd25XjMHMgEkxuuyc6bX4fAHWKTdI:1uo84F:ua7eYQKT8nPUr4htroAdFkctUW61K_V5Eipdsitxmwg','2025-09-01 22:11:03.091135');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hotel_room`
--

DROP TABLE IF EXISTS `hotel_room`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `hotel_room` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `number` varchar(10) NOT NULL,
  `room_type` varchar(3) NOT NULL,
  `price_per_night` decimal(10,2) NOT NULL,
  `description` longtext NOT NULL,
  `active` tinyint(1) NOT NULL,
  `capacity` int(10) unsigned NOT NULL CHECK (`capacity` >= 0),
  PRIMARY KEY (`id`),
  UNIQUE KEY `number` (`number`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hotel_room`
--

LOCK TABLES `hotel_room` WRITE;
/*!40000 ALTER TABLE `hotel_room` DISABLE KEYS */;
INSERT INTO `hotel_room` VALUES (1,'101','STD',50.00,'Cama Queen.',1,2),(2,'102','DLX',80.00,'Cama King, vista.',1,3),(3,'201','STE',120.00,'Suite familiar.',1,4);
/*!40000 ALTER TABLE `hotel_room` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-18 22:23:18
