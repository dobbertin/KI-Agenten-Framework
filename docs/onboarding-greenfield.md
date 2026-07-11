# Onboarding: Neues Projekt (Greenfield)

## Zweck

Diese Anleitung beschreibt, wie das KI-Agenten-Framework in ein neues Projekt integriert wird.

## Voraussetzungen

- Quell-Framework liegt unter: `d:\NextCloud_ITConsulting\Arbeit\IT Consulting Dobbertin\Projekte\KI-Agenten-Framework`
- Projekt-Repo existiert oder wird erstellt
- Mensch hat Freigabe erteilt

## Schritte

### 1. Projekt-Repo vorbereiten

```
Projekt-Verzeichnis erstellen oder lokalisieren
git init (falls noch nicht vorhanden)
```

### 2. Framework kopieren

Folgende Dateien und Ordner aus dem Quell-Framework kopieren:

- `AGENTS.md`
- `agent-system/` (komplett)
- `.windsurf/` (komplett)
- `.gitignore` (ergänzen, nicht überschreiben falls vorhanden)

Nicht kopieren:

- `_archive/`
- `.git/`
- `.bak-*` Dateien
- `docs/` (nur Framework-interne Doku, projekt-spezifische Doku wird neu erstellt)

### 3. Projekt-spezifische Anpassungen

#### Root `AGENTS.md`

- Projektname eintragen
- Projektpfad eintragen
- Git-Remote eintragen
- `git -C` Befehl auf Projektpfad anpassen
- Projekt-spezifische Regeln ergänzen falls nötig

#### `agent-system/runtime-context.md`

- Product Repository Path auf Projektpfad anpassen
- Parent Repository Warning anpassen
- GitHub URL anpassen

#### `agent-system/preflight-checklist.md`

- `git -C` Befehl auf Projektpfad anpassen

#### Alle agentenspezifischen `AGENTS.md`

- Projektpfad in `git -C` Befehlen anpassen

### 4. Marker-Datei anlegen

`.framework-source.md` im Projekt-Root erstellen:

```markdown
# Framework Source

Quell-Framework: d:\NextCloud_ITConsulting\Arbeit\IT Consulting Dobbertin\Projekte\KI-Agenten-Framework
Onboarding-Datum: YYYY-MM-DD
Framework-Version: <git commit hash des Quell-Frameworks>
```

### 5. Standardisierten Ablageort erstellen

```
99_FrameworkVerbesserungen/
  governance-change-requests/
    .gitkeep
  insights/
    .gitkeep
  sync-log.md
```

### 6. `.gitignore` ergänzen

Folgende Einträge sicherstellen:

```
# Framework runtime
agent-system/agents/*/inbox/*.md
agent-system/agents/*/outbox/*.md
agent-system/agents/*/archive/*.md
!agent-system/agents/*/inbox/.gitkeep
!agent-system/agents/*/outbox/.gitkeep
!agent-system/agents/*/archive/.gitkeep

# Framework source marker (project-specific)
.framework-source.md

# Backup files
*.bak-*

# Local archives
_archive/
```

### 7. README erstellen

Projekt-spezifische `README.md` erstellen, die das Projekt und die Framework-Nutzung beschreibt.

### 8. Ersten Commit vorbereiten

- `git status` prüfen
- keine Secrets, keine `.env`, keine Wiki-Kopien
- Mensch freigeben lassen
- Commit und Push

## Nach dem Onboarding

- Onboarding Agent informiert den Orchestrator im Quell-Framework
- `99_FrameworkVerbesserungen/sync-log.md` mit Erst-Eintrag starten
- Projekt kann mit den Framework-Agenten arbeiten

## Verifikation

Nach dem Onboarding prüfen:

- `AGENTS.md` existiert und enthält Projektpfade
- `agent-system/` existiert mit allen Agenten
- `.windsurf/` existiert mit Workflows und Skills
- `.framework-source.md` existiert
- `99_FrameworkVerbesserungen/` existiert mit Unterordnern
- `.gitignore` enthält Framework-Einträge
- `git status` ist clean nach Commit
