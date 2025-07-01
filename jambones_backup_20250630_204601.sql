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
-- Table structure for table `account_offers`
--

DROP TABLE IF EXISTS `account_offers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `account_offers` (
  `account_offer_sid` char(36) NOT NULL,
  `account_sid` char(36) NOT NULL,
  `product_sid` char(36) NOT NULL,
  `stripe_product_id` varchar(56) NOT NULL,
  PRIMARY KEY (`account_offer_sid`),
  UNIQUE KEY `account_offer_sid` (`account_offer_sid`),
  KEY `account_sid_idxfk` (`account_sid`),
  KEY `product_sid_idxfk` (`product_sid`),
  CONSTRAINT `account_offers_ibfk_1` FOREIGN KEY (`account_sid`) REFERENCES `accounts` (`account_sid`),
  CONSTRAINT `account_offers_ibfk_2` FOREIGN KEY (`product_sid`) REFERENCES `products` (`product_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_offers`
--

LOCK TABLES `account_offers` WRITE;
/*!40000 ALTER TABLE `account_offers` DISABLE KEYS */;
/*!40000 ALTER TABLE `account_offers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `account_products`
--

DROP TABLE IF EXISTS `account_products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `account_products` (
  `account_product_sid` char(36) NOT NULL,
  `account_subscription_sid` char(36) NOT NULL,
  `product_sid` char(36) NOT NULL,
  `quantity` int NOT NULL,
  PRIMARY KEY (`account_product_sid`),
  UNIQUE KEY `account_product_sid` (`account_product_sid`),
  KEY `account_subscription_sid_idxfk` (`account_subscription_sid`),
  KEY `product_sid_idxfk` (`product_sid`),
  CONSTRAINT `account_products_ibfk_1` FOREIGN KEY (`account_subscription_sid`) REFERENCES `account_subscriptions` (`account_subscription_sid`),
  CONSTRAINT `account_products_ibfk_2` FOREIGN KEY (`product_sid`) REFERENCES `products` (`product_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_products`
--

LOCK TABLES `account_products` WRITE;
/*!40000 ALTER TABLE `account_products` DISABLE KEYS */;
/*!40000 ALTER TABLE `account_products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `account_static_ips`
--

