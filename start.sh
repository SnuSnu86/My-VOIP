#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"

if [ -f .env ]; then
  set -a
  . ./.env
  set +a
fi

export PUBLIC_IP="${PUBLIC_IP:-89.117.55.125}"
export DRACHTIO_HOST="${DRACHTIO_HOST:-$PUBLIC_IP}"
export WEBAPP_PORT="${WEBAPP_PORT:-3002}"
export API_PORT="${API_PORT:-3005}"

echo "Umgebungsvariablen gesetzt: PUBLIC_IP=$PUBLIC_IP, DRACHTIO_HOST=$DRACHTIO_HOST, WEBAPP_PORT=$WEBAPP_PORT, API_PORT=$API_PORT"

# Container stoppen, falls sie laufen
echo "Stoppe laufende Container..."
docker-compose down

if ss -ltn "( sport = :$WEBAPP_PORT )" | grep -q ":$WEBAPP_PORT"; then
  echo "FEHLER: Port $WEBAPP_PORT ist bereits belegt. Bitte WEBAPP_PORT in .env ändern oder den belegenden Prozess stoppen."
  ss -ltnp | grep ":$WEBAPP_PORT" || true
  exit 1
fi

if ss -ltn "( sport = :$API_PORT )" | grep -q ":$API_PORT"; then
  echo "FEHLER: Port $API_PORT ist bereits belegt. Bitte API_PORT in .env ändern oder den belegenden Prozess stoppen."
  ss -ltnp | grep ":$API_PORT" || true
  exit 1
fi

# API-Server-Image mit dem fehlenden 'request'-Modul bauen
echo "Baue API-Server-Image mit dem fehlenden 'request'-Modul..."
docker build -t jambonz-api-fixed -f Dockerfile-api-fix .

# Container starten
echo "Starte Container..."
docker-compose up -d

# Warten, bis MySQL bereit ist
echo "Warte auf MySQL..."
for i in $(seq 1 30); do
  if docker-compose exec -T mysql mysqladmin ping -h localhost -u root '-pJambonzR0ck$' --silent; then
    break
  fi
  if [ "$i" = "30" ]; then
    echo "FEHLER: MySQL wurde nicht rechtzeitig bereit."
    exit 1
  fi
  sleep 2
done

echo "Prüfe Datenbank..."
docker-compose exec -T mysql mysql -u root '-pJambonzR0ck$' -D jambones -e "SELECT COUNT(*) AS service_providers FROM service_providers; SELECT COUNT(*) AS accounts FROM accounts;" >/dev/null

echo "Prüfe Containerstatus..."
docker-compose ps

restarting_services="$(docker-compose ps --services --filter status=restarting || true)"
if [ -n "$restarting_services" ]; then
  echo "FEHLER: Mindestens ein Container startet neu. Details:"
  docker-compose ps --status restarting
  exit 1
fi

echo "Jambonz Mini ist gestartet!"
echo "Webinterface: http://$PUBLIC_IP:$WEBAPP_PORT"
echo "API-Server: http://$PUBLIC_IP:$API_PORT"
echo ""
echo "Service-Ports:"
echo "- SBC Call Router: http://$PUBLIC_IP:4000"
echo "- SBC Registrar: http://$PUBLIC_IP:4001"
echo "- SBC Inbound: http://$PUBLIC_IP:4002"
echo "- SBC Outbound: http://$PUBLIC_IP:4003"
echo "- SIP: $PUBLIC_IP:5060 (UDP/TCP)"
echo "- Drachtio Admin: $PUBLIC_IP:9022" 
