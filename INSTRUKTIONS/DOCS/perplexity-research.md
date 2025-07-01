# PERPLEXITY RESEARCH

Um sicherzustellen, dass nach der Installation von **jambonz mini** auf deinem Ubuntu-Server alle Komponenten korrekt funktionieren, solltest du systematisch vorgehen. Hier sind die wichtigsten Schritte zur Überprüfung:
## 1. **pm2-Prozesse prüfen**

Überprüfe, ob alle Node.js-Anwendungen (SBC, API-Server, Webapp, etc.) laufen:

```bash
pm2 list
```

Du solltest für jede Komponente (jambonz-api-server, sbc-inbound, sbc-outbound, sbc-registrar, sbc-call-router, jambonz-webapp) einen laufenden Prozess sehen[1](https://www.jambonz.org/docs/open-source/self-host/).

## 2. **Logfiles einsehen**

- **pm2-Logs:**
    
```bash
pm2 logs
```    
    
- **Spezifische Logs:**  
    Die Logs der einzelnen Anwendungen findest du in `/home/admin/.pm2/logs/`. Prüfe auf Fehlermeldungen, besonders in den Dateien wie `jambonz-api-server.log`, `jambonz-sbc-inbound.log`, etc.[1](https://www.jambonz.org/docs/open-source/self-host/)
    
- **rtpengine-Logs:**
    
```bash
cat /var/log/daemon.log | grep rtpengine
```    
    
    Damit überprüfst du, ob der Media-Server korrekt läuft[1](https://www.jambonz.org/docs/open-source/self-host/).
## 3. **Dienste und Ports prüfen**

- **rtpengine:**
    
```bash
systemctl status rtpengine
```    
    
    Der Status sollte `active (running)` anzeigen[1](https://www.jambonz.org/docs/open-source/self-host/).
    
- **MySQL und Redis:**
    
```bash
systemctl status mysql systemctl status redis
```    
    
- **Ports:**  
    Prüfe mit `netstat -tuln` oder `ss -tuln`, ob die benötigten Ports (z.B. SIP, HTTP, WebSockets) offen und in Nutzung sind.
## 4. **Webinterface und API testen**

- **Webinterface:**  
    Öffne im Browser die Webapp (z.B. `http://<deine-server-ip>:3000`).  
    Melde dich mit den Standard- oder von dir gesetzten Zugangsdaten an.
    
- **API:**  
    Teste die API mit einem Tool wie `curl` oder Postman:
    
```bash
curl http://localhost:4000/v1/status
```    
    
    Erwarte eine Antwort mit Statusinformationen.
## 5. **Funktionalität testen**

- **Anrufe:**  
    Versuche, einen SIP-Anruf über ein SIP-Client (z.B. Linphone) zu tätigen.
    
- **Registrierung:**  
    Prüfe, ob sich ein SIP-Client erfolgreich registrieren kann.
    
- **Logs:**  
    Beobachte die Logs während der Tests, um Fehler oder Warnungen zu erkennen.
## 6. **Netzwerk und Sicherheit prüfen**

- **Firewall:**  
    Stelle sicher, dass die Firewall die benötigten Ports freigibt.
    
- **Sicherheitskonfiguration:**  
    Prüfe, ob alle Passwörter (MySQL, Redis, API) sicher und nicht auf Standardwerten belassen wurden[1](https://www.jambonz.org/docs/open-source/self-host/).

**Zusammenfassung:**  
Mit diesen Schritten kannst du sicherstellen, dass alle Komponenten von jambonz mini korrekt laufen und die wichtigsten Funktionen verfügbar sind. Regelmäßige Überprüfung der Logs und Dienste hilft, Probleme frühzeitig zu erkennen und zu beheben[1](https://www.jambonz.org/docs/open-source/self-host/).

1. [https://www.jambonz.org/docs/open-source/self-host/](https://www.jambonz.org/docs/open-source/self-host/)
2. [https://www.mdpi.com/1996-1944/16/7/2808](https://www.mdpi.com/1996-1944/16/7/2808)
3. [https://ieeexplore.ieee.org/document/10066785/](https://ieeexplore.ieee.org/document/10066785/)
4. [https://www.mdpi.com/2313-0105/9/4/215](https://www.mdpi.com/2313-0105/9/4/215)
5. [https://edj.journals.ekb.eg/article_201878.html](https://edj.journals.ekb.eg/article_201878.html)
6. [https://www.semanticscholar.org/paper/85834693d41e2e48e0d70cef80787999c35a3838](https://www.semanticscholar.org/paper/85834693d41e2e48e0d70cef80787999c35a3838)
7. [http://link.springer.com/10.1007/s40999-016-0141-z](http://link.springer.com/10.1007/s40999-016-0141-z)
8. [https://www.semanticscholar.org/paper/1787fe550f01289002dd507d28a9a72e7705661e](https://www.semanticscholar.org/paper/1787fe550f01289002dd507d28a9a72e7705661e)
9. [https://www.semanticscholar.org/paper/b621fce61cf6f5edbaf33811a869530e91caf02a](https://www.semanticscholar.org/paper/b621fce61cf6f5edbaf33811a869530e91caf02a)
10. [https://www.freelancer.com/projects/linux/jambonz-mini-installation-ubuntu-server-39236037](https://www.freelancer.com/projects/linux/jambonz-mini-installation-ubuntu-server-39236037)
11. [https://github.com/jambonz/jambonz-webapp](https://github.com/jambonz/jambonz-webapp)
12. [https://github.com/jambonz/sbc-outbound/issues](https://github.com/jambonz/sbc-outbound/issues)
13. [https://docs.jambonz.org/guides/get-started/deployment-options](https://docs.jambonz.org/guides/get-started/deployment-options)
14. [https://www.freelancer.com/projects/linux/jambonz-mini-installation-ubuntu-server-39531827](https://www.freelancer.com/projects/linux/jambonz-mini-installation-ubuntu-server-39531827)
15. [https://www.e3s-conferences.org/10.1051/e3sconf/202338225006](https://www.e3s-conferences.org/10.1051/e3sconf/202338225006)
16. [https://blog.jambonz.org/deploying-jambonz-on-google-cloud](https://blog.jambonz.org/deploying-jambonz-on-google-cloud)
17. [https://blog.jambonz.org/installing-jambonz-using-aws-marketplace](https://blog.jambonz.org/installing-jambonz-using-aws-marketplace)
18. [https://www.youtube.com/watch?v=Mniskl22GDI](https://www.youtube.com/watch?v=Mniskl22GDI)
19. [https://www.youtube.com/watch?v=Rim812-p8mo](https://www.youtube.com/watch?v=Rim812-p8mo)