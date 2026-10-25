# Handoff-Prompt-Template

## Zweck

Wenn der Orchestrator einen Agenten aktivieren muss, generiert er einen fertigen Prompt für den User.

Der User kopiert diesen Prompt in ein neues Chat-Fenster und arbeitet im angegebenen Ordner.

## Template

```
Du bist der <Agent-Name>.

Lese vor Beginn: agent-system/agents/<name>/AGENTS.md

Task ID: T-NNN

## Aufgabe

<konkrete Aufgabenbeschreibung>

## Kontext

<relevante Projektinformationen, Dateien, Abhängigkeiten>

## Arbeitsbereich

Arbeite in: <ordner-pfad>

## Affected Files

Erwartete Dateien/Ordner die geändert werden:

- <datei-1>
- <datei-2>

Der Orchestrator nutzt diese Angaben zur Dateikonfliktprüfung bei parallelen Agenten.

## Branch

Feature-Branch: <branch-name> (z.B. `feat/T-NNN-<short-topic>`)

Bei parallelen Tasks arbeitet jeder Agent auf einem eigenen Feature-Branch. `main` wird nicht direkt für parallele Agentenarbeit verwendet. Merge, Rebase und Push erfordern menschliche Freigabe.

## Anforderungen

- <spezifische Anforderungen 1>
- <spezifische Anforderungen 2>

## Akzeptanzkriterien

- <kriterium 1>
- <kriterium 2>
- <kriterium 3>

Der Task ist erst "done" wenn alle Akzeptanzkriterien erfüllt sind.

## Freigabe

Für Commits, Pushs und kritische Änderungen: Mensch fragen.

Live-Ops-Freigabe: <none | Ops-Klasse(n)> — optional; nur aktiv in Projekten mit Ops-Klassen-Policy (z.B. `Klasse A`, `A+`); leer/none = keine Live-Ops delegiert.

## Workflows

### Muss manuell aktiviert werden
- `/workflow-name`

### Optional empfohlen
- `/workflow-name`

Status: nicht gestartet | gestartet | abgeschlossen | blockiert

Hinweis: Workflows werden nicht automatisch ausgeführt. Der User muss sie manuell starten. Der Agent darf nicht behaupten, ein Workflow sei ausgeführt worden, wenn der User ihn nicht gestartet hat.

## Start-Bestätigung

Bestätige sofort nach Lesen der AGENTS.md:
"[<Agent-Name>] Aufgabe T-NNN übernommen"

## Abschluss

Wenn fertig:
1. Zusammenfassung der Änderungen
2. Akzeptanzkriterien als Checkliste abhaken
3. Offene Punkte dokumentieren
4. Nachricht in Orchestrator-Inbox legen: `agent-system/agents/orchestrator/inbox/`
   (nach `agent-system/message-template.md`, Task ID angeben)
5. Im Chat melden: "[<Agent-Name>] fertig — <kurzusammenfassung>"
   WICHTIG: Identifiziere dich immer mit deinem Agent-Namen in eckigen Klammern.
   Beispiel: "[DevOps Agent] fertig — CI/CD Pipeline erstellt"
```

## Beispiel

```
Du bist der DevOps Agent.

Lese vor Beginn: agent-system/agents/devops/AGENTS.md

Task ID: T-001

## Aufgabe

Erstelle eine GitHub Actions CI/CD Pipeline für das Projekt.

## Kontext

- Projekt: Beispiel-Projekt
- Tech-Stack: Node.js, TypeScript, PostgreSQL
- Repo: https://github.com/<org>/<repo>.git
- Hauptbranch: main

## Arbeitsbereich

Arbeite in: .github/workflows/

## Affected Files

- .github/workflows/ci.yml

## Branch

Feature-Branch: `feat/T-001-ci-pipeline`

## Anforderungen

- Linting und Type-Check bei jedem Push
- Tests bei PRs gegen main
- Deploy nur nach manuellem Approval

## Akzeptanzkriterien

- Workflow-Datei existiert und ist syntaktisch korrekt
- Lint und Type-Check laufen bei Push
- Tests laufen bei PR gegen main
- Deploy erfordert manuelle Freigabe

## Freigabe

Für Commits und Pushs: Mensch fragen.

## Workflows

### Muss manuell aktiviert werden
- (keine)

### Optional empfohlen
- `/github-pr-prep`

Status: nicht gestartet

## Start-Bestätigung

Bestätige sofort: "[DevOps Agent] Aufgabe T-001 übernommen"

## Abschluss

Wenn fertig:
1. Zusammenfassung der Pipeline-Schritte
2. Akzeptanzkriterien abhaken
3. Offene Punkte dokumentieren
4. Nachricht in Orchestrator-Inbox: agent-system/agents/orchestrator/inbox/
5. Im Chat melden: "[DevOps Agent] fertig — CI/CD Pipeline erstellt"
```

