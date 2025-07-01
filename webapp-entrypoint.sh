#!/bin/sh

# Jambonz Web-Interface Startup Script
echo "🚀 Starte Jambonz Web-Interface..."
echo "📡 API Base URL: ${REACT_APP_API_BASE_URL}"

# Patche die API-URL in HTML und JavaScript-Dateien zur Laufzeit
echo "🔧 Patche API-URLs in kompilierten Dateien..."
sed -i 's|http://89.117.55.125:3000/v1|http://89.117.55.125:3005/v1|g' /opt/app/dist/index.html
find /opt/app/dist -name "*.js" -type f -exec sed -i 's|http://89.117.55.125:3000/v1|http://89.117.55.125:3005/v1|g' {} \;

echo "✅ API-URLs gepatcht"
echo "🌐 Starte Web-Interface auf Port 3000"

# Führe das ursprüngliche Entrypoint aus
exec /entrypoint.sh "$@" 