#!/bin/bash

echo "🔄 Jambonz Datenbank-Update wird gestartet..."
echo "⚠️  WARNUNG: Alle bestehenden Daten gehen verloren!"
echo ""
read -p "Möchten Sie fortfahren? (ja/nein): " confirm

if [ "$confirm" != "ja" ]; then
    echo "❌ Abgebrochen."
    exit 1
fi

echo ""
echo "📊 Aktuelle Tabellen vor dem Update:"
docker-compose exec mysql mysql -u admin -pJambonzR0ck$ jambones -e "SHOW TABLES;"

echo ""
echo "💾 Erstelle Backup der aktuellen Datenbank..."
docker-compose exec mysql mysqldump -u admin -pJambonzR0ck$ jambones > backup_$(date +%Y%m%d_%H%M%S).sql

echo ""
echo "🗄️  Führe vollständiges Datenbankschema aus..."
docker-compose exec -T mysql mysql -u admin -pJambonzR0ck$ jambones < db-complete-schema.sql

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Datenbank erfolgreich aktualisiert!"
    echo ""
    echo "📊 Neue Tabellen nach dem Update:"
    docker-compose exec mysql mysql -u admin -pJambonzR0ck$ jambones -e "SHOW TABLES;"
    
    echo ""
    echo "🎉 ERFOLGREICH! Ihre Jambonz-Datenbank entspricht jetzt der offiziellen Struktur."
    echo ""
    echo "📋 Nächste Schritte:"
    echo "1. Starten Sie die Container neu: docker-compose restart"
    echo "2. Testen Sie die Web-Oberfläche: http://89.117.55.125:3001"
    echo "3. Konfigurieren Sie Ihre VoIP-Carrier und Anwendungen"
else
    echo ""
    echo "❌ FEHLER beim Datenbankupdate!"
    echo "Überprüfen Sie die Logs und versuchen Sie es erneut."
    exit 1
fi 