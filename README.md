# AG-Verwaltung für den Ganztag

Kleine Web-App, mit der eine Schule ihre AG-Angebote, Anmeldungen und die Anwesenheit verwaltet.

> Hintergrund: Ich bin staatlich anerkannte Erzieherin und kenne den Ganztagsalltag aus der Praxis.
> Dieses Projekt ist mein Einstieg in die Softwareentwicklung. Ich baue die Software, die ich selbst gerne gehabt hätte.

## Funktionen

- [ ] Kinder anlegen, bearbeiten, löschen
- [ ] AGs anlegen, bearbeiten, löschen
- [ ] Kinder zu AGs anmelden (mit Prüfung auf freie Plätze)
- [ ] Anwesenheitsliste pro AG und Tag
- [ ] Übersicht: Welche AG ist voll, wo sind noch Plätze frei?

(Haken setzen, sobald etwas fertig ist. Das zeigt den Fortschritt.)

## Technik

| Bereich | Technologie |
|---|---|
| Backend | PHP 8.3, CodeIgniter 4 |
| Datenbank | MariaDB 11 |
| Betrieb | Docker, docker-compose |
| Tests / CI | PHPUnit, GitHub Actions |

## Starten

Voraussetzung: Docker ist installiert.

```bash
# 1. Passwörter festlegen
cp .env.example .env
# .env öffnen und die Passwörter ändern

# 2. Container bauen und starten
docker compose up -d --build

# 3. CodeIgniter 4 einmalig installieren (legt den Ordner src/ an)
docker compose run --rm app composer create-project codeigniter4/appstarter /tmp/ci4
docker compose run --rm app sh -c "cp -r /tmp/ci4/. /var/www/html/"
```

Danach erreichbar unter:

- App: http://localhost:8080
- phpMyAdmin (Datenbank ansehen): http://localhost:8081

In `src/.env` die Datenbankverbindung eintragen:

```ini
CI_ENVIRONMENT = development
database.default.hostname = db
database.default.database = ag_verwaltung
database.default.username = ag_user
database.default.password = <dein Passwort aus .env>
database.default.DBDriver = MySQLi
```

Das Datenbankschema (`db/schema.sql`) wird beim ersten Start automatisch eingespielt. Wenn du es ändern willst und neu starten musst: `docker compose down -v` löscht die Datenbank, danach wieder `up`.

## Tests

```bash
docker compose run --rm app sh -c "cd /var/www/html && composer test"
```

Bei jedem Push laufen die Tests automatisch über GitHub Actions (`.github/workflows/tests.yml`).

## Datenmodell

- `kinder`: Vorname, Nachname, Klasse
- `ags`: Name, Wochentag, Uhrzeit, maximale Plätze
- `anmeldungen`: verbindet Kind und AG (jedes Kind nur einmal pro AG)
- `anwesenheit`: pro Anmeldung und Datum anwesend ja/nein

Alle Beispieldaten sind frei erfunden.

## Probleme, die ich gelöst habe

*(Hier trägst du ein, was nicht auf Anhieb geklappt hat und wie du es gefunden hast. Das ist für Bewerbungsgespräche Gold wert.)*

- ...

## Wie es weitergeht

- Login für Mitarbeitende
- Export der Anwesenheitsliste als PDF
