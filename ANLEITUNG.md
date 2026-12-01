# Zwerg – Anleitung für Einrichtung, Updates und Backups

Zwerg läuft komplett kostenlos:

| Teil | Wo | Wofür |
|---|---|---|
| App (Oberfläche) | GitHub Pages: <https://el-programs.github.io/zwerg/> | Wird bei jeder Änderung automatisch neu veröffentlicht |
| Daten, Anmeldung | Supabase, Rechenzentrum Frankfurt | Ideen, Kommentare, Passkeys – geschützt durch Zugriffsregeln |
| Backups | Privates Repository `el-programs/zwerg-backup` | Jede Nacht verschlüsselt, 30 Tage aufbewahrt |

Der Programmcode ist öffentlich, eure Daten nicht: Ohne Anmeldung mit Passkey bzw. gekoppeltem Gerät
liefert die Datenbank keine einzige Zeile.

---

## Teil A – Einmalige Einrichtung (ca. 20 Minuten)

### A1. Zugangsschlüssel bei Supabase erzeugen

1. <https://supabase.com/dashboard/account/tokens> öffnen.
2. **Generate new token**, Name `github-zwerg`, Ablauf „Never“ (oder 1 Jahr), **Generate**.
3. Den Token (beginnt mit `sbp_`) kopieren. **Nicht in den Chat schreiben.**

### A2. Secrets im Repository `zwerg` hinterlegen

1. <https://github.com/el-programs/zwerg/settings/secrets/actions> öffnen.
2. **New repository secret**:
   - Name `SUPABASE_ACCESS_TOKEN`, Wert: der Token aus A1.
3. Noch einmal **New repository secret**:
   - Name `SUPABASE_DB_PASSWORD`, Wert: das Datenbank-Passwort, das ihr beim Anlegen des Supabase-Projekts gespeichert habt.

GitHub verschlüsselt Secrets; niemand kann sie wieder auslesen – auch nicht bei einem öffentlichen Repository.

### A3. GitHub Pages einschalten

1. <https://github.com/el-programs/zwerg/settings/pages> öffnen.
2. Unter **Build and deployment → Source** die Option **GitHub Actions** wählen.

### A4. Öffentliche Registrierung bei Supabase abschalten

1. Supabase-Projekt `zwerg` → **Authentication → Sign In / Providers**.
2. **Allow new users to sign up** ausschalten und speichern.
   (Zwerg legt eure zwei Konten selbst an. „Email“ als Anbieter bitte **eingeschaltet** lassen.)

### A5. Veröffentlichen

Sobald die Änderungen im Zweig `main` liegen, laufen unter
<https://github.com/el-programs/zwerg/actions> zwei Abläufe:

- **Supabase aktualisieren** – legt Tabellen, Zugriffsregeln und die Anmelde-Funktion an.
- **App veröffentlichen** – stellt die App unter <https://el-programs.github.io/zwerg/> bereit.

Beide müssen einen grünen Haken bekommen. Ein rotes Kreuz? Screenshot an Claude schicken.

### A6. Einrichtungs-Links erzeugen

1. Supabase → **SQL Editor** → **New query**.
2. Eingeben und **Run** klicken:

   ```sql
   select * from create_setup_links();
   ```

3. Es erscheinen zwei Links, einer für Florian, einer für Igor (7 Tage gültig).
   Jeder schickt sich seinen Link selbst, z. B. per Mail oder Notiz. Den Befehl könnt ihr jederzeit erneut ausführen.

### A7. iPhone einrichten (jeder für sich)

1. Den eigenen Link auf dem iPhone **in Safari** öffnen.
2. **Passkey einrichten** → mit Face ID bestätigen. Ihr seid angemeldet.
3. In Safari unten auf **Teilen** → **Zum Home-Bildschirm** → **Hinzufügen**.
4. Zwerg über das neue Symbol auf dem Home-Bildschirm öffnen → **Mit Passkey anmelden** → Face ID.
   (Die Home-Bildschirm-App hat einen eigenen Speicher, deshalb einmal neu anmelden.)

### A8. Laptop koppeln (jeder für sich)

1. Am Laptop <https://el-programs.github.io/zwerg/> in Edge oder Chrome öffnen.
2. **Mit dem iPhone verbinden** – ein QR-Code erscheint.
3. Auf dem iPhone in Zwerg: **Einstellungen → Gerät hinzufügen (QR-Code scannen)** → Code scannen → **Mit Face ID bestätigen**.
4. Der Laptop meldet sich innerhalb weniger Sekunden an und bleibt angemeldet.
5. Tipp: In Edge/Chrome über das Menü **Apps → Zwerg installieren** bekommt ihr ein eigenes Fenster.

