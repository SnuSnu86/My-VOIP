-- Erstelle Admin-Benutzer
CREATE USER IF NOT EXISTS 'admin'@'%' IDENTIFIED BY 'JambonzR0ck$';
GRANT ALL PRIVILEGES ON jambones.* TO 'admin'@'%';
FLUSH PRIVILEGES;

USE jambones;

-- Führe die Jambonz-Datenbankskripte aus
-- (Eigentlich sollten hier die jambones-sql.sql und seed-production-database-open-source.sql eingebunden werden,
-- aber für eine Container-basierte Installation verwenden wir die vorgefertigten Container-Images,
-- die diese Schritte bereits erledigt haben)

-- Jambonz Datenbank-Initialisierungsskript

-- Schemas anlegen
CREATE SCHEMA IF NOT EXISTS jambones;
USE jambones;

-- Erstellen der service_providers Tabelle
CREATE TABLE IF NOT EXISTS service_providers (
  service_provider_sid CHAR(36) NOT NULL,
  name VARCHAR(64) NOT NULL,
  description VARCHAR(255),
  root_domain VARCHAR(128),
  registration_hook VARCHAR(255),
  ms_teams_fqdn VARCHAR(255),
  created_at DATETIME NOT NULL,
  updated_at DATETIME NOT NULL,
  PRIMARY KEY (service_provider_sid),
  UNIQUE KEY service_providers_name_idx (name),
  UNIQUE KEY service_providers_root_domain_idx (root_domain)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Erstellen der accounts Tabelle
CREATE TABLE IF NOT EXISTS accounts (
  account_sid CHAR(36) NOT NULL,
  service_provider_sid CHAR(36) NOT NULL,
  name VARCHAR(64) NOT NULL,
  sip_realm VARCHAR(132),
  registration_hook VARCHAR(255),
  device_calling_application_sid CHAR(36),
  is_active BOOLEAN NOT NULL DEFAULT true,
  created_at DATETIME NOT NULL,
  updated_at DATETIME NOT NULL,
  PRIMARY KEY (account_sid),
  UNIQUE KEY accounts_name_idx (name, service_provider_sid),
  UNIQUE KEY accounts_sip_realm_idx (sip_realm),
  KEY accounts_service_provider_sid_idx (service_provider_sid),
  KEY accounts_is_active_idx (is_active),
  CONSTRAINT accounts_service_provider_sid_fk
    FOREIGN KEY (service_provider_sid)
    REFERENCES service_providers (service_provider_sid)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Erstellen der applications Tabelle
CREATE TABLE IF NOT EXISTS applications (
  application_sid CHAR(36) NOT NULL,
  account_sid CHAR(36) NOT NULL,
  name VARCHAR(64) NOT NULL,
  call_hook VARCHAR(255) NOT NULL,
  call_status_hook VARCHAR(255),
  messaging_hook VARCHAR(255),
  status_hook VARCHAR(255),
  app_json TEXT,
  speech_synthesis_vendor VARCHAR(64),
  speech_synthesis_language VARCHAR(12),
  speech_synthesis_voice VARCHAR(64),
  speech_recognizer_vendor VARCHAR(64),
  speech_recognizer_language VARCHAR(64),
  created_at DATETIME NOT NULL,
  updated_at DATETIME NOT NULL,
  PRIMARY KEY (application_sid),
  UNIQUE KEY applications_name_idx (account_sid, name),
  KEY applications_account_sid_idx (account_sid),
  CONSTRAINT applications_account_sid_fk
    FOREIGN KEY (account_sid)
    REFERENCES accounts (account_sid)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Erstellen der voip_carriers Tabelle
CREATE TABLE IF NOT EXISTS voip_carriers (
  voip_carrier_sid CHAR(36) NOT NULL,
  name VARCHAR(64) NOT NULL,
  description VARCHAR(255),
  account_sid CHAR(36) NOT NULL,
  application_sid CHAR(36),
  e164_leading_plus BOOLEAN NOT NULL DEFAULT false,
  requires_register BOOLEAN NOT NULL DEFAULT false,
  register_username VARCHAR(64),
  register_password VARCHAR(64),
  register_sip_realm VARCHAR(64),
  register_from_user VARCHAR(64),
  register_from_domain VARCHAR(255),
  register_public_ip_in_contact BOOLEAN NOT NULL DEFAULT false,
  tech_prefix VARCHAR(16),
  inbound_auth_username VARCHAR(64),
  inbound_auth_password VARCHAR(64),
  diversion VARCHAR(32),
  is_active BOOLEAN NOT NULL DEFAULT true,
  created_at DATETIME NOT NULL,
  updated_at DATETIME NOT NULL,
  PRIMARY KEY (voip_carrier_sid),
  UNIQUE KEY voip_carriers_name_account_idx (name, account_sid),
  KEY voip_carriers_account_sid_idx (account_sid),
  KEY voip_carriers_application_sid_idx (application_sid),
  KEY voip_carriers_is_active_idx (is_active),
  CONSTRAINT voip_carriers_account_sid_fk
    FOREIGN KEY (account_sid)
    REFERENCES accounts (account_sid)
    ON DELETE CASCADE,
  CONSTRAINT voip_carriers_application_sid_fk
    FOREIGN KEY (application_sid)
    REFERENCES applications (application_sid)
    ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Erstellen der phone_numbers Tabelle
CREATE TABLE IF NOT EXISTS phone_numbers (
  phone_number_sid CHAR(36) NOT NULL,
  number VARCHAR(32) NOT NULL,
  voip_carrier_sid CHAR(36),
  account_sid CHAR(36) NOT NULL,
  application_sid CHAR(36),
  created_at DATETIME NOT NULL,
  updated_at DATETIME NOT NULL,
  PRIMARY KEY (phone_number_sid),
  UNIQUE KEY phone_numbers_number_idx (number),
  KEY phone_numbers_voip_carrier_sid_idx (voip_carrier_sid),
  KEY phone_numbers_account_sid_idx (account_sid),
  KEY phone_numbers_application_sid_idx (application_sid),
  CONSTRAINT phone_numbers_voip_carrier_sid_fk
    FOREIGN KEY (voip_carrier_sid)
    REFERENCES voip_carriers (voip_carrier_sid)
    ON DELETE CASCADE,
  CONSTRAINT phone_numbers_account_sid_fk
    FOREIGN KEY (account_sid)
    REFERENCES accounts (account_sid)
    ON DELETE CASCADE,
  CONSTRAINT phone_numbers_application_sid_fk
    FOREIGN KEY (application_sid)
    REFERENCES applications (application_sid)
    ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Initial admin service provider
INSERT INTO service_providers 
(service_provider_sid, name, description, created_at, updated_at) 
VALUES 
('2a547c4c-5d5d-4f25-96a4-39f36235062d', 'default service provider', 'admin service provider', NOW(), NOW());

-- Initial admin account
INSERT INTO accounts 
(account_sid, service_provider_sid, name, sip_realm, created_at, updated_at) 
VALUES 
('9351f46a-678c-43f5-b8a6-d4eb58d131af', '2a547c4c-5d5d-4f25-96a4-39f36235062d', 'admin account', 'sip.local', NOW(), NOW()); 