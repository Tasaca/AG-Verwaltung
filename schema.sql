-- Datenbankschema für die AG-Verwaltung
-- Wird beim ersten Start des db-Containers automatisch eingespielt.

SET NAMES utf8mb4;

CREATE TABLE kinder (
    id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    vorname     VARCHAR(100) NOT NULL,
    nachname    VARCHAR(100) NOT NULL,
    klasse      VARCHAR(10)  NOT NULL,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE ags (
    id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name          VARCHAR(150) NOT NULL,
    beschreibung  TEXT NULL,
    wochentag     TINYINT NOT NULL COMMENT '1 = Montag ... 5 = Freitag',
    uhrzeit_von   TIME NOT NULL,
    uhrzeit_bis   TIME NOT NULL,
    max_plaetze   SMALLINT UNSIGNED NOT NULL DEFAULT 12,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE anmeldungen (
    id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    kind_id     INT UNSIGNED NOT NULL,
    ag_id       INT UNSIGNED NOT NULL,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    -- Ein Kind kann sich nur einmal pro AG anmelden
    UNIQUE KEY uq_kind_ag (kind_id, ag_id),
    FOREIGN KEY (kind_id) REFERENCES kinder(id) ON DELETE CASCADE,
    FOREIGN KEY (ag_id)   REFERENCES ags(id)    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE anwesenheit (
    id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    anmeldung_id  INT UNSIGNED NOT NULL,
    datum         DATE NOT NULL,
    anwesend      BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE KEY uq_anmeldung_datum (anmeldung_id, datum),
    FOREIGN KEY (anmeldung_id) REFERENCES anmeldungen(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Beispieldaten (frei erfunden, keine echten Personen)
INSERT INTO kinder (vorname, nachname, klasse) VALUES
    ('Mia',   'Beispiel', '2a'),
    ('Ben',   'Muster',   '2a'),
    ('Lena',  'Test',     '3b'),
    ('Jonas', 'Probe',    '4c');

INSERT INTO ags (name, beschreibung, wochentag, uhrzeit_von, uhrzeit_bis, max_plaetze) VALUES
    ('Fußball',  'Spiel und Spaß auf dem Schulhof', 2, '14:00', '15:00', 12),
    ('Basteln',  'Kreatives Gestalten',             3, '14:00', '15:30',  8),
    ('Kochen',   'Einfache Rezepte zum Mitnehmen',  4, '14:30', '16:00',  6);

INSERT INTO anmeldungen (kind_id, ag_id) VALUES (1, 1), (2, 1), (3, 2), (4, 3);

-- Nützliche Abfrage zum Üben: Belegung pro AG
-- SELECT a.name, COUNT(an.id) AS angemeldet, a.max_plaetze,
--        a.max_plaetze - COUNT(an.id) AS frei
-- FROM ags a
-- LEFT JOIN anmeldungen an ON an.ag_id = a.id
-- GROUP BY a.id;
