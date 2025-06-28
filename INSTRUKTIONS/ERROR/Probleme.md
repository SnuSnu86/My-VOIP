# Untersuchung
Nachdem ich die Situation gründlich untersucht habe, kann ich das Problem identifizieren und eine Lösung vorschlagen:

Das Hauptproblem ist, dass der API-Server nicht ordnungsgemäß funktioniert, da ihm das "request"-Modul fehlt. Dieses Modul ist erforderlich, aber derzeit versucht der Container immer wieder zu starten und schlägt dann fehl.

Für eine kurzfristige Lösung, um auf die Webapp zuzugreifen, kannst du dies tun:

1. Nutze direkt die Webapp-URL: http://89.117.55.125:3001
   - Diese URL umgeht den API-Server und zeigt dir die Login-Seite

2. Du wirst weiterhin die Fehlermeldung "The server cannot be reached" sehen, weil die Webapp erfolglos versucht, den API-Server zu kontaktieren

Um das vollständige System zum Laufen zu bringen, müsstest du:

1. Den API-Server neu erstellen und alle fehlenden NPM-Module installieren
2. Das Passwort-Format in der Datenbank korrigieren (Jambonz verwendet Argon2 statt Bcrypt für Passwort-Hashing)
3. Nginx richtig konfigurieren, um sowohl die Webapp als auch den API-Server zu proxen

Da dies eine komplexere Aufgabe ist und weitere Änderungen an der Konfiguration erfordert, empfehle ich, die offizielle Dokumentation von Jambonz zu konsultieren oder bei Bedarf deren Support zu kontaktieren.

Für den Moment solltest du in der Lage sein, die Jambonz-Weboberfläche unter http://89.117.55.125:3001 zu sehen, auch wenn der Login-Vorgang nicht funktioniert.

# Konsole Logs http://89.117.55.125:3001/
- Warnungen: Passwort-Felder sind auf einer unsicheren (http://) Seite vorhanden. Dies ist ein Sicherheitsrisiko, durch das Zugangsdaten gestohlen werden können.89.117.55.125:3001

- Fehler: Quellübergreifende (Cross-Origin) Anfrage blockiert: Die Gleiche-Quelle-Regel verbietet das Lesen der externen Ressource auf http://89.117.55.125:3000/v1/login. (Grund: CORS-Anfrage schlug fehl). Statuscode: (null).
2

- Warnungen: Die Ressource unter "http://89.117.55.125:3001/fonts/objectivity-medium-webfont.woff2" wurde vorab geladen ("link-preload"), aber nicht innerhalb der ersten Sekunden verwendet. Es wird eine Überprüfung empfohlen, ob alle preload-Attribute korrekt gesetzt sind. 89.117.55.125:3001

- Warnungen: Die Ressource unter "http://89.117.55.125:3001/fonts/objectivity-bold-webfont.woff2" wurde vorab geladen ("link-preload"), aber nicht innerhalb der ersten Sekunden verwendet. Es wird eine Überprüfung empfohlen, ob alle preload-Attribute korrekt gesetzt sind. 89.117.55.125:3001

- Warnungen: Die Ressource unter "http://89.117.55.125:3001/fonts/objectivity-regular-webfont.woff2" wurde vorab geladen ("link-preload"), aber nicht innerhalb der ersten Sekunden verwendet. Es wird eine Überprüfung empfohlen, ob alle preload-Attribute korrekt gesetzt sind. 89.117.55.125:3001

- Warnungen: Die Ressource unter "http://89.117.55.125:3001/fonts/objectivity-boldslanted-webfont.woff2" wurde vorab geladen ("link-preload"), aber nicht innerhalb der ersten Sekunden verwendet. Es wird eine Überprüfung empfohlen, ob alle preload-Attribute korrekt gesetzt sind. 89.117.55.125:3001

- Warnungen: Die Ressource unter "http://89.117.55.125:3001/fonts/objectivity-regularslanted-webfont.woff2" wurde vorab geladen ("link-preload"), aber nicht innerhalb der ersten Sekunden verwendet. Es wird eine Überprüfung empfohlen, ob alle preload-Attribute korrekt gesetzt sind. 89.117.55.125:3001
