# Project Structure Policy

## Zweck

Diese Policy definiert Prinzipien für Projekt-Strukturen. Sie gibt keine fixe Ordner-Struktur vor, sondern Regeln die intuitive Navigation und Wartbarkeit sicherstellen.

Die Struktur passt sich dem Projekt an — die Prinzipien bleiben konstant.

## Grundprinzipien

### 1. Logische Trennung nach Verantwortlichkeit

Jeder Ordner und jede Datei hat **eine** klare Verantwortlichkeit. Trennung erfolgt nach:
- Domäne/Business-Kontext (nicht nach technischer Schicht)
- Ownership-Grenze (wer verantwortet diese Datei)
- Review-Pfad (wer prüft diese Datei)
- Test-Pfad (wie wird diese Datei getestet)

### 2. Intuitive Navigation

Ein Mensch soll durch die Ordnerstruktur navigieren können wie durch ein Inhaltsverzeichnis. Jeder Ordner-Name muss selbsterklärend sein. Verschachtelung folgt der natürlichen Domänen-Hierarchie.

Beispiel Dokumentation:
```
docs/
  infrastructure/
    server-01/
      docker/
        container-config.md
      nginx/
        reverse-proxy.md
  api/
    auth/
      endpoint-spec.md
    user/
      endpoint-spec.md
```

Beispiel Code:
```
src/
  auth/
    validate-token.ts
    refresh-token.ts
    auth-middleware.ts
  user/
    create-user.ts
    update-user.ts
    user-repository.ts
  main.ts                    ← kombiniert Module, enthält keine Business-Logik
```

### 3. Eine Funktion pro Datei

Jede Datei enthält **eine** primäre exportierbare Einheit (Funktion, Klasse, Komponente, Handler, Service). Ausnahmen:
- Private Helper die nur von dieser einen Funktion genutzt werden
- sealed/algebraic Wert-Familien die zusammen gehören
- Framework-mandated Route-Companions die einen gemeinsamen Caller haben

Ein `main`-Skript kombiniert Module und enthält keine Business-Logik — nur Orchestrierung.

### 4. Keine Monolithen

Verboten:
- "God-Files" mit dutzenden Funktionen
- Catch-all-Ordner (`utils/`, `helpers/`, `misc/`) ohne klare Verantwortlichkeit
- Dateien die mehr als eine unabhängige Verantwortlichkeit haben
- Ordner die technische Schichten mischen (z.B. `controllers/` mit DB-Zugriff)

Erlaubt:
- Module die nach Domäne gruppiert sind
- Shared utilities mit eigenem Ordner pro Verantwortlichkeitsbereich
- `utils/` nur wenn jeder Unterordner eine klare Domäne hat (`utils/math/`, `utils/string/`, etc.)

### 5. Verschachtelung folgt Domänen-Hierarchie

Verschachtelung ist dynamisch und folgt der natürlichen Hierarchie des Projekts:
- Keine künstliche Tiefe (nicht verschachteln um zu verschachteln)
- Keine flache Struktur wenn eine Hierarchie natürlich existiert
- Maximal 4 Ebenen Tiefe für Code, 6 für Dokumentation
- Bei mehr als 10 Dateien pro Ordner: Unterordner in Betracht ziehen

## Naming-Konventionen

### Ordner
- **kebab-case** (Bindestriche): `user-management/`, `api-gateway/`
- Kleinbuchstaben
- Keine Leerzeichen, keine Unterstriche
- Selbsterklärend: Ordner-Name sagt was drin ist, nicht wie es gemacht ist

### Dateien
- **kebab-case** für Markdown und Config: `endpoint-spec.md`, `docker-compose.yml`
- Sprachspezifische Konventionen für Code: `camelCase.ts`, `snake_case.py`
- Keine Leerzeichen in Dateinamen
- Datei-Name beschreibt den Inhalt, nicht das Datum oder den Autor

