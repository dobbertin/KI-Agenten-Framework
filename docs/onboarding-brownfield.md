# Onboarding: Bestandsprojekt (Brownfield)

## Zweck

Diese Anleitung beschreibt, wie das KI-Agenten-Framework in ein bestehendes Projekt integriert wird.

## Voraussetzungen

- Quell-Framework liegt unter: `D:\Arbeit\KI-Agenten-Framework`
- Bestehendes Projekt-Repo mit eigener Struktur
- Mensch hat Freigabe erteilt

## Besonderheiten

Bei Brownfield-Projekten gilt:

- bestehende Dateien dürfen nicht überschrieben werden
- bestehende Projektregeln müssen respektiert werden
- Framework wird ergänzt, nicht dominant
- Root `AGENTS.md` muss bestehende Projektregeln integrieren

## Schritte

### 1. Bestehendes Projekt analysieren

Vor dem Kopieren prüfen:

- Repository-Struktur
- bestehende `.gitignore`
- bestehende `README.md`
- bestehende `AGENTS.md` (falls vorhanden)
- bestehende `.windsurf/` (falls vorhanden)
- bestehende Konfigurationsdateien
- Git-Status

### 2. Framework kopieren

Folgende Dateien und Ordner aus dem Quell-Framework kopieren:

- `agent-system/` (komplett)
- `.windsurf/` (ergänzen falls bereits vorhanden)

Nicht kopieren:

- `_archive/`
- `.git/`
- `.bak-*` Dateien
- `docs/` (nur Framework-interne Doku)

### 3. Root `AGENTS.md` erstellen oder ergänzen

Falls keine `AGENTS.md` existiert:

- aus Quell-Framework kopieren
- Projekt-spezifisch anpassen

Falls eine `AGENTS.md` existiert:

- Framework-Regeln ergänzen, nicht ersetzen
- bestehende Projektregeln beibehalten
- Konflikte dokumentieren und Mensch entscheiden lassen

### 4. Projekt-spezifische Anpassungen

- `runtime-context.md`: Projektpfade
- `preflight-checklist.md`: `git -C` Befehl

### 5. Agent-Regeln in Projektordner platzieren

Gleich wie Greenfield (siehe `docs/onboarding-greenfield.md` Schritt 4), aber mit Brownfield-Regeln:

- bestehende `AGENTS.md` in Ordnern **nicht überschreiben**
- stattdessen Framework-Regeln ergänzen oder kombinieren
- bestehende Projektregeln beibehalten
- Konflikte dokumentieren und Mensch entscheiden lassen

### 6. Marker-Datei anlegen

`.framework-source.md` im Projekt-Root erstellen (siehe Greenfield-Anleitung).

### 7. Standardisierten Ablageort erstellen

`99_FrameworkVerbesserungen/` mit Unterordnern erstellen (siehe Greenfield-Anleitung).

### 8. `.gitignore` ergänzen

Bestehende `.gitignore` um Framework-Einträge ergänzen (siehe Greenfield-Anleitung).

Bestehende Einträge nicht entfernen.

### 9. Commit vorbereiten

- `git status` prüfen
- keine bestehenden Dateien versehentlich geändert
- Mensch freigeben lassen
- Commit und Push

## Nach dem Onboarding

- Onboarding Agent informiert den Orchestrator im Quell-Framework
- `99_FrameworkVerbesserungen/sync-log.md` mit Erst-Eintrag starten
- bestehende Projektarbeit kann mit Framework-Agenten fortgesetzt werden

## Verifikation

Zusätzlich zu Greenfield-Verifikation:

- keine bestehenden Dateien wurden überschrieben
- bestehende `.gitignore`-Einträge sind erhalten
- bestehende `README.md` ist erhalten
- `git diff` zeigt nur Framework-Neuzugänge und `.gitignore`-Ergänzungen
