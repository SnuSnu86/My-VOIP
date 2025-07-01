#!/bin/bash

# Jambonz Mini Health Check Script
# Überprüft alle Services und deren Verbindungen

PUBLIC_IP=${PUBLIC_IP:-89.117.55.125}

echo "=== JAMBONZ MINI HEALTH CHECK ==="
echo "Datum: $(date)"
echo "Public IP: $PUBLIC_IP"
echo ""

# Funktion für HTTP-Tests
check_http() {
    local url=$1
    local service=$2
    local timeout=${3:-5}
    
    if curl -s --max-time $timeout "$url" > /dev/null 2>&1; then
        echo "✅ $service: OK"
        return 0
    else
        echo "❌ $service: FEHLER"
        return 1
    fi
}

# Funktion für TCP-Port-Tests
check_port() {
    local host=$1
    local port=$2
    local service=$3
    local timeout=${4:-3}
    
    if timeout $timeout bash -c "</dev/tcp/$host/$port" 2>/dev/null; then
        echo "✅ $service: Port $port erreichbar"
        return 0
    else
        echo "❌ $service: Port $port nicht erreichbar"
        return 1
    fi
}

echo "=== DOCKER CONTAINER STATUS ==="
docker-compose ps

echo ""
echo "=== SERVICE HEALTH CHECKS ==="

# MySQL Health Check
echo "🔍 MySQL-Datenbank..."
if docker-compose exec -T mysql mysqladmin ping -h localhost -u root -pJambonzR0ck$ > /dev/null 2>&1; then
    echo "✅ MySQL: Verbindung OK"
    # Prüfe Tabellen
    TABLE_COUNT=$(docker-compose exec -T mysql mysql -u admin -pJambonzR0ck$ jambones -e "SHOW TABLES;" 2>/dev/null | wc -l)
    if [ $TABLE_COUNT -gt 1 ]; then
        echo "✅ MySQL: $((TABLE_COUNT-1)) Tabellen gefunden"
    else
        echo "⚠️  MySQL: Keine Tabellen gefunden - Datenbank möglicherweise nicht initialisiert"
    fi
else
    echo "❌ MySQL: Verbindung fehlgeschlagen"
fi

# Redis Health Check
echo "🔍 Redis-Cache..."
if docker-compose exec -T redis redis-cli ping > /dev/null 2>&1; then
    echo "✅ Redis: Verbindung OK"
else
    echo "❌ Redis: Verbindung fehlgeschlagen"
fi

# API Server Health Check
echo "🔍 API-Server..."
check_http "http://$PUBLIC_IP:3005/v1/health" "API-Server"

# Web Interface Health Check
echo "🔍 Web-Interface..."
check_http "http://$PUBLIC_IP:3001" "Web-Interface"

# SBC Services Health Checks
echo "🔍 SBC-Services..."
check_http "http://$PUBLIC_IP:4000" "SBC Call Router"
check_port "$PUBLIC_IP" "4001" "SBC Registrar"
check_port "$PUBLIC_IP" "4002" "SBC Inbound"
check_port "$PUBLIC_IP" "4003" "SBC Outbound"

# SIP Port Check
echo "🔍 SIP-Services..."
check_port "$PUBLIC_IP" "5060" "SIP (UDP/TCP)"
check_port "$PUBLIC_IP" "9022" "Drachtio Admin"

# RTPEngine Check
echo "🔍 RTPEngine..."
check_port "$PUBLIC_IP" "22222" "RTPEngine (UDP)"

echo ""
echo "=== DRACHTIO VERBINDUNGSTEST ==="
# Test Drachtio-Verbindung von SBC-Services
DRACHTIO_STATUS=$(docker-compose exec -T drachtio drachtio-admin -h 127.0.0.1 -p 9022 -s cymru -c "show status" 2>/dev/null | grep -c "drachtio")
if [ $DRACHTIO_STATUS -gt 0 ]; then
    echo "✅ Drachtio: Admin-Interface funktioniert"
else
    echo "❌ Drachtio: Admin-Interface nicht erreichbar"
fi

echo ""
echo "=== LOG-ANALYSE (letzte 10 Zeilen) ==="
echo "🔍 Kritische Fehler in den Logs..."

# Prüfe auf häufige Fehler
ERROR_COUNT=$(docker-compose logs --tail=100 2>/dev/null | grep -i "error\|failed\|fatal" | wc -l)
if [ $ERROR_COUNT -gt 0 ]; then
    echo "⚠️  $ERROR_COUNT Fehler in den letzten 100 Log-Zeilen gefunden"
    echo "Häufigste Fehler:"
    docker-compose logs --tail=100 2>/dev/null | grep -i "error\|failed\|fatal" | head -5
else
    echo "✅ Keine kritischen Fehler in den letzten Logs"
fi

echo ""
echo "=== NETZWERK-KONNEKTIVITÄT ==="
# Prüfe Internet-Verbindung
if ping -c 1 8.8.8.8 > /dev/null 2>&1; then
    echo "✅ Internet-Verbindung: OK"
else
    echo "❌ Internet-Verbindung: Fehler"
fi

echo ""
echo "=== ZUSAMMENFASSUNG ==="
CONTAINER_COUNT=$(docker-compose ps -q | wc -l)
RUNNING_COUNT=$(docker-compose ps | grep "Up" | wc -l)
echo "Container: $RUNNING_COUNT/$CONTAINER_COUNT laufen"

if [ $RUNNING_COUNT -eq $CONTAINER_COUNT ]; then
    echo "🎉 Alle Services laufen!"
    echo ""
    echo "Zugriff:"
    echo "- Web-Interface: http://$PUBLIC_IP:3001 (admin/admin)"
    echo "- API-Server: http://$PUBLIC_IP:3005"
else
    echo "⚠️  Nicht alle Services laufen - prüfen Sie die Logs!"
fi

echo ""
echo "Für detaillierte Logs: docker-compose logs [service-name]"
echo "Beispiel: docker-compose logs drachtio" 