---

## Teil B – Testen

### Etappe 1 testen

| Was | So testet ihr es |
|---|---|
| Schnellerfassung | Auf der Startseite oder über das **Plus** eine Notiz festhalten. Ideen legt ihr unter **Ideen-Sammlung → +** an (erste Zeile = Titel). |
| Diktat | iPhone: Mikrofon auf der Tastatur. Windows: im Textfeld **Windows-Taste + H**. |
| Live-Abgleich | Beide gleichzeitig in Zwerg: Eine neue Idee des einen erscheint beim anderen sofort. |
| „Neu“-Markierung | Neue Ideen und Kommentare des anderen stehen auf der Startseite unter „Neu von …“ und tragen ein **neu**-Schild, bis man die Idee öffnet. |
| Kommentare | Idee öffnen → unten kommentieren. Eigene Kommentare lassen sich löschen. |
| Ideen bearbeiten | Titel, Beschreibung, Branche, Schlagworte und Links direkt in der Idee ändern – wird beim Verlassen des Feldes gespeichert. |
| Offline | iPhone in den Flugmodus, Idee erfassen („Offline gespeichert“), Flugmodus aus → die Idee wird automatisch abgeglichen. |
| Geschäftsmodelle | **Einstellungen → Geschäftsmodelle**: Überbegriffe wie „Vermietung, Sharing und Selbstbedienung“; neue anlegen, umbenennen, sortieren, archivieren. In der Ideenliste filtert die Auswahl unter den Reitern nach Geschäftsmodell (gilt auch für Auswertung und Vergleich). |
| Synergien | Ideen, die sich kombinieren lassen, tragen neben dem Stern zwei Ringe (mit Zahl bei mehreren). Antippen öffnet die verbundene Idee bzw. eine Auswahl. In der Idee unter **Synergien** verbinden, begründen oder entfernen. |
| Branchen | **Einstellungen → Branchen**: die NACE-Abschnitte A–V mit Sektor; umbenennen, sortieren, archivieren, neu anlegen. |
| Darstellung | **Einstellungen → Darstellung**: System/Hell/Dunkel und eure persönliche Akzentfarbe. |
| Geräte | **Einstellungen → Geräte**: alle angemeldeten Geräte, einzeln sperrbar. |
| Neues iPhone | **Einstellungen → Geräte → Link für …** erzeugt einen 24-Stunden-Einladungslink. |

### Etappe 2 testen

