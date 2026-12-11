# Klettertagebuch 7c – Web-App für mehrere Kletterpartner

## Enthalten
- `index.html`: Mobiloptimierte Anwendung für iPhone, iPad und PC.
- `config.js`: Einmalig Supabase-Projektadresse und **Publishable/anon Key** eintragen.
- `supabase.sql`: Tabelle mit Row Level Security (RLS). Jedes Konto sieht und bearbeitet nur eigene Einträge.
- `seed.js`: 14 bekannte Routendurchgänge vom 8. und 10.12.2026, importierbar **nur in das eigene leere Konto**.
- `manifest.webmanifest`: Home-Bildschirm-Verknüpfung.

## Einrichtung – einmalig
1. Auf https://supabase.com ein Projekt anlegen. Unter **SQL Editor** den Inhalt von `supabase.sql` ausführen.
2. In Supabase unter **Authentication > Providers > Email** E-Mail/Passwort aktivieren; E-Mail-Bestätigung empfohlen. In den URL-Einstellungen die später verwendete HTTPS-Webadresse als Site URL setzen und bei Bedarf Redirect URLs ergänzen.
3. Unter **Project Settings / API** die Project URL und den **publishable key** (alternativ älteren anon/public key) kopieren. Beide in `config.js` eintragen. **Niemals den secret/service_role key in diese Datei eintragen!**
4. Alle fünf Dateien gemeinsam auf einen HTTPS-Host veröffentlichen, z. B. Netlify Drop (https://app.netlify.com/drop) oder GitHub Pages. Beim Drag-and-drop-Hosting den **entpackten Ordner** hochladen, nicht bloß `index.html`.
5. HTTPS-Webadresse im Browser öffnen, eigenes Konto anlegen und gegebenenfalls Bestätigungs-E-Mail öffnen. Die Kletterpartner legen jeweils eigene Konten an.
6. Unter **Daten** können die 14 historischen Routen einmalig in dein **eigenes leeres Konto** importiert werden. Nicht bei den Kletterpartnern importieren.
7. iPhone: veröffentlichte HTTPS-Adresse in Safari öffnen → Teilen → **Zum Home-Bildschirm**.

## Wichtige Grenzen
- Die App ist **noch nicht online bereitgestellt**; du benötigst ein eigenes Hosting- und Supabase-Projekt.
- Es gibt **keine gemeinsame Einsicht in die Tagebücher anderer Partner**. Mehrere Konten sind vorhanden, aber bewusst voneinander getrennt. Eine gemeinsame Gruppenansicht kann später ergänzt werden.
- Keine Offline-Synchronisation. Für Anmeldung, Anzeigen und Speichern wird Internet benötigt.
- Die Datenbank enthält die Nutzerdaten. Supabase-Kosten und Gratislimits hängen vom gewählten Tarif ab.
- Export als CSV möglich. Regelmäßige Datensicherungen empfohlen.
- Die App wurde hier als Dateien erstellt; ein vollständiger Live-Test mit einem Supabase-Projekt konnte ohne deine Zugangsdaten nicht durchgeführt werden.