DROP TABLE IF EXISTS `account_static_ips`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `account_static_ips` (
  `account_static_ip_sid` char(36) NOT NULL,
  `account_sid` char(36) NOT NULL,
  `public_ipv4` varchar(16) NOT NULL,
  `private_ipv4` varbinary(16) NOT NULL,
  PRIMARY KEY (`account_static_ip_sid`),
  UNIQUE KEY `account_static_ip_sid` (`account_static_ip_sid`),
  UNIQUE KEY `public_ipv4` (`public_ipv4`),
  UNIQUE KEY `private_ipv4` (`private_ipv4`),
  KEY `account_sid_idxfk` (`account_sid`),
  CONSTRAINT `account_static_ips_ibfk_1` FOREIGN KEY (`account_sid`) REFERENCES `accounts` (`account_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_static_ips`
--

LOCK TABLES `account_static_ips` WRITE;
/*!40000 ALTER TABLE `account_static_ips` DISABLE KEYS */;
/*!40000 ALTER TABLE `account_static_ips` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `account_subscriptions`
--

DROP TABLE IF EXISTS `account_subscriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `account_subscriptions` (
  `account_subscription_sid` char(36) NOT NULL,
  `account_sid` char(36) NOT NULL,
  `pending` tinyint(1) NOT NULL DEFAULT '0',
  `effective_start_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `effective_end_date` datetime DEFAULT NULL,
  `change_reason` varchar(255) DEFAULT NULL,
  `stripe_subscription_id` varchar(56) DEFAULT NULL,
  `stripe_payment_method_id` varchar(56) DEFAULT NULL,
  `stripe_statement_descriptor` varchar(255) DEFAULT NULL,
  `last4` varchar(512) DEFAULT NULL,
  `exp_month` int DEFAULT NULL,
  `exp_year` int DEFAULT NULL,
  `card_type` varchar(16) DEFAULT NULL,
  `pending_reason` varbinary(52) DEFAULT NULL,
  PRIMARY KEY (`account_subscription_sid`),
  UNIQUE KEY `account_subscription_sid` (`account_subscription_sid`),
  KEY `account_sid_idxfk` (`account_sid`),
  CONSTRAINT `account_subscriptions_ibfk_1` FOREIGN KEY (`account_sid`) REFERENCES `accounts` (`account_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_subscriptions`
--

LOCK TABLES `account_subscriptions` WRITE;
/*!40000 ALTER TABLE `account_subscriptions` DISABLE KEYS */;
/*!40000 ALTER TABLE `account_subscriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accounts`
--

DROP TABLE IF EXISTS `accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts` (
  `account_sid` char(36) NOT NULL,
  `name` varchar(64) NOT NULL,
  `sip_realm` varchar(132) DEFAULT NULL COMMENT 'sip domain that will be used for devices registering under this account',
  `service_provider_sid` char(36) NOT NULL COMMENT 'service provider that owns the customer relationship with this account',
  `registration_hook_sid` char(36) DEFAULT NULL COMMENT 'webhook to call when devices underr this account attempt to register',
  `queue_event_hook_sid` char(36) DEFAULT NULL,
  `device_calling_application_sid` char(36) DEFAULT NULL COMMENT 'application to use for outbound calling from an account',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `plan_type` enum('trial','free','paid') NOT NULL DEFAULT 'trial',
  `stripe_customer_id` varchar(56) DEFAULT NULL,
  `webhook_secret` varchar(36) NOT NULL,
  `disable_cdrs` tinyint(1) NOT NULL DEFAULT '0',
  `trial_end_date` datetime DEFAULT NULL,
  `deactivated_reason` varchar(255) DEFAULT NULL,
  `device_to_call_ratio` int NOT NULL DEFAULT '5',
  PRIMARY KEY (`account_sid`),
  UNIQUE KEY `account_sid` (`account_sid`),
  UNIQUE KEY `sip_realm` (`sip_realm`),
  KEY `account_sid_idx` (`account_sid`),
  KEY `sip_realm_idx` (`sip_realm`),
  KEY `service_provider_sid_idxfk` (`service_provider_sid`),
  KEY `registration_hook_sid_idxfk` (`registration_hook_sid`),
  KEY `queue_event_hook_sid_idxfk` (`queue_event_hook_sid`),
  KEY `device_calling_application_sid_idxfk` (`device_calling_application_sid`),
  CONSTRAINT `accounts_ibfk_1` FOREIGN KEY (`service_provider_sid`) REFERENCES `service_providers` (`service_provider_sid`),
  CONSTRAINT `accounts_ibfk_2` FOREIGN KEY (`registration_hook_sid`) REFERENCES `webhooks` (`webhook_sid`),
  CONSTRAINT `accounts_ibfk_3` FOREIGN KEY (`queue_event_hook_sid`) REFERENCES `webhooks` (`webhook_sid`),
  CONSTRAINT `accounts_ibfk_4` FOREIGN KEY (`device_calling_application_sid`) REFERENCES `applications` (`application_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='An enterprise that uses the platform for comm services';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts`
--

LOCK TABLES `accounts` WRITE;
/*!40000 ALTER TABLE `accounts` DISABLE KEYS */;
INSERT INTO `accounts` VALUES ('9351f46a-678c-43f5-b8a6-d4eb58d131af','admin account','sip.local','2a547c4c-5d5d-4f25-96a4-39f36235062d',NULL,NULL,NULL,1,'2025-06-29 23:37:41','trial',NULL,'jambonzR0ck$',0,NULL,NULL,5);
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
  `token` char(36) NOT NULL,
  `account_sid` char(36) DEFAULT NULL,
  `service_provider_sid` char(36) DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `last_used` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`api_key_sid`),
  UNIQUE KEY `api_key_sid` (`api_key_sid`),
  UNIQUE KEY `token` (`token`),
  KEY `api_key_sid_idx` (`api_key_sid`),
  KEY `account_sid_idxfk` (`account_sid`),
  KEY `service_provider_sid_idxfk` (`service_provider_sid`),
  CONSTRAINT `api_keys_ibfk_1` FOREIGN KEY (`account_sid`) REFERENCES `accounts` (`account_sid`),
  CONSTRAINT `api_keys_ibfk_2` FOREIGN KEY (`service_provider_sid`) REFERENCES `service_providers` (`service_provider_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='An authorization token that is used to access the REST api';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `api_keys`
--

LOCK TABLES `api_keys` WRITE;
/*!40000 ALTER TABLE `api_keys` DISABLE KEYS */;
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
  `name` varchar(64) NOT NULL,
  `service_provider_sid` char(36) DEFAULT NULL COMMENT 'if non-null, this application is a test application that can be used by any account under the associated service provider',
  `account_sid` char(36) DEFAULT NULL COMMENT 'account that this application belongs to (if null, this is a service provider test application)',
  `call_hook_sid` char(36) DEFAULT NULL COMMENT 'webhook to call for inbound calls ',
  `call_status_hook_sid` char(36) DEFAULT NULL COMMENT 'webhook to call for call status events',
  `messaging_hook_sid` char(36) DEFAULT NULL COMMENT 'webhook to call for inbound SMS/MMS ',
  `speech_synthesis_vendor` varchar(64) NOT NULL DEFAULT 'google',
  `speech_synthesis_language` varchar(12) NOT NULL DEFAULT 'en-US',
  `speech_synthesis_voice` varchar(64) DEFAULT NULL,
  `speech_recognizer_vendor` varchar(64) NOT NULL DEFAULT 'google',
  `speech_recognizer_language` varchar(64) NOT NULL DEFAULT 'en-US',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`application_sid`),
  UNIQUE KEY `application_sid` (`application_sid`),
  KEY `application_sid_idx` (`application_sid`),
  KEY `service_provider_sid_idxfk` (`service_provider_sid`),
  KEY `account_sid_idxfk` (`account_sid`),
  KEY `call_hook_sid_idxfk` (`call_hook_sid`),
  KEY `call_status_hook_sid_idxfk` (`call_status_hook_sid`),
  KEY `messaging_hook_sid_idxfk` (`messaging_hook_sid`),
  CONSTRAINT `applications_ibfk_1` FOREIGN KEY (`service_provider_sid`) REFERENCES `service_providers` (`service_provider_sid`),
  CONSTRAINT `applications_ibfk_2` FOREIGN KEY (`account_sid`) REFERENCES `accounts` (`account_sid`),
  CONSTRAINT `applications_ibfk_3` FOREIGN KEY (`call_hook_sid`) REFERENCES `webhooks` (`webhook_sid`),
  CONSTRAINT `applications_ibfk_4` FOREIGN KEY (`call_status_hook_sid`) REFERENCES `webhooks` (`webhook_sid`),
  CONSTRAINT `applications_ibfk_5` FOREIGN KEY (`messaging_hook_sid`) REFERENCES `webhooks` (`webhook_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='A defined set of behaviors to be applied to phone calls ';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `applications`
--

LOCK TABLES `applications` WRITE;
/*!40000 ALTER TABLE `applications` DISABLE KEYS */;
/*!40000 ALTER TABLE `applications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `beta_invite_codes`
--

DROP TABLE IF EXISTS `beta_invite_codes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `beta_invite_codes` (
  `invite_code` char(6) NOT NULL,
  `in_use` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`invite_code`),
  UNIQUE KEY `invite_code` (`invite_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `beta_invite_codes`
--

LOCK TABLES `beta_invite_codes` WRITE;
/*!40000 ALTER TABLE `beta_invite_codes` DISABLE KEYS */;
/*!40000 ALTER TABLE `beta_invite_codes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `call_routes`
--

DROP TABLE IF EXISTS `call_routes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `call_routes` (
  `call_route_sid` char(36) NOT NULL,
  `priority` int NOT NULL,
  `account_sid` char(36) NOT NULL,
  `regex` varchar(255) NOT NULL,
  `application_sid` char(36) NOT NULL,
  PRIMARY KEY (`call_route_sid`),
  UNIQUE KEY `call_route_sid` (`call_route_sid`),
  KEY `call_route_sid_idx` (`call_route_sid`),
  KEY `account_sid_idxfk` (`account_sid`),
  KEY `application_sid_idxfk` (`application_sid`),
  CONSTRAINT `call_routes_ibfk_1` FOREIGN KEY (`account_sid`) REFERENCES `accounts` (`account_sid`),
  CONSTRAINT `call_routes_ibfk_2` FOREIGN KEY (`application_sid`) REFERENCES `applications` (`application_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='a regex-based pattern match for call routing';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `call_routes`
--

LOCK TABLES `call_routes` WRITE;
/*!40000 ALTER TABLE `call_routes` DISABLE KEYS */;
/*!40000 ALTER TABLE `call_routes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dns_records`
--

DROP TABLE IF EXISTS `dns_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dns_records` (
  `dns_record_sid` char(36) NOT NULL,
  `account_sid` char(36) NOT NULL,
  `record_type` varchar(6) NOT NULL,
  `record_id` int NOT NULL,
  PRIMARY KEY (`dns_record_sid`),
  UNIQUE KEY `dns_record_sid` (`dns_record_sid`),
  KEY `account_sid_idxfk` (`account_sid`),
  CONSTRAINT `dns_records_ibfk_1` FOREIGN KEY (`account_sid`) REFERENCES `accounts` (`account_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dns_records`
--

LOCK TABLES `dns_records` WRITE;
/*!40000 ALTER TABLE `dns_records` DISABLE KEYS */;
/*!40000 ALTER TABLE `dns_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lcr_carrier_set_entry`
--

DROP TABLE IF EXISTS `lcr_carrier_set_entry`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lcr_carrier_set_entry` (
  `lcr_carrier_set_entry_sid` char(36) NOT NULL,
  `workload` int NOT NULL DEFAULT '1' COMMENT 'represents a proportion of traffic to send through the associated carrier; can be used for load balancing traffic across carriers with a common priority for a destination',
  `lcr_route_sid` char(36) NOT NULL,
  `voip_carrier_sid` char(36) NOT NULL,
  `priority` int NOT NULL DEFAULT '0' COMMENT 'lower priority carriers are attempted first',
  PRIMARY KEY (`lcr_carrier_set_entry_sid`),
  KEY `lcr_route_sid_idxfk` (`lcr_route_sid`),
  KEY `voip_carrier_sid_idxfk` (`voip_carrier_sid`),
  CONSTRAINT `lcr_carrier_set_entry_ibfk_1` FOREIGN KEY (`lcr_route_sid`) REFERENCES `lcr_routes` (`lcr_route_sid`),
  CONSTRAINT `lcr_carrier_set_entry_ibfk_2` FOREIGN KEY (`voip_carrier_sid`) REFERENCES `voip_carriers` (`voip_carrier_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='An entry in the LCR routing list';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lcr_carrier_set_entry`
--

LOCK TABLES `lcr_carrier_set_entry` WRITE;
/*!40000 ALTER TABLE `lcr_carrier_set_entry` DISABLE KEYS */;
/*!40000 ALTER TABLE `lcr_carrier_set_entry` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lcr_routes`
--

DROP TABLE IF EXISTS `lcr_routes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lcr_routes` (
  `lcr_route_sid` char(36) NOT NULL,
  `regex` varchar(32) NOT NULL COMMENT 'regex-based pattern match against dialed number, used for LCR routing of PSTN calls',
  `description` varchar(1024) DEFAULT NULL,
  `priority` int NOT NULL COMMENT 'lower priority routes are attempted first',
  PRIMARY KEY (`lcr_route_sid`),
  UNIQUE KEY `priority` (`priority`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Least cost routing table';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lcr_routes`
--

LOCK TABLES `lcr_routes` WRITE;
/*!40000 ALTER TABLE `lcr_routes` DISABLE KEYS */;
/*!40000 ALTER TABLE `lcr_routes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ms_teams_tenants`
--

DROP TABLE IF EXISTS `ms_teams_tenants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ms_teams_tenants` (
  `ms_teams_tenant_sid` char(36) NOT NULL,
  `service_provider_sid` char(36) NOT NULL,
  `account_sid` char(36) NOT NULL,
  `application_sid` char(36) DEFAULT NULL,
  `tenant_fqdn` varchar(255) NOT NULL,
  PRIMARY KEY (`ms_teams_tenant_sid`),
  UNIQUE KEY `ms_teams_tenant_sid` (`ms_teams_tenant_sid`),
  UNIQUE KEY `tenant_fqdn` (`tenant_fqdn`),
  KEY `service_provider_sid_idxfk` (`service_provider_sid`),
  KEY `account_sid_idxfk` (`account_sid`),
  KEY `application_sid_idxfk` (`application_sid`),
  CONSTRAINT `ms_teams_tenants_ibfk_1` FOREIGN KEY (`service_provider_sid`) REFERENCES `service_providers` (`service_provider_sid`),
  CONSTRAINT `ms_teams_tenants_ibfk_2` FOREIGN KEY (`account_sid`) REFERENCES `accounts` (`account_sid`),
  CONSTRAINT `ms_teams_tenants_ibfk_3` FOREIGN KEY (`application_sid`) REFERENCES `applications` (`application_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='A Microsoft Teams customer tenant';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ms_teams_tenants`
--

LOCK TABLES `ms_teams_tenants` WRITE;
/*!40000 ALTER TABLE `ms_teams_tenants` DISABLE KEYS */;
/*!40000 ALTER TABLE `ms_teams_tenants` ENABLE KEYS */;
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
  `account_sid` char(36) DEFAULT NULL,
  `application_sid` char(36) DEFAULT NULL,
  `service_provider_sid` char(36) DEFAULT NULL COMMENT 'if not null, this number is a test number for the associated service provider',
  PRIMARY KEY (`phone_number_sid`),
  UNIQUE KEY `number` (`number`),
  UNIQUE KEY `phone_number_sid` (`phone_number_sid`),
  KEY `phone_number_sid_idx` (`phone_number_sid`),
  KEY `number_idx` (`number`),
  KEY `voip_carrier_sid_idxfk` (`voip_carrier_sid`),
  KEY `account_sid_idxfk` (`account_sid`),
  KEY `application_sid_idxfk` (`application_sid`),
  KEY `service_provider_sid_idxfk` (`service_provider_sid`),
  CONSTRAINT `phone_numbers_ibfk_1` FOREIGN KEY (`voip_carrier_sid`) REFERENCES `voip_carriers` (`voip_carrier_sid`),
  CONSTRAINT `phone_numbers_ibfk_2` FOREIGN KEY (`account_sid`) REFERENCES `accounts` (`account_sid`),
  CONSTRAINT `phone_numbers_ibfk_3` FOREIGN KEY (`application_sid`) REFERENCES `applications` (`application_sid`),
  CONSTRAINT `phone_numbers_ibfk_4` FOREIGN KEY (`service_provider_sid`) REFERENCES `service_providers` (`service_provider_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='A phone number that has been assigned to an account';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phone_numbers`
--

LOCK TABLES `phone_numbers` WRITE;
/*!40000 ALTER TABLE `phone_numbers` DISABLE KEYS */;
/*!40000 ALTER TABLE `phone_numbers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `predefined_carriers`
--

DROP TABLE IF EXISTS `predefined_carriers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `predefined_carriers` (
  `predefined_carrier_sid` char(36) NOT NULL,
  `name` varchar(64) NOT NULL,
  `requires_static_ip` tinyint(1) NOT NULL DEFAULT '0',
  `e164_leading_plus` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'if true, a leading plus should be prepended to outbound phone numbers',
  `requires_register` tinyint(1) NOT NULL DEFAULT '0',
  `register_username` varchar(64) DEFAULT NULL,
  `register_sip_realm` varchar(64) DEFAULT NULL,
  `register_password` varchar(64) DEFAULT NULL,
  `tech_prefix` varchar(16) DEFAULT NULL COMMENT 'tech prefix to prepend to outbound calls to this carrier',
  `inbound_auth_username` varchar(64) DEFAULT NULL,
  `inbound_auth_password` varchar(64) DEFAULT NULL,
  `diversion` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`predefined_carrier_sid`),
  UNIQUE KEY `predefined_carrier_sid` (`predefined_carrier_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `predefined_carriers`
--

LOCK TABLES `predefined_carriers` WRITE;
/*!40000 ALTER TABLE `predefined_carriers` DISABLE KEYS */;
/*!40000 ALTER TABLE `predefined_carriers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `predefined_sip_gateways`
--

DROP TABLE IF EXISTS `predefined_sip_gateways`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `predefined_sip_gateways` (
  `predefined_sip_gateway_sid` char(36) NOT NULL,
  `ipv4` varchar(128) NOT NULL COMMENT 'ip address or DNS name of the gateway.  For gateways providing inbound calling service, ip address is required.',
  `port` int NOT NULL DEFAULT '5060' COMMENT 'sip signaling port',
  `inbound` tinyint(1) NOT NULL COMMENT 'if true, whitelist this IP to allow inbound calls from the gateway',
  `outbound` tinyint(1) NOT NULL COMMENT 'if true, include in least-cost routing when placing calls to the PSTN',
  `netmask` int NOT NULL DEFAULT '32',
  `predefined_carrier_sid` char(36) NOT NULL,
  PRIMARY KEY (`predefined_sip_gateway_sid`),
  UNIQUE KEY `predefined_sip_gateway_sid` (`predefined_sip_gateway_sid`),
  KEY `predefined_carrier_sid_idxfk` (`predefined_carrier_sid`),
  CONSTRAINT `predefined_sip_gateways_ibfk_1` FOREIGN KEY (`predefined_carrier_sid`) REFERENCES `predefined_carriers` (`predefined_carrier_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `predefined_sip_gateways`
--

LOCK TABLES `predefined_sip_gateways` WRITE;
/*!40000 ALTER TABLE `predefined_sip_gateways` DISABLE KEYS */;
/*!40000 ALTER TABLE `predefined_sip_gateways` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_sid` char(36) NOT NULL,
  `name` varchar(32) NOT NULL,
  `category` enum('api_rate','voice_call_session','device') NOT NULL,
  PRIMARY KEY (`product_sid`),
  UNIQUE KEY `product_sid` (`product_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sbc_addresses`
--

DROP TABLE IF EXISTS `sbc_addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sbc_addresses` (
  `sbc_address_sid` char(36) NOT NULL,
  `ipv4` varchar(255) NOT NULL,
  `port` int NOT NULL DEFAULT '5060',
  `service_provider_sid` char(36) DEFAULT NULL,
  PRIMARY KEY (`sbc_address_sid`),
  UNIQUE KEY `sbc_address_sid` (`sbc_address_sid`),
  KEY `service_provider_sid_idxfk` (`service_provider_sid`),
  CONSTRAINT `sbc_addresses_ibfk_1` FOREIGN KEY (`service_provider_sid`) REFERENCES `service_providers` (`service_provider_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sbc_addresses`
--

LOCK TABLES `sbc_addresses` WRITE;
/*!40000 ALTER TABLE `sbc_addresses` DISABLE KEYS */;
INSERT INTO `sbc_addresses` VALUES ('eff79d3b-47b0-40a6-8816-60526c5e6c54','[::1]',5060,NULL);
/*!40000 ALTER TABLE `sbc_addresses` ENABLE KEYS */;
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
  `registration_hook_sid` char(36) DEFAULT NULL,
  `ms_teams_fqdn` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`service_provider_sid`),
  UNIQUE KEY `service_provider_sid` (`service_provider_sid`),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY `root_domain` (`root_domain`),
  KEY `service_provider_sid_idx` (`service_provider_sid`),
  KEY `name_idx` (`name`),
  KEY `root_domain_idx` (`root_domain`),
  KEY `registration_hook_sid_idxfk` (`registration_hook_sid`),
  CONSTRAINT `service_providers_ibfk_1` FOREIGN KEY (`registration_hook_sid`) REFERENCES `webhooks` (`webhook_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='A partition of the platform used by one service provider';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_providers`
--

LOCK TABLES `service_providers` WRITE;
/*!40000 ALTER TABLE `service_providers` DISABLE KEYS */;
INSERT INTO `service_providers` VALUES ('2a547c4c-5d5d-4f25-96a4-39f36235062d','default service provider','admin service provider',NULL,NULL,NULL);
/*!40000 ALTER TABLE `service_providers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `signup_history`
--

DROP TABLE IF EXISTS `signup_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `signup_history` (
  `email` varchar(255) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `signed_up_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `signup_history`
--

LOCK TABLES `signup_history` WRITE;
/*!40000 ALTER TABLE `signup_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `signup_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sip_gateways`
--

DROP TABLE IF EXISTS `sip_gateways`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sip_gateways` (
  `sip_gateway_sid` char(36) NOT NULL,
  `ipv4` varchar(128) NOT NULL COMMENT 'ip address or DNS name of the gateway.  For gateways providing inbound calling service, ip address is required.',
  `netmask` int NOT NULL DEFAULT '32',
  `port` int NOT NULL DEFAULT '5060' COMMENT 'sip signaling port',
  `inbound` tinyint(1) NOT NULL COMMENT 'if true, whitelist this IP to allow inbound calls from the gateway',
  `outbound` tinyint(1) NOT NULL COMMENT 'if true, include in least-cost routing when placing calls to the PSTN',
  `voip_carrier_sid` char(36) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`sip_gateway_sid`),
  KEY `sip_gateway_idx_hostport` (`ipv4`,`port`),
  KEY `voip_carrier_sid_idxfk` (`voip_carrier_sid`),
  CONSTRAINT `sip_gateways_ibfk_1` FOREIGN KEY (`voip_carrier_sid`) REFERENCES `voip_carriers` (`voip_carrier_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='A whitelisted sip gateway used for origination/termination';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sip_gateways`
--

LOCK TABLES `sip_gateways` WRITE;
/*!40000 ALTER TABLE `sip_gateways` DISABLE KEYS */;
/*!40000 ALTER TABLE `sip_gateways` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `smpp_addresses`
--

DROP TABLE IF EXISTS `smpp_addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `smpp_addresses` (
  `smpp_address_sid` char(36) NOT NULL,
  `ipv4` varchar(255) NOT NULL,
  `port` int NOT NULL DEFAULT '5060',
  `use_tls` tinyint(1) NOT NULL DEFAULT '0',
  `is_primary` tinyint(1) NOT NULL DEFAULT '1',
  `service_provider_sid` char(36) DEFAULT NULL,
  PRIMARY KEY (`smpp_address_sid`),
  UNIQUE KEY `smpp_address_sid` (`smpp_address_sid`),
  KEY `service_provider_sid_idxfk` (`service_provider_sid`),
  CONSTRAINT `smpp_addresses_ibfk_1` FOREIGN KEY (`service_provider_sid`) REFERENCES `service_providers` (`service_provider_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `smpp_addresses`
--

LOCK TABLES `smpp_addresses` WRITE;
/*!40000 ALTER TABLE `smpp_addresses` DISABLE KEYS */;
/*!40000 ALTER TABLE `smpp_addresses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `smpp_gateways`
--

DROP TABLE IF EXISTS `smpp_gateways`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `smpp_gateways` (
  `smpp_gateway_sid` char(36) NOT NULL,
  `ipv4` varchar(128) NOT NULL,
  `port` int NOT NULL DEFAULT '2775',
  `netmask` int NOT NULL DEFAULT '32',
  `is_primary` tinyint(1) NOT NULL DEFAULT '1',
  `inbound` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'if true, whitelist this IP to allow inbound calls from the gateway',
  `outbound` tinyint(1) NOT NULL DEFAULT '1' COMMENT 'if true, include in least-cost routing when placing calls to the PSTN',
  `use_tls` tinyint(1) DEFAULT '0',
  `voip_carrier_sid` char(36) NOT NULL,
  PRIMARY KEY (`smpp_gateway_sid`),
  UNIQUE KEY `smpp_gateway_sid` (`smpp_gateway_sid`),
  KEY `voip_carrier_sid_idxfk` (`voip_carrier_sid`),
  CONSTRAINT `smpp_gateways_ibfk_1` FOREIGN KEY (`voip_carrier_sid`) REFERENCES `voip_carriers` (`voip_carrier_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `smpp_gateways`
--

LOCK TABLES `smpp_gateways` WRITE;
/*!40000 ALTER TABLE `smpp_gateways` DISABLE KEYS */;
/*!40000 ALTER TABLE `smpp_gateways` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `speech_credentials`
--

DROP TABLE IF EXISTS `speech_credentials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `speech_credentials` (
  `speech_credential_sid` char(36) NOT NULL,
  `service_provider_sid` char(36) DEFAULT NULL,
  `account_sid` char(36) DEFAULT NULL,
  `vendor` varchar(32) NOT NULL,
  `credential` varchar(8192) NOT NULL,
  `use_for_tts` tinyint(1) DEFAULT '1',
  `use_for_stt` tinyint(1) DEFAULT '1',
  `last_used` datetime DEFAULT NULL,
  `last_tested` datetime DEFAULT NULL,
  `tts_tested_ok` tinyint(1) DEFAULT NULL,
  `stt_tested_ok` tinyint(1) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`speech_credential_sid`),
  UNIQUE KEY `speech_credential_sid` (`speech_credential_sid`),
  KEY `speech_credential_sid_idx` (`speech_credential_sid`),
  KEY `service_provider_sid_idxfk` (`service_provider_sid`),
  KEY `account_sid_idxfk` (`account_sid`),
  CONSTRAINT `speech_credentials_ibfk_1` FOREIGN KEY (`service_provider_sid`) REFERENCES `service_providers` (`service_provider_sid`),
  CONSTRAINT `speech_credentials_ibfk_2` FOREIGN KEY (`account_sid`) REFERENCES `accounts` (`account_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `speech_credentials`
--

LOCK TABLES `speech_credentials` WRITE;
/*!40000 ALTER TABLE `speech_credentials` DISABLE KEYS */;
/*!40000 ALTER TABLE `speech_credentials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_sid` char(36) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `pending_email` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `hashed_password` varchar(1024) DEFAULT NULL,
  `account_sid` char(36) DEFAULT NULL,
  `service_provider_sid` char(36) DEFAULT NULL,
  `force_change` tinyint(1) NOT NULL DEFAULT '0',
  `provider` varchar(255) NOT NULL,
  `provider_userid` varchar(255) DEFAULT NULL,
  `scope` varchar(16) NOT NULL DEFAULT 'read-write',
  `phone_activation_code` varchar(16) DEFAULT NULL,
  `email_activation_code` varchar(16) DEFAULT NULL,
  `email_validated` tinyint(1) NOT NULL DEFAULT '0',
  `phone_validated` tinyint(1) NOT NULL DEFAULT '0',
  `email_content_opt_out` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`user_sid`),
  UNIQUE KEY `user_sid` (`user_sid`),
  UNIQUE KEY `phone` (`phone`),
  KEY `user_sid_idx` (`user_sid`),
  KEY `email_idx` (`email`),
  KEY `account_sid_idxfk` (`account_sid`),
  KEY `service_provider_sid_idxfk` (`service_provider_sid`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`account_sid`) REFERENCES `accounts` (`account_sid`),
  CONSTRAINT `users_ibfk_2` FOREIGN KEY (`service_provider_sid`) REFERENCES `service_providers` (`service_provider_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES ('550e8400-e29b-41d4-a716-446655440001','Admin User','admin',NULL,NULL,'$argon2id$v=19$m=65536,t=3,p=4$YWRtaW4=$8nxjN7dYxZQJt5CcH1YvA1Bs5r2zQkM7Nj8wKdLvXqE',NULL,NULL,0,'local',NULL,'admin',NULL,NULL,1,0,0);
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
  `account_sid` char(36) DEFAULT NULL COMMENT 'if provided, indicates this entity represents a sip trunk that is associated with a specific account',
  `service_provider_sid` char(36) DEFAULT NULL,
  `application_sid` char(36) DEFAULT NULL COMMENT 'If provided, all incoming calls from this source will be routed to the associated application',
  `e164_leading_plus` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'if true, a leading plus should be prepended to outbound phone numbers',
  `requires_register` tinyint(1) NOT NULL DEFAULT '0',
  `register_username` varchar(64) DEFAULT NULL,
  `register_sip_realm` varchar(64) DEFAULT NULL,
  `register_password` varchar(64) DEFAULT NULL,
  `tech_prefix` varchar(16) DEFAULT NULL COMMENT 'tech prefix to prepend to outbound calls to this carrier',
  `inbound_auth_username` varchar(64) DEFAULT NULL,
  `inbound_auth_password` varchar(64) DEFAULT NULL,
  `diversion` varchar(32) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `smpp_system_id` varchar(255) DEFAULT NULL,
  `smpp_password` varchar(64) DEFAULT NULL,
  `smpp_enquire_link_interval` int DEFAULT '0',
  `smpp_inbound_system_id` varchar(255) DEFAULT NULL,
  `smpp_inbound_password` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`voip_carrier_sid`),
  UNIQUE KEY `voip_carrier_sid` (`voip_carrier_sid`),
  KEY `voip_carrier_sid_idx` (`voip_carrier_sid`),
  KEY `account_sid_idxfk` (`account_sid`),
  KEY `service_provider_sid_idxfk` (`service_provider_sid`),
  KEY `application_sid_idxfk` (`application_sid`),
  CONSTRAINT `voip_carriers_ibfk_1` FOREIGN KEY (`account_sid`) REFERENCES `accounts` (`account_sid`),
  CONSTRAINT `voip_carriers_ibfk_2` FOREIGN KEY (`service_provider_sid`) REFERENCES `service_providers` (`service_provider_sid`),
  CONSTRAINT `voip_carriers_ibfk_3` FOREIGN KEY (`application_sid`) REFERENCES `applications` (`application_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='A Carrier or customer PBX that can send or receive calls';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `voip_carriers`
--

LOCK TABLES `voip_carriers` WRITE;
/*!40000 ALTER TABLE `voip_carriers` DISABLE KEYS */;
/*!40000 ALTER TABLE `voip_carriers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `webhooks`
--

DROP TABLE IF EXISTS `webhooks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `webhooks` (
  `webhook_sid` char(36) NOT NULL,
  `url` varchar(1024) NOT NULL,
  `method` enum('GET','POST') NOT NULL DEFAULT 'POST',
  `username` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`webhook_sid`),
  UNIQUE KEY `webhook_sid` (`webhook_sid`),
  KEY `webhook_sid_idx` (`webhook_sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='An HTTP callback';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `webhooks`
--

LOCK TABLES `webhooks` WRITE;
/*!40000 ALTER TABLE `webhooks` DISABLE KEYS */;
/*!40000 ALTER TABLE `webhooks` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-06-30 18:46:09