| Was | So testet ihr es |
|---|---|
| Gewichtung | **Ideen-Sammlung → Auswertung → Gewichtung**. Jeder legt für sich fest, wie wichtig jeder Faktor ist (0–5) und gibt ab. Erst danach sieht man die Werte des anderen; große Unterschiede sind markiert. Dann gemeinsam festlegen (gestrichelt = Vorschlag aus dem Mittelwert). |
| Steckbrief | **Ideen-Sammlung → +**: Titel (Pflicht), Branche und die Leitfragen Nutzen, Angebot, Zielkunden, Erlösmodell, optional erster Test und Auslöser. In der Idee zeigt die Karte **Steckbrief** „x von 4 ausgefüllt“; leere Felder per „+ ergänzen“ nachtragen. |
| Vorauswahl (Runde 1) | **Ideen-Sammlung → Vorauswahl**: Neue Ideen landen zuerst hier. Gemeinsam **Weiterverfolgen** (kommt in die Bewertung) oder **Verwerfen** (mit Begründung auf den Parkplatz). Geht auch direkt in der Idee. |
| Bewertung (Runde 2) | Idee öffnen → **Bewertung**. Ihr beantwortet gemeinsam je Faktor eine Frage mit fünf Antworten (z. B. keine … sehr viel); die rechte ist immer die beste (0–4 Punkte). Jede Antwort ist sofort beim anderen sichtbar. KO-Kriterien ankreuzen, dann **Abschließen**. Fragen und Antwortskala sind unter Einstellungen → Bewertungsfaktoren änderbar. |
| Vergleich & Endbewertung | Nach beiden Abgaben: Abweichungen ab 2 Punkten sind hervorgehoben. Gemeinsame Punkte wählen (oder Mittelwerte übernehmen), KO gemeinsam festlegen, **Endbewertung festlegen**. |
| Auswertung | **Ideen-Sammlung → Auswertung**: alle weiterverfolgten Ideen als Tabelle (iPhone: kompakte Zeilen mit Farbstreifen). Je Faktor ein Farbfeld mit 0–4 Punkten (rot = schwach, grün = stark), dazu Gesamtpunkte (0–100). Filter: Ohne KO, Später prüfen, Mit Synergien, Ab Phase 2, Bauchgefühl, Mindestpunktzahl. Sortieren nach Gesamtpunkten, Titel, Synergien oder einem Faktor (am Laptop auch per Klick auf die Spaltenüberschrift). **→ Phase 2** übernimmt eine Idee in die Machbarkeitsprüfung (wird als Entscheidung protokolliert). Punktzahl = Summe (Punkte × Gewicht) / Summe (4 × Gewicht) × 100. |
| Ideen-Fokus | Eigene Rubrik für die Ideen in Phase 2 und später. Je Idee eine **Arbeitsmappe** mit Grobcheck, Business Case, Kundengesprächen, Steckbrief, Fazit, Aufgaben und Entscheidungen. Im Plan stehen nur noch Ergebnisse und Phasenwechsel. Am Handy ersetzt „Fokus“ den Notizen-Knopf unten; Notizen gibt es über das + und die Kachel auf der Startseite. |
| Phase 2: Grobcheck (2a) | **Ideen-Fokus** → Idee → **Grobcheck** (auch über die Idee selbst). Je Idee eigene Kriterien als Fragen, je Kriterium eine Ampel (gut / schwierig / KO / offen) und eine Notiz „wie denken wir darüber, woher wissen wir das“. Kriterien ergänzen, ändern oder entfernen; **Als Aufgabe anlegen** fragt, wer sich kümmert und optional bis wann, und übernimmt das Kriterium samt Notiz als Aufgabe zur Idee (danach zeigt das Kriterium den Aufgabenstand); unten „Unser Fazit“. Die Ideen werden für sich betrachtet, ohne Punkte. |
| Phase 2: Gründungscheck (2b) | **Ideen-Fokus** → Arbeitsmappe → **Gründungscheck (2b)**. Drei Abschnitte – **Gründungsplan**, **Budget und Kalkulation**, **Klärungspunkte** – plus **Go/No-Go**. Prüfpunkt antippen: Status (offen / in Arbeit / erledigt bzw. erfüllt / nicht erfüllt), Ergebnis, wer sich kümmert und bis wann. Prüfpunkte ergänzen, ändern, entfernen. Unter Budget die **Kostentabelle**: Positionen einmalig bis zur Gründung oder monatlich, Beträge, Summen (Budget bis zur Gründung, laufend pro Monat und im ersten Jahr). Business Case und Pilot-Feedback erscheinen in Phase 2 nicht mehr (Pilot-Feedback wieder ab Phase 3). |
| Notizen und Kommentare | In der **Arbeitsmappe** einer Idee im Ideen-Fokus: Notizen und Kommentare schreiben und lesen (neueste oben, „neu“ für Einträge des anderen). Es sind dieselben Einträge wie die Kommentare auf der Ideenseite. |
| Konkurrenz | Arbeitsmappe (oder Idee) → **Konkurrenz**. Oben „Unsere Abgrenzung“. Je Anbieter eine Karte mit Link, Bereich (bei der KI-Firma: Webseiten, Medien und Design, Apps und Tools, Office & Automatisierung, App-Vorbild – eigene Bereiche möglich), Art (Agentur, Freelancer, Baukasten/Software, KI-Anbieter), Preisen, Stärken, Schwächen und Notiz; antippen zum Bearbeiten. Filter nach Bereich. Unten „Allgemeine Notizen“. Im Excel-Export als Blatt „Konkurrenz“. |
| Weitere Gedanken gegliedert | Zeilen mit „## “ werden aufklappbare Abschnitte, „### “ aufklappbare Gruppen, „- “ Aufzählungen. Gegliederte Texte erscheinen in Idee und Arbeitsmappe zum Aufklappen; „Bearbeiten“ öffnet das Textfeld. |
| Phase 2: Auswahl und Machbarkeit (2b) | **Ideen-Fokus** (Handy: unten „Fokus“): je Idee Ampel-Übersicht, Fazit und Daumen. Rolle wählen: Favorit (wird in 2b geprüft) oder Nachrücker 1–3; mit Begründung **im Protokoll festhalten**. Beim Favoriten: **Go → Phase 3** oder **No-Go, verwerfen** (mit Begründung) – dann wird angeboten, Nachrücker 1 zum neuen Favoriten zu machen. Verworfene lassen sich zurückholen. |
| Bauchgefühl | In der **Auswertung** gibt jeder je Idee seinen Daumen ab: hoch, zur Seite oder runter (nochmal tippen nimmt ihn zurück). Daneben steht der Daumen des anderen. Filter „Bauchgefühl“: beide hoch, mindestens einer hoch, kein Daumen runter, mindestens einer runter, uneinig, von mir noch offen; sortieren nach Bauchgefühl ist ebenfalls möglich. |
| KO-Kriterien | In der Bewertung je KO-Kriterium: **Nicht relevant**, **Später prüfen** (bleibt in der Auswertung, Hinweis „prüfen“) oder **Trifft zu** (Idee ist ausgeschlossen und steht ausgegraut unten). |
| Vergleich | **Ideen-Sammlung → Vergleich**: bis zu drei Ideen als Netzdiagramm und Tabelle. |
| Parkplatz | Idee öffnen → **Auf den Parkplatz** mit Begründung. Unter **Ideen-Sammlung → Liste → Parkplatz** jederzeit reaktivieren. |
| Faktoren & KO-Kriterien | **Einstellungen → Bewertungsfaktoren / KO-Kriterien**: umbenennen, erklären, sortieren, archivieren, ergänzen. |

