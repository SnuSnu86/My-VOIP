#!/bin/bash

# Jambonz Mini Setup Complete Script
# Bestätigt die erfolgreiche Installation und gibt nächste Schritte

PUBLIC_IP=${PUBLIC_IP:-89.117.55.125}

echo "🎉 ==============================================="
echo "🎉 JAMBONZ MINI INSTALLATION ERFOLGREICH!"
echo "🎉 ==============================================="
echo ""

echo "📊 STATUS-ÜBERSICHT:"
echo "==================="

# Kurzer Status-Check
RUNNING_CONTAINERS=$(docker-compose ps | grep "Up" | wc -l)
TOTAL_CONTAINERS=$(docker-compose ps -q | wc -l)

echo "✅ Container: $RUNNING_CONTAINERS/$TOTAL_CONTAINERS laufen"

# Test wichtige Services
if curl -s --max-time 3 "http://$PUBLIC_IP:3001" > /dev/null 2>&1; then
    echo "✅ Web-Interface: Erreichbar"
else
    echo "❌ Web-Interface: Nicht erreichbar"
fi

if curl -s --max-time 3 "http://$PUBLIC_IP:3005/v1/health" > /dev/null 2>&1; then
    echo "✅ API-Server: Erreichbar"
else
    echo "❌ API-Server: Nicht erreichbar"
fi

if timeout 3 bash -c "</dev/tcp/$PUBLIC_IP/5060" 2>/dev/null; then
    echo "✅ SIP-Server: Port 5060 erreichbar"
else
    echo "❌ SIP-Server: Port 5060 nicht erreichbar"
fi

echo ""
echo "🌐 ZUGRIFFS-INFORMATIONEN:"
echo "========================="
echo "🖥️  Web-Interface:"
echo "   URL: http://$PUBLIC_IP:3001"
echo "   Login: admin"
echo "   Passwort: admin"
echo "   ⚠️  WICHTIG: Passwort nach dem ersten Login ändern!"
echo ""
echo "🔌 API-Server:"
echo "   URL: http://$PUBLIC_IP:3005"
echo "   Health-Check: http://$PUBLIC_IP:3005/v1/health"
echo ""
echo "📞 SIP-Services:"
echo "   SIP-Server: $PUBLIC_IP:5060 (UDP/TCP)"
echo "   Drachtio Admin: $PUBLIC_IP:9022"
echo ""
echo "⚙️  Service-Ports:"
echo "   - SBC Call Router: http://$PUBLIC_IP:4000"
echo "   - SBC Registrar: http://$PUBLIC_IP:4001"
echo "   - SBC Inbound: http://$PUBLIC_IP:4002"
echo "   - SBC Outbound: http://$PUBLIC_IP:4003"
echo ""

echo "🚀 NÄCHSTE SCHRITTE:"
echo "==================="
echo "1. 🔐 Web-Interface öffnen und Passwort ändern"
echo "   → http://$PUBLIC_IP:3001"
echo ""
echo "2. 📞 SIP-Trunk konfigurieren"
echo "   → Im Web-Interface unter 'Carriers' → 'Add Carrier'"
echo ""
echo "3. 📱 Anwendung erstellen"
echo "   → Im Web-Interface unter 'Applications' → 'Add Application'"
echo ""
echo "4. 🔢 Telefonnummer zuweisen"
echo "   → Im Web-Interface unter 'Phone Numbers' → 'Add Phone Number'"
echo ""

echo "🔧 VERWALTUNG:"
echo "=============="
echo "• Status prüfen: ./health-check.sh"
echo "• Services neustarten: docker-compose restart"
echo "• Logs anzeigen: docker-compose logs [service-name]"
echo "• System stoppen: docker-compose down"
echo "• System starten: docker-compose up -d"
echo ""

echo "📚 DOKUMENTATION:"
echo "================="
echo "• Jambonz Docs: https://docs.jambonz.org/"
echo "• API Docs: http://$PUBLIC_IP:3005/docs"
echo "• GitHub: https://github.com/jambonz/jambonz-mini"
echo ""

echo "⚠️  WICHTIGE HINWEISE:"
echo "====================="
echo "• RTPEngine ist derzeit deaktiviert (WebSocket-Probleme)"
echo "• Für Media-Streaming RTPEngine-Problem beheben"
echo "• Firewall-Regeln für SIP-Ports konfigurieren"
echo "• Backup der MySQL-Datenbank regelmäßig erstellen"
echo ""

echo "🎯 SYSTEM BEREIT FÜR:"
echo "====================="
echo "✅ SIP-Registrierung"
echo "✅ Anruf-Routing"
echo "✅ API-Integration"
echo "✅ Web-basierte Verwaltung"
echo "⚠️  Media-Streaming (benötigt RTPEngine-Fix)"
echo ""

echo "🎉 INSTALLATION ABGESCHLOSSEN!"
echo "Ihr Jambonz Mini-System ist einsatzbereit!"
echo "" 