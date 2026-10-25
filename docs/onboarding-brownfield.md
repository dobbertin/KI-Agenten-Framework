# Onboarding: Bestandsprojekt (Brownfield)

## Zweck

Diese Anleitung beschreibt, wie das KI-Agenten-Framework in ein bestehendes Projekt integriert wird.

## Voraussetzungen

- Quell-Framework liegt unter: `D:\Arbeit\KI-Agenten-Framework`
- Bestehendes Projekt-Repo mit eigener Struktur
- Mensch hat Freigabe erteilt

## Pflicht: Projektabfrage vor Start

Vor jeder Onboarding-Aktion muss der Onboarding Agent den Menschen fragen und bestätigen lassen. Keine Pfade erraten. Fragen häppchen-weise stellen — eine Frage nach der anderen, mit kurzer Zusammenfassung nach jeder Antwort. Verbindliche Abfrage-Liste:

1. Projektname
2. Projektpfad
3. Quell-Framework-Pfad
4. Greenfield oder Brownfield
5. Git-Repository und Remote
6. Aktive Plattform: Windsurf/Cascade | Devin Desktop | Devin CLI | andere/unklar
7. Gewünschter Arbeitsbereich
8. Bestehende Root-AGENTS.md
9. Bestehende Unterordner-AGENTS.md
10. Gewünschte Agenten und Zuständigkeitsordner
11. Build-Command
12. Test-Command
13. Lint-Command
14. Wiki-Pfad, falls Wissenssicherung erforderlich ist
15. Ob `.windsurf/`, `.devin/` oder beide Verzeichnisse verwendet werden sollen
16. Subagent-Modus (Devin Custom Subagents): aktivieren oder Opt-out dokumentieren? (Details: `agent-system/subagent-orchestration-policy.md` — neue Onboardings: Opt-out dokumentierbar; Multi-Chat bleibt Fallback)

Erst nach Bestätigung aller Punkte darf mit dem Onboarding begonnen werden.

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

### 2. Framework kopieren (Copy-and-Paste durch den Menschen)

Der Mensch kopiert die freigegebenen Framework-Bestandteile per Copy-and-Paste in das Zielprojekt. Der Onboarding Agent erstellt eine Liste der erforderlichen Dateien und prüft die Zielstruktur. Bestehende Dateien werden nicht automatisch überschrieben. Er darf das Zielprojekt nicht ohne bestätigten Zielpfad verändern.

Folgende Dateien und Ordner aus dem Quell-Framework kopieren:

- `agent-system/` (komplett)
- `.windsurf/` (ergänzen falls bereits vorhanden)
- `docs/platform-compatibility.md` (plattformneutrale Kompatibilitätsdokumentation — wird von Root AGENTS.md und skill-policy.md referenziert)
- `.agents/agents/` + `.devin/agents/` (Subagent-Profile — nur wenn Subagent-Modus aktiv, siehe Abfrage Punkt 16; bei Opt-out weglassen und Opt-out in der Root-AGENTS.md dokumentieren)

Nicht kopieren:

- `_archive/`
- `.git/`
- `.bak-*` Dateien
- `docs/` (nur Framework-interne Doku — Ausnahme: `docs/platform-compatibility.md`)

### 3. Root `AGENTS.md` erstellen oder ergänzen

Falls keine `AGENTS.md` existiert:

- aus Quell-Framework kopieren
- projekt-spezifisch anpassen
- **Build-, Test- und Lint-Commands** als copy-pastbare Code-Blöcke eintragen (den User danach fragen)
- Verweis auf `docs/project-map.md` aufnehmen

Falls eine `AGENTS.md` existiert:

- Framework-Regeln ergänzen, nicht ersetzen
- bestehende Projektregeln beibehalten
- **Build-, Test- und Lint-Commands** ergänzen falls noch nicht vorhanden (den User fragen)
- Verweis auf `docs/project-map.md` ergänzen
- Konflikte dokumentieren und Mensch entscheiden lassen

