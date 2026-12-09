# Meine Räucherkammer (PWA)

Offlinefähige App für Räucherprodukte und Wurstwaren mit Bildern, Rezepten, Notizen, Preis, Gewicht, Suche und JSON-Backup.

## Auf GitHub Pages veröffentlichen
1. Neues **öffentliches** Repository auf GitHub erstellen, z. B. `raeucherkammer`.
2. Die Dateien `index.html`, `manifest.webmanifest`, `sw.js`, `icon-192.png` und `icon-512.png` in das Stammverzeichnis des Repositorys hochladen.
3. Unter **Settings > Pages** bei **Build and deployment** `Deploy from a branch` auswählen, Branch `main`, Ordner `/ (root)` und speichern.
4. Nach Veröffentlichung die unter Pages angezeigte HTTPS-Adresse auf dem iPhone in Safari öffnen.
5. In Safari **Teilen > Zum Home-Bildschirm** auswählen.

## Datenspeicherung
Alle Produkte inklusive Fotos liegen ausschließlich lokal in IndexedDB des jeweiligen Browsers. Es gibt **keine Synchronisierung** zwischen Geräten. Regelmäßig **Backup** herunterladen und auf anderen Geräten mit **Import** einspielen. Browserdaten löschen kann Daten entfernen.

Die App benötigt für die erste Installation eine Internetverbindung; danach stehen die zwischengespeicherten App-Dateien offline zur Verfügung.
