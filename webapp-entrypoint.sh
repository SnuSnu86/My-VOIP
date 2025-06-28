#!/bin/sh

# Ersetze die API-URL in der gebauten React-App
# Dies ist ein Workaround, da React-Umgebungsvariablen zur Build-Zeit eingebettet werden

echo "Fixing API URL in webapp..."

# Finde und ersetze die API-URL in den JavaScript-Dateien UND der HTML-Datei
find /opt/app/dist -name "*.js" -type f -exec sed -i 's|http://[^/]*:3000/v1|http://89.117.55.125:3005/v1|g' {} \;
find /opt/app/dist -name "*.js" -type f -exec sed -i 's|http://localhost:3000/v1|http://89.117.55.125:3005/v1|g' {} \;
# WICHTIG: Auch die HTML-Datei korrigieren!
sed -i 's|http://89.117.55.125:3000/v1|http://89.117.55.125:3005/v1|g' /opt/app/dist/index.html

echo "API URL fixed. Starting webapp..."

# Starte den ursprünglichen Entrypoint
exec /entrypoint.sh "$@" 