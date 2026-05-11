#!/bin/sh

PUBLIC_IP="${PUBLIC_IP:-89.117.55.125}"
API_PORT="${API_PORT:-3005}"
REACT_APP_API_BASE_URL="${REACT_APP_API_BASE_URL:-http://${PUBLIC_IP}:${API_PORT}/v1}"
export REACT_APP_API_BASE_URL

echo "🚀 Starte Jambonz Web-Interface..."
echo "📡 API Base URL: ${REACT_APP_API_BASE_URL}"

# Patche alle Dateien die die alte URL enthalten
echo "🔧 Patche API-URLs in allen Dateien..."
sed -i "s|window.JAMBONZ = { API_BASE_URL: \".*\" }|window.JAMBONZ = { API_BASE_URL: \"${REACT_APP_API_BASE_URL}\" }|g" /opt/app/dist/index.html
find /opt/app/dist -type f \( -name "*.html" -o -name "*.js" -o -name "*.css" \) -exec grep -l "3000/v1\|localhost:3000" {} \; | while read file; do
    echo "Patching: $file"
    sed -i "s|http://[0-9A-Za-z._-]*:3000/v1|${REACT_APP_API_BASE_URL}|g" "$file"
    sed -i "s|localhost:3000|$(echo "$REACT_APP_API_BASE_URL" | sed 's|^http://||; s|/v1$||')|g" "$file"
done

echo "✅ API-URLs gepatcht"
echo "🌐 Starte Web-Interface auf Port 3000"

# Führe das ursprüngliche Entrypoint aus
exec /entrypoint.sh "$@"