### 4. `docs/project-map.md` erstellen

ASCII-Baum der bestehenden Projektstruktur erstellen und in `docs/project-map.md` ablegen. Root-AGENTS.md verweist darauf. Bestehende `docs/project-map.md` nicht überschreiben — ergänzen oder Mensch entscheiden lassen.

### 5. Projekt-spezifische Anpassungen

- `runtime-context.md`: Projektpfade
- `preflight-checklist.md`: `git -C` Befehl
- **Pfad-Substitutions-Register + Pfad-Verifikation**: wie Greenfield Schritt 3 — verbindliches Substitutions-Register (Repo-Pfad, Wiki-Pfad, Identitätszeile, GitHub-URL, Plattform-Verzeichnis), Whitelist-Kategorien, Verifizierungs-Grep als Abschluss-Pflicht, kein blindes Global-Replace. Details: `docs/onboarding-greenfield.md` Abschnitt „Pfad-Substitutions-Register + Pfad-Verifikation".

### 6. Agent-Regeln in Projektordner platzieren

Gleich wie Greenfield (siehe `docs/onboarding-greenfield.md` Schritt 4), aber mit Brownfield-Regeln:

- bestehende `AGENTS.md` in Ordnern **nicht überschreiben**
- stattdessen Framework-Regeln ergänzen oder kombinieren
- bestehende Projektregeln beibehalten
- **Konfliktbehandlung**: Bei inhaltlichen Konflikten zwischen Framework-Regeln und bestehenden Projektregeln: beide Versionen dokumentieren, Mensch entscheiden lassen. Keine automatische Überschreibung.

### 7. Marker-Datei anlegen

`.framework-source.md` im Projekt-Root erstellen (siehe Greenfield-Anleitung).

### 8. Standardisierten Ablageort erstellen

`99_FrameworkVerbesserungen/` mit Unterordnern erstellen (siehe Greenfield-Anleitung).

### 9. `.gitignore` ergänzen

Bestehende `.gitignore` um Framework-Einträge ergänzen (siehe Greenfield-Anleitung).

Bestehende Einträge nicht entfernen.

### 10. Commit vorbereiten

- `git status` prüfen
- keine bestehenden Dateien versehentlich geändert
- Mensch freigeben lassen
- Commit und Push

## Nach dem Onboarding

- Onboarding Agent bereitet eine Benachrichtigung für den Orchestrator im Quell-Framework vor (keine automatische Änderung des Quell-Frameworks — nur vorbereitete Nachricht oder manueller Übertragungsschritt)
- `99_FrameworkVerbesserungen/sync-log.md` mit Erst-Eintrag starten
- bestehende Projektarbeit kann mit Framework-Agenten fortgesetzt werden
- Zustellnachweis der Quell-Framework-Benachrichtigung als offene Aufgabe dokumentieren
- **Hinweis Update-Mechanismus**: `agent-system/` enthält bereits den Update Agent (`agent-system/agents/update/` + Mailbox) und `framework-update-prompt-template.md`. Künftige Framework-Updates laufen über versionierte Pakete (`framework-updates/` im Quell-Repo) + Trigger-Prompt → Update Agent (Details: `docs/framework-sync.md`, Standardweg Quelle → Projekt).

## Verifikation

Zusätzlich zu Greenfield-Verifikation:

- keine bestehenden Dateien wurden überschrieben
- bestehende `.gitignore`-Einträge sind erhalten
- bestehende `README.md` ist erhalten
- `docs/project-map.md` existiert oder wurde ergänzt
- Build-, Test- und Lint-Commands in Root-AGENTS.md eingetragen
- Verifizierungs-Grep ausgeführt: keine Quell-Framework-Referenzen außerhalb der Whitelist
- `git diff` zeigt nur Framework-Neuzugänge und `.gitignore`-Ergänzungen
