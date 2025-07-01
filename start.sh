#!/bin/bash

# Umgebungsvariablen setzen
export PUBLIC_IP=89.117.55.125
export DRACHTIO_HOST=89.117.55.125

echo "Umgebungsvariablen gesetzt: PUBLIC_IP=$PUBLIC_IP, DRACHTIO_HOST=$DRACHTIO_HOST"

# Container stoppen, falls sie laufen
echo "Stoppe laufende Container..."
docker-compose down

# API-Server-Image mit dem fehlenden 'request'-Modul bauen
echo "Baue API-Server-Image mit dem fehlenden 'request'-Modul..."
docker build -t jambonz-api-fixed -f Dockerfile-api-fix .

# Container starten
echo "Starte Container..."
docker-compose up -d

# Warten, bis MySQL bereit ist
echo "Warte auf MySQL..."
sleep 10

# Datenbank initialisieren
echo "Initialisiere Datenbank..."
docker-compose exec -T mysql mysql -u root -pJambonzR0ck$ < db-init.sql

echo "Jambonz Mini ist gestartet!"
echo "Webinterface: http://$PUBLIC_IP:3001"
echo "API-Server: http://$PUBLIC_IP:3005"
echo ""
echo "Service-Ports:"
echo "- SBC Call Router: http://$PUBLIC_IP:4000"
echo "- SBC Registrar: http://$PUBLIC_IP:4001"
echo "- SBC Inbound: http://$PUBLIC_IP:4002"
echo "- SBC Outbound: http://$PUBLIC_IP:4003"
echo "- SIP: $PUBLIC_IP:5060 (UDP/TCP)"
echo "- Drachtio Admin: $PUBLIC_IP:9022" 