### Root-Dateien
Im Projekt-Root nur:
- `AGENTS.md` — Framework-Regeln
- `README.md` — Projekt-Beschreibung
- `.gitignore`
- `.framework-source.md` — Framework-Marker
- Config-Dateien die das gesamte Projekt betreffen (`package.json`, `docker-compose.yml`, etc.)
- Keine Business-Logik im Root

## Dokumentations-Struktur

Dokumentation folgt der Projekt-Struktur, nicht umgekehrt:
- `docs/` spiegelt die Domänen-Hierarchie des Projekts
- Pro Domäne ein Unterordner, pro Thema eine Datei
- Verschachtelung so tief wie nötig, so flach wie möglich
- Keine flachen `docs/` mit 50 Dateien — in Unterordner gruppieren

## Agent-Zuordnung

Die Agent-Regeln (`AGENTS.md`) werden in den Ordnern platziert die sie betreffen:
- `src/` → Backend + Architect Regeln
- `src/api/` → Security Regeln
- `frontend/` → Frontend Regeln
- `tests/` → Test Regeln
- `docs/` → Documentation Regeln
- `db/` oder `migrations/` → Database Regeln

Bei Unklarheit entscheidet der Mensch. Bei mehreren Agenten in einem Ordner: Regeln kombinieren in eine `AGENTS.md`.

## Struktur-Verantwortung

| Rolle | Verantwortung |
|---|---|
| **Architect Agent** | Prüft Struktur bei Architektur-Änderungen, identifiziert Monolithen, empfiehlt Trennung |
| **Onboarding Agent** | Erstellt initiale Struktur beim Projekt-Onboarding, platziert Agent-Regeln |
| **Orchestrator** | Verweist auf diese Policy bei Struktur-Fragen, aktiviert Architect Agent bei Bedarf |
| **Governance Agent** | Prüft Struktur-Konformität bei Reviews |

## Anti-Patterns

| Anti-Pattern | Problem | Besser |
|---|---|---|
| `utils.ts` mit 20 Funktionen | God-File, untestbar | `utils/math/add.ts`, `utils/string/trim.ts` |
| `docs/` mit 50 flachen Dateien | Unübersichtlich | `docs/api/auth/`, `docs/infrastructure/docker/` |
| `controllers/` mit DB-Zugriff | Schichten vermischt | `user/user-controller.ts` + `user/user-repository.ts` |
| `misc/` oder `stuff/` Ordner | Keine Verantwortlichkeit | Löschen oder richtig benennen |
| Business-Logik in `main.ts` | Monolith | `main.ts` nur Orchestrierung, Logik in Modulen |
| 1000-Zeilen-Datei | Unwartbar | Nach Verantwortlichkeit aufteilen |

## Prüfung bei neuen Dateien

Bevor eine neue Datei erstellt wird:
1. Gehört sie in einen bestehenden Ordner mit gleicher Verantwortlichkeit?
2. Wenn ja → dort ablegen
3. Wenn nein → neuen Ordner erstellen mit selbsterklärendem Namen
4. Datei-Name beschreibt den Inhalt
5. Eine primäre Einheit pro Datei
6. Kein neuer Catch-all-Ordner

## Dynamische Anpassung

Die Struktur darf sich während der Entwicklung ändern — aber kontrolliert:
- Ordner-Umbenennung erfordert Architect Agent Review
- Neue Top-Level-Ordner erfordern menschliche Freigabe
- Struktur-Änderungen werden in `session-status.md` dokumentiert
- Bei größeren Refactorings: Architekt Agent einbinden

## Quellen

- One Function Per File: Chris Frewin, Level Up Coding (2025)
- Single Responsibility + SOLID: Clean Code JavaScript (ryanmcdermott)
- One Importable Owner Per File: AgentPlaybook (taehwandev)
- Naming Conventions: MIT Broad Institute, World Bank GitHub Template
- Directory Structure: Hitchhiker's Guide to Python, Carpentries Incubator

## Abschlussregel

Struktur folgt Verantwortlichkeit, nicht Gewohnheit. Jeder Ordner und jede Datei muss selbsterklärend sein. Intuitive Navigation ist das Ziel — ein Mensch findet jede Datei durch Logik, nicht durch Suche.
