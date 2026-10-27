# Handoff-Prompt-Template

## Zweck

Wenn der Orchestrator einen Agenten aktivieren muss, generiert er einen fertigen Prompt für den User.

Der User kopiert diesen Prompt in ein neues Chat-Fenster und arbeitet im angegebenen Ordner.

## Form-Auswahl-Regel

- **Multi-Chat-Handoff** (User öffnet neues Chat-Fenster): Struktur dieses Templates — Vollform oder Kurzform (Mindestprofil unten).
- **`run_subagent`-Spawn** (Devin-Default bei Profil-Match): Minimalform nach `agent-system/subagent-orchestration-policy.md` (Inbox-First).
- Keine dritte Form. Die Spawn-Minimalform ist für Multi-Chat-Handoffs verboten — der Chat-Agent startet kalt ohne Spawn-Kontext und braucht das Mindestprofil.

## Template

```
Du bist der <Agent-Name>.

Projekt-Repository: <absoluter-pfad> (alle Pfadangaben relativ hierzu)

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

## Beispiel — Vollform (Referenz)

```
Du bist der DevOps Agent.

Projekt-Repository: <absoluter-pfad-des-projekts> (alle Pfadangaben relativ hierzu)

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

## Kurzform — Mindestprofil (Standard bei Multi-Chat)

Die Kurzform ist legitim, wenn sie **alle** folgenden Pflicht-Elemente enthält und Aufgabe/Kontext auf die konkrete Inbox-TaskAssignment verweist (Single Source — kein duplizierter Aufgabentext). Gekürzt werden dürfen nur die Detail-Elemente (Aufgabe, Kontext, Affected Files, Anforderungen, Akzeptanzkriterien) — nie die Aktivierungs- und Ritual-Elemente:

- Agent-Identität: `Du bist der <Agent-Name>`
- `Projekt-Repository:`-Zeile (absoluter Pfad — alle relativen Pfade gelten ab diesem Root)
- `Lese vor Beginn: agent-system/agents/<name>/AGENTS.md`
- Task-ID + Verweis auf die konkrete Inbox-TaskAssignment-Datei(en) — die TaskAssignment trägt Aufgabe, Kontext, Affected Files, Anforderungen und Akzeptanzkriterien
- Arbeitsordner
- Freigabe-Regeln inkl. `Live-Ops-Freigabe`- und `Git-Freigabe`-Feld
- Branch — Pflicht bei Datei-/Code-Arbeit; bei reinen Mailbox-/Read-only-Tasks Vermerk `Branch: —`
- Workflows-Sektion — nur wenn der Task Workflows benötigt; sonst Entfall im Prompt (die Workflow-Hinweis-Regel bleibt Pflicht, Träger ist dann die Inbox-TaskAssignment)
- Start-Bestätigung (`"[<Agent-Name>] Aufgabe T-NNN übernommen"`)
- Abschluss-Ritual (TaskResult in Orchestrator-Inbox + `[<Agent-Name>] fertig — …`-Meldung)

Hinweis: Der Orchestrator-Session-Handoff ist ein orchestrator-seitiges Artefakt — **kein** Element des Agent-Mindestprofils.

### Beispiel — Kurzform (Standard)

```
Du bist der DevOps Agent.

Projekt-Repository: <absoluter-pfad-des-projekts> (alle Pfadangaben relativ hierzu)

Lese vor Beginn: agent-system/agents/devops/AGENTS.md

Arbeitsordner: agent-system/
Branch: feat/T-042-health-check-fix
Live-Ops-Freigabe: none | Git-Freigabe: none — Commits/Push und kritische Änderungen: Mensch fragen.

Task T-042 — Aufgabe, Kontext, Affected Files und Akzeptanzkriterien:
agent-system/agents/devops/inbox/<taskassignment-datei>.md

Starte mit "[DevOps Agent] Aufgabe T-042 übernommen".
Abschluss: TaskResult in der Orchestrator-Inbox + "[DevOps Agent] fertig — <kurz>".
```

## Selbstcheck (Pflicht vor Auslieferung eines Multi-Chat-Prompts)

Der Orchestrator prüft den fertigen Prompt gegen diese Liste:

- [ ] Form korrekt gewählt? (Multi-Chat → Voll-/Kurzform dieses Templates; Spawn → Minimalform nach `subagent-orchestration-policy.md`)
- [ ] Agent-Identität + `Projekt-Repository:`-Zeile + `Lese vor Beginn` enthalten?
- [ ] Task-ID + Verweis auf die konkrete Inbox-TaskAssignment-Datei enthalten?
- [ ] Inbox-TaskAssignment trägt das erwartete TaskResult-Namensmuster als Metadaten-Feld (`message-template.md`)?
- [ ] Arbeitsordner angegeben?
- [ ] Freigabe-Regeln inkl. `Live-Ops-Freigabe`- und `Git-Freigabe`-Feld enthalten?
- [ ] Branch gesetzt — oder `—`-Vermerk bei Mailbox-/Read-only-Task?
- [ ] Workflows-Sektion vorhanden, falls der Task Workflows benötigt?
- [ ] Start-Bestätigung + Abschluss-Ritual (TaskResult + `[<Agent-Name>]`-Meldung) enthalten?

## Regeln

- **Geltungsbereich**: Die folgenden Pflichten gelten für die Vollform. Die Kurzform ist legitim, wenn sie das Mindestprofil (siehe oben) erfüllt und auf die konkrete Inbox-TaskAssignment verweist.
- **Projekt-Verankerung ist Pflicht** (Mehr-Projekt-IDE): Der Prompt nennt den absoluten Projekt-Repository-Pfad im Kopf — alle relativen `agent-system/…`-Pfade gelten ab diesem Root
- Der Prompt muss selbsterklärend sein — der Agent braucht keinen zusätzlichen Kontext vom User
- Der Ordner muss angegeben werden — die Plattform aktiviert dort die AGENTS.md automatisch (Windsurf/Cascade, Devin)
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
- **Ableitung für Subagent-Spawn-Prompts** (Devin, Inbox-First): Die volle Aufgabe liegt als TaskAssignment in der Ziel-Inbox (Single Source — Pflicht-Felder Task ID, Aufgabe, Kontext, Affected Files, Akzeptanzkriterien, Freigabe-Regeln; Format `agent-system/message-template.md`). Der Spawn-Prompt selbst ist minimal: Profil, Projekt-Repository-Pfad, Task ID, Verweis auf die Inbox — z.B. „Du bist <profil> im Projekt `<repo-absoluter-pfad>`, Task T-NNN — lies deine Inbox `agent-system/agents/<name>/inbox/` und bearbeite die TaskAssignment." Bei Verifikations-Spawns trägt die TaskAssignment ein explizites Verifikations-Flag. Entfällt im Spawn-Prompt: duplizierter Aufgabentext, Chat-Fenster-/User-Anweisungen, Start-Bestätigung, Orchestrator-Session-Handoff, Branch (Subagenten laufen im Parent-Kontext), Workflows-Sektion.
