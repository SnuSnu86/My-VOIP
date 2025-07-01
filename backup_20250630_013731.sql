-- MySQL dump 10.13  Distrib 8.0.42, for Linux (x86_64)
--
-- Host: localhost    Database: jambones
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
-- Table structure for table `accounts`
--

DROP TABLE IF EXISTS `accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts` (
  `account_sid` char(36) NOT NULL,
  `service_provider_sid` char(36) NOT NULL,
  `name` varchar(64) NOT NULL,
  `sip_realm` varchar(132) DEFAULT NULL,
  `registration_hook` varchar(255) DEFAULT NULL,
  `device_calling_application_sid` char(36) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`account_sid`),
  UNIQUE KEY `accounts_name_idx` (`name`,`service_provider_sid`),
  UNIQUE KEY `accounts_sip_realm_idx` (`sip_realm`),
  KEY `accounts_service_provider_sid_idx` (`service_provider_sid`),
  KEY `accounts_is_active_idx` (`is_active`),
  CONSTRAINT `accounts_service_provider_sid_fk` FOREIGN KEY (`service_provider_sid`) REFERENCES `service_providers` (`service_provider_sid`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts`
--

LOCK TABLES `accounts` WRITE;
/*!40000 ALTER TABLE `accounts` DISABLE KEYS */;
INSERT INTO `accounts` VALUES ('9351f46a-678c-43f5-b8a6-d4eb58d131af','2a547c4c-5d5d-4f25-96a4-39f36235062d','admin account','sip.local',NULL,NULL,1,'2025-06-12 21:36:16','2025-06-12 21:36:16');
/*!40000 ALTER TABLE `accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `api_keys`
--

DROP TABLE IF EXISTS `api_keys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `api_keys` (
  `api_key_sid` char(36) NOT NULL,
  `token` varchar(255) NOT NULL,
  `account_sid` char(36) DEFAULT NULL,
  `service_provider_sid` char(36) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`api_key_sid`),
  UNIQUE KEY `api_keys_token_idx` (`token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `api_keys`
--

LOCK TABLES `api_keys` WRITE;
/*!40000 ALTER TABLE `api_keys` DISABLE KEYS */;
INSERT INTO `api_keys` VALUES ('c47d67f9-537f-11f0-958e-820607fa6951','admin-token-12345',NULL,NULL,'2025-06-27 17:54:27','2025-06-27 17:54:27');
/*!40000 ALTER TABLE `api_keys` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `applications`
--

DROP TABLE IF EXISTS `applications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `applications` (
  `application_sid` char(36) NOT NULL,
  `account_sid` char(36) NOT NULL,
  `name` varchar(64) NOT NULL,
  `call_hook` varchar(255) NOT NULL,
  `call_status_hook` varchar(255) DEFAULT NULL,
  `messaging_hook` varchar(255) DEFAULT NULL,
  `status_hook` varchar(255) DEFAULT NULL,
  `app_json` text,
  `speech_synthesis_vendor` varchar(64) DEFAULT NULL,
  `speech_synthesis_language` varchar(12) DEFAULT NULL,
  `speech_synthesis_voice` varchar(64) DEFAULT NULL,
  `speech_recognizer_vendor` varchar(64) DEFAULT NULL,
  `speech_recognizer_language` varchar(64) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`application_sid`),
  UNIQUE KEY `applications_name_idx` (`account_sid`,`name`),
  KEY `applications_account_sid_idx` (`account_sid`),
  CONSTRAINT `applications_account_sid_fk` FOREIGN KEY (`account_sid`) REFERENCES `accounts` (`account_sid`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `applications`
--

LOCK TABLES `applications` WRITE;
/*!40000 ALTER TABLE `applications` DISABLE KEYS */;
/*!40000 ALTER TABLE `applications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `permission_sid` char(36) NOT NULL,
  `name` varchar(64) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`permission_sid`),
  UNIQUE KEY `permissions_name_idx` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES ('f55e3fa1-537f-11f0-958e-820607fa6951','admin','Full administrative access','2025-06-27 17:55:49','2025-06-27 17:55:49');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `phone_numbers`
--

DROP TABLE IF EXISTS `phone_numbers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `phone_numbers` (
  `phone_number_sid` char(36) NOT NULL,
  `number` varchar(32) NOT NULL,
  `voip_carrier_sid` char(36) DEFAULT NULL,
  `account_sid` char(36) NOT NULL,
  `application_sid` char(36) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`phone_number_sid`),
  UNIQUE KEY `phone_numbers_number_idx` (`number`),
  KEY `phone_numbers_voip_carrier_sid_idx` (`voip_carrier_sid`),
  KEY `phone_numbers_account_sid_idx` (`account_sid`),
  KEY `phone_numbers_application_sid_idx` (`application_sid`),
  CONSTRAINT `phone_numbers_account_sid_fk` FOREIGN KEY (`account_sid`) REFERENCES `accounts` (`account_sid`) ON DELETE CASCADE,
  CONSTRAINT `phone_numbers_application_sid_fk` FOREIGN KEY (`application_sid`) REFERENCES `applications` (`application_sid`) ON DELETE SET NULL,
  CONSTRAINT `phone_numbers_voip_carrier_sid_fk` FOREIGN KEY (`voip_carrier_sid`) REFERENCES `voip_carriers` (`voip_carrier_sid`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phone_numbers`
--

LOCK TABLES `phone_numbers` WRITE;
/*!40000 ALTER TABLE `phone_numbers` DISABLE KEYS */;
/*!40000 ALTER TABLE `phone_numbers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_providers`
--

DROP TABLE IF EXISTS `service_providers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_providers` (
  `service_provider_sid` char(36) NOT NULL,
  `name` varchar(64) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `root_domain` varchar(128) DEFAULT NULL,
  `registration_hook` varchar(255) DEFAULT NULL,
  `ms_teams_fqdn` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`service_provider_sid`),
  UNIQUE KEY `service_providers_name_idx` (`name`),
  UNIQUE KEY `service_providers_root_domain_idx` (`root_domain`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_providers`
--

LOCK TABLES `service_providers` WRITE;
/*!40000 ALTER TABLE `service_providers` DISABLE KEYS */;
INSERT INTO `service_providers` VALUES ('2a547c4c-5d5d-4f25-96a4-39f36235062d','default service provider','admin service provider',NULL,NULL,NULL,'2025-06-12 21:36:16','2025-06-12 21:36:16');
/*!40000 ALTER TABLE `service_providers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_permissions`
--

DROP TABLE IF EXISTS `user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_permissions` (
  `user_permission_sid` char(36) NOT NULL,
  `user_sid` char(36) NOT NULL,
  `permission_sid` char(36) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`user_permission_sid`),
  UNIQUE KEY `user_permissions_user_permission_idx` (`user_sid`,`permission_sid`),
  KEY `user_permissions_permission_sid_fk` (`permission_sid`),
  CONSTRAINT `user_permissions_permission_sid_fk` FOREIGN KEY (`permission_sid`) REFERENCES `permissions` (`permission_sid`) ON DELETE CASCADE,
  CONSTRAINT `user_permissions_user_sid_fk` FOREIGN KEY (`user_sid`) REFERENCES `users` (`user_sid`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_permissions`
--

LOCK TABLES `user_permissions` WRITE;
/*!40000 ALTER TABLE `user_permissions` DISABLE KEYS */;
INSERT INTO `user_permissions` VALUES ('f56abd7e-537f-11f0-958e-820607fa6951','6c05e913-537e-11f0-958e-820607fa6951','f55e3fa1-537f-11f0-958e-820607fa6951','2025-06-27 17:55:49','2025-06-27 17:55:49');
/*!40000 ALTER TABLE `user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_sid` char(36) NOT NULL,
  `name` varchar(64) NOT NULL,
  `hashed_password` varchar(255) NOT NULL,
  `salt` varchar(32) NOT NULL,
  `force_change` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`user_sid`),
  UNIQUE KEY `users_name_idx` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES ('6c05e913-537e-11f0-958e-820607fa6951','admin','$argon2i$v=19$m=65536,t=3,p=4$GT4SmrWZHg3YPTQP+B+NoQRchPl1k9iO9jGBpkwSNm8$Cc4DnWRZSLe7Qk1ZmKEwtYkqz5ZL8W6ysE7cLBZgS0w','edc65f73a715a434bb299bf6061d2300',0,1,'2025-06-27 17:44:49','2025-06-27 17:44:49');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `voip_carriers`
--

DROP TABLE IF EXISTS `voip_carriers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `voip_carriers` (
  `voip_carrier_sid` char(36) NOT NULL,
  `name` varchar(64) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `account_sid` char(36) NOT NULL,
  `application_sid` char(36) DEFAULT NULL,
  `e164_leading_plus` tinyint(1) NOT NULL DEFAULT '0',
  `requires_register` tinyint(1) NOT NULL DEFAULT '0',
  `register_username` varchar(64) DEFAULT NULL,
  `register_password` varchar(64) DEFAULT NULL,
  `register_sip_realm` varchar(64) DEFAULT NULL,
  `register_from_user` varchar(64) DEFAULT NULL,
  `register_from_domain` varchar(255) DEFAULT NULL,
  `register_public_ip_in_contact` tinyint(1) NOT NULL DEFAULT '0',
  `tech_prefix` varchar(16) DEFAULT NULL,
  `inbound_auth_username` varchar(64) DEFAULT NULL,
  `inbound_auth_password` varchar(64) DEFAULT NULL,
  `diversion` varchar(32) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`voip_carrier_sid`),
  UNIQUE KEY `voip_carriers_name_account_idx` (`name`,`account_sid`),
  KEY `voip_carriers_account_sid_idx` (`account_sid`),
  KEY `voip_carriers_application_sid_idx` (`application_sid`),
  KEY `voip_carriers_is_active_idx` (`is_active`),
  CONSTRAINT `voip_carriers_account_sid_fk` FOREIGN KEY (`account_sid`) REFERENCES `accounts` (`account_sid`) ON DELETE CASCADE,
  CONSTRAINT `voip_carriers_application_sid_fk` FOREIGN KEY (`application_sid`) REFERENCES `applications` (`application_sid`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `voip_carriers`
--

LOCK TABLES `voip_carriers` WRITE;
/*!40000 ALTER TABLE `voip_carriers` DISABLE KEYS */;
/*!40000 ALTER TABLE `voip_carriers` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-06-29 23:37:32