### Etappe 4 testen

| Was | So testet ihr es |
|---|---|
| Phasen | **Plan → Phasen**: Ziel, Ergebnis, Hinweise und Abschlusskriterien je Phase. Kriterien abhaken, über **Bearbeiten** Texte und Kriterien ändern. **In Phase X wechseln** fragt nach einer Begründung und protokolliert den Wechsel. Nichts wird erzwungen. |
| Phase je Idee | In der Idee oben **Diese Idee steht in …** wählen (wird ebenfalls protokolliert). Das ist der Stand der einzelnen Idee – unabhängig von der Projektphase unter Plan. |
| Aufgaben | **Plan → Aufgaben** oder in der Idee unter **Aufgaben**: mit Zuständigkeit, Fälligkeit, Status, Idee und Phase. Überfällige stehen oben in Rot; auf der Startseite steht „Meine Aufgaben“. |
| Business Case | Idee → **Business Case**: Investition, Fixkosten, variable Kosten, Preis und Absatz je Szenario (vorsichtig/realistisch/optimistisch) → Umsatz, Marge, Ergebnis, Break-even, Amortisation. |
| Pilot-Feedback | Idee → **Pilot-Feedback**: Gespräche und Tests mit Problemstärke, Kaufinteresse, Zahlungsbereitschaft, Zitat und Erkenntnissen. |
| Entscheidungen | **Plan → Entscheidungen**: wer hat wann was entschieden und warum. Phasenwechsel und Parken landen automatisch im Protokoll. Ändern und löschen kann nur, wer den Eintrag angelegt hat. |

### Notizen testen

| Was | So testet ihr es |
|---|---|
| Notiz festhalten | **Plus** antippen, Gedanken eintippen oder diktieren, **Speichern**. Notizen sind für euch beide sichtbar. |
| Notizen ansehen | Unten **Notizen**: Angeheftete oben, sonst die neuesten zuerst. Neue Notizen des anderen tragen ein **neu**-Schild und stehen auf der Startseite unter „Neu von …“. |
| Bearbeiten | Notiz antippen → Text ändern, **Anheften**, **Zur Idee machen** (legt eine Idee an, die Notiz bleibt und verweist darauf) oder löschen. |
| Neue Idee direkt | **Ideen-Sammlung → +** oben rechts,. |
| Einstellungen | Am Handy über euren Kürzel-Kreis oben rechts auf der Startseite, am Laptop in der Seitenleiste. |

### Besprechungen testen

