### Offizielle Anleitung zur Installation von Jambonz Mini auf Ubuntu Server  

Hier ist eine strukturierte Anleitung basierend auf den Suchergebnissen, die Sie bei der fehlerfreien Einrichtung unterstützt:

---

#### **1. Voraussetzungen vorbereiten**  
- **Ubuntu Server installieren**:  
  Verwenden Sie eine **Ubuntu Server LTS-Version** (z. B. 22.04) als Basis. Die Ubuntu Server-Dokumentation bietet Schritt-für-Schritt-Anleitungen für die Installation [citation:3][citation:5].  
  - Wählen Sie bei der Installation die Option *"Minimale Installation"* oder *"Server-Installation"*, um Ressourcen zu sparen.  
  - Aktivieren Sie **SSH-Zugang** für Fernwartung.  

- **System aktualisieren**:  
  ```bash  
  sudo apt update && sudo apt upgrade -y  
  ```  

- **Erforderliche Tools installieren**:  
  ```bash  
  sudo apt install -y git curl build-essential  
  ```  

---

#### **2. Jambonz-Komponenten bereitstellen**  
Jambonz Mini besteht aus **SBC (Session Border Controller)** und **Feature Server** auf einem Server [citation:1][citation:6].  

- **MySQL-Datenbank einrichten**:  
  ```bash  
  sudo apt install -y mysql-server  
  sudo mysql_secure_installation  # Passwort setzen und Sicherheitseinstellungen anpassen  
  ```  

- **Jambonz Core Feature Server klonen und installieren**:  
  ```bash  
  git clone https://github.com/jambonz/jambones-feature-server.git  
  cd jambones-feature-server  
  npm install  # Node.js muss installiert sein (z. B. via nvm)  
  ```  
  *Hinweis: Details zur Konfiguration finden Sie in der [Jambonz-Dokumentation](https://github.com/jambonz) [citation:4].*  

- **SBC (Session Border Controller) einrichten**:  
  Folgen Sie der offiziellen Anleitung für die SBC-Installation:  
  ```bash  
  # Beispiel für Docker-Container (falls verfügbar):  
  docker run -d --name jambonz-sbc -p 5060:5060 jambonz/sbc  
  ```  
  *Für detaillierte Schritte konsultieren Sie die [Jambonz-GitHub-Repositories](https://github.com/jambonz) [citation:6].*  

---

#### **3. Konfiguration und Tests**  
- **Datenbankverbindung prüfen**:  
  Stellen Sie sicher, dass MySQL für Jambonz-Benutzer zugänglich ist (z. B. via `mysql -u root -p`).  

- **System testen**:  
  Führen Sie nach der Installation Tests durch, um die **50–75 gleichzeitigen Anrufe** zu validieren [citation:1][citation:2].  
  - Nutzen Sie Tools wie `sipp` oder `Jambonz-Dashboard` für Lasttests.  

- **Dokumentation erstellen**:  
  Erstellen Sie eine **Checkliste** mit:  
  - Server-IP, Ports (z. B. 5060/UDP für SIP),  
  - MySQL-Zugangsdaten,  
  - Backup-Strategien [citation:2].  

---

#### **4. Automatisierung (optional)**  
Für wiederkehrende Deployments können Sie **Ubuntu-Automatisierungstools** wie `cloud-init` oder `ansible` nutzen [citation:7].  
- Beispiel mit `cloud-init`:  
  ```yaml  
  #cloud-config  
  packages:  
    - mysql-server  
    - nodejs  
  runcmd:  
    - git clone https://github.com/jambonz/jambones-feature-server  
    - cd jambones-feature-server && npm install  
  ```  

---

#### **Wichtige Hinweise**  
- **Firewall**: Öffnen Sie SIP/ RTP-Ports (z. B. 5060/UDP, 16384–32767/UDP).  
- **Monitoring**: Nutzen Sie `htop` oder `nmon`, um CPU/ RAM-Auslastung zu überwachen.  
- **Updates**: Planen Sie regelmäßige Updates mit `unattended-upgrades`.  

Bei Fragen zu spezifischen Fehlern konsultieren Sie die [Jambonz-Community](https://github.com/jambonz) oder die offizielle Dokumentation.  

--- 

📌 *Quellen: [1][2][3][4][5][6][7]*