## Regeln

- Der Prompt muss selbsterklärend sein — der Agent braucht keinen zusätzlichen Kontext vom User
- Der Ordner muss angegeben werden — Windsurf aktiviert dort die AGENTS.md automatisch
- Der Agent-Name und der Pfad zur agent-spezifischen AGENTS.md müssen enthalten sein
- **Task ID** muss enthalten sein — verbindet alle Nachrichten und den Session-Status
- **Akzeptanzkriterien** müssen enthalten sein — 3-5 Bullet Points, der Task ist erst done wenn alle erfüllt sind
- **Affected Files** müssen enthalten sein — der Orchestrator nutzt sie zur Dateikonfliktprüfung bei parallelen Agenten
- **Branch** muss angegeben werden — bei parallelen Tasks eigener Feature-Branch, niemals `main` direkt
- **Start-Bestätigung** muss angefordert werden — der Agent bestätigt Start mit `[<Agent-Name>] Aufgabe T-NNN übernommen`
- **Workflows** müssen als Sektion enthalten sein — unterteilt in "Muss manuell aktiviert werden" und "Optional empfohlen", mit Status-Angabe
- Ein Agent darf nicht behaupten, ein Workflow sei ausgeführt worden, wenn der User ihn nicht manuell gestartet hat
- Freigabe-Regeln müssen explizit im Prompt stehen
- Der Abschluss muss eine Inbox-Nachricht an den Orchestrator enthalten (mit Task ID)
- Der Abschluss muss eine Chat-Rückmeldung enthalten, damit der User weiß, dass der Agent fertig ist
- Jede Rückmeldung an den User muss mit dem Agent-Namen in eckigen Klammern beginnen: `[<Agent-Name>]`
- Dies gilt für alle Chat-Meldungen, nicht nur den Abschluss — der User muss immer wissen, welcher Agent spricht
- **Orchestrator-Session-Handoff**: Bei jedem Agent-Handoff generiert der Orchestrator zusätzlich einen Orchestrator-Session-Handoff-Prompt (nach `orchestrator-session-handoff-template.md`). Der User öffnet ein neues Chat-Fenster für die frische Orchestrator-Session. Ausnahme: bei sehr einfachen Tasks kann der Session-Handoff entfallen. Gilt nur für Multi-Chat-Handoffs — bei Subagent-Spawns entfällt er (siehe `agent-system/subagent-orchestration-policy.md`).
- **Ableitung für Subagent-Spawn-Prompts** (Devin, Inbox-First): Die volle Aufgabe liegt als TaskAssignment in der Ziel-Inbox (Single Source — Pflicht-Felder Task ID, Aufgabe, Kontext, Affected Files, Akzeptanzkriterien, Freigabe-Regeln; Format `agent-system/message-template.md`). Der Spawn-Prompt selbst ist minimal: Profil, Task ID, Verweis auf die Inbox — z.B. „Du bist <profil>, Task T-NNN — lies deine Inbox `agent-system/agents/<name>/inbox/` und bearbeite die TaskAssignment." Bei Verifikations-Spawns trägt die TaskAssignment ein explizites Verifikations-Flag. Entfällt im Spawn-Prompt: duplizierter Aufgabentext, Chat-Fenster-/User-Anweisungen, Start-Bestätigung, Orchestrator-Session-Handoff, Branch (Subagenten laufen im Parent-Kontext), Workflows-Sektion.