| Was | So testet ihr es |
|---|---|
| Anlegen | **Notizen → Meetings → Neue Besprechung**: Titel, Datum, Uhrzeit, Ort, wer dabei war, Gäste. |
| Notizen im Meeting | Das große Feld **Notizen** unter den Kopfdaten nimmt alles Freie auf, was ihr während des Meetings festhalten wollt. |
| Tagesordnung | Punkte hinzufügen, je Punkt **Notiz** und **Ergebnis** eintragen, mit den Pfeilen umsortieren. Punkte ohne Ergebnis haben links einen gelben Rand, erledigte einen farbigen. |
| Aufgaben und Entscheidungen | Am Punkt **+ Aufgabe** (erscheint auch unter Plan → Aufgaben) oder **+ Entscheidung** (übernimmt Ergebnis und Notiz ins Entscheidungsprotokoll; geht erst, wenn ein Ergebnis drinsteht). |
| Offene Punkte übernehmen | Neue Besprechung anlegen → oben erscheint **Offene Punkte übernehmen**, wenn die vorige Besprechung Punkte ohne Ergebnis hat. Übernommene Punkte zeigen, woher sie stammen. |
| Live | Beide in derselben Besprechung: Änderungen des anderen erscheinen, sobald er ein Feld verlässt. |

### Etappe 5 testen

| Was | So testet ihr es |
|---|---|
| Übersicht | Startseite: Neues vom anderen, **Beste Ideen** (Top 3 aus dem Ranking), **Als Nächstes** (deine nächsten Aufgaben, Überfälliges rot) und die Kacheln. |
| Projektbericht (PDF) | **Einstellungen → Export & Berichte → Projektbericht**: Phasen mit Abschlusskriterien, Ranking, Gewichtung, Entscheidungen, offene Aufgaben, Parkplatz. **Als PDF speichern** öffnet den Druckdialog: am Laptop „Als PDF speichern“ wählen, am iPhone im Druckfenster über das Teilen-Symbol „In Dateien sichern“. |
| Steckbrief (PDF) | In einer Idee ganz unten **Steckbrief (PDF)**: Beschreibung, Bewertung je Faktor, Business Case mit drei Szenarien, Pilot-Feedback, Entscheidungen, Aufgaben – z. B. für Bank oder Steuerberater. |
| Excel-Export | **Einstellungen → Export & Berichte → Excel-Export**: eine Datei mit den Blättern Ideen, Bewertungen, Business Case, Aufgaben, Entscheidungen, Pilot-Feedback, Notizen und Meetings. Am iPhone öffnet sich das Teilen-Menü (z. B. „In Dateien sichern“ oder per Mail). |

---

## Teil C – Updates

Neue Etappen und Korrekturen liefert Claude über GitHub. Sobald sie im Zweig `main` sind,
veröffentlichen die Abläufe unter **Actions** alles automatisch – ihr müsst nichts installieren.
Auf den Geräten lädt Zwerg die neue Version beim nächsten Öffnen von selbst.

---

## Teil D – Tägliche Backups

Das Backup läuft im privaten Repository `zwerg-backup`, jede Nacht gegen 3 Uhr.

1. Eine lange **Backup-Passphrase** ausdenken (z. B. fünf zufällige Wörter) und im Passwort-Manager speichern.
   **Ohne sie lassen sich Backups nicht öffnen.**
2. <https://github.com/el-programs/zwerg-backup/settings/secrets/actions> öffnen und drei Secrets anlegen:
   - `SUPABASE_ACCESS_TOKEN` – derselbe Token wie in A1
   - `SUPABASE_DB_PASSWORD` – das Datenbank-Passwort
   - `BACKUP_PASSPHRASE` – die Passphrase aus Schritt 1
3. Einmal von Hand testen: **Actions → Tägliches Backup → Run workflow**. Danach liegt im Ordner `backups` eine Datei
   `zwerg-JJJJ-MM-TT.tar.gz.gpg`.

Wiederherstellen: siehe `WIEDERHERSTELLEN.md` im Repository `zwerg-backup`.

---

## Gut zu wissen

- **Pausieren:** Kostenlose Supabase-Projekte pausieren nach etwa einer Woche ohne Zugriff. Der Ablauf
  „Supabase wachhalten“ verhindert das. GitHub schaltet solche Zeitpläne nach 60 Tagen ohne Änderungen im
  Repository ab und schickt vorher eine Mail – dann unter **Actions** einfach wieder aktivieren.
  Ist das Projekt doch pausiert: im Supabase-Dashboard auf **Restore project** klicken.
- **Gerät verloren:** Am anderen Gerät **Einstellungen → Geräte → Sperren**. Für ein neues iPhone den Partner um einen
  Einladungslink bitten (oder selbst unter **Einstellungen → Geräte → Link für …** erzeugen).
- **Kosten:** 0 €.
