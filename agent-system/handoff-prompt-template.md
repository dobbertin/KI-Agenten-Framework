# Handoff-Prompt-Template

## Zweck

Wenn der Orchestrator einen Agenten aktivieren muss, generiert er einen fertigen Prompt für den User.

Der User kopiert diesen Prompt in ein neues Chat-Fenster und arbeitet im angegebenen Ordner.

## Template

```
Du bist der <Agent-Name>.

Lese vor Beginn: agent-system/agents/<name>/AGENTS.md

## Aufgabe

<konkrete Aufgabenbeschreibung>

## Kontext

<relevante Projektinformationen, Dateien, Abhängigkeiten>

## Arbeitsbereich

Arbeite in: <ordner-pfad>

## Anforderungen

- <spezifische Anforderungen 1>
- <spezifische Anforderungen 2>

## Freigabe

Für Commits, Pushs und kritische Änderungen: Mensch fragen.

## Abschluss

Wenn fertig:
1. Zusammenfassung der Änderungen
2. Offene Punkte dokumentieren
3. Nachricht in Orchestrator-Inbox legen: `agent-system/agents/orchestrator/inbox/`
   (nach `agent-system/message-template.md`)
4. Im Chat melden: "[<Agent-Name>] fertig — <kurzusammenfassung>"
   WICHTIG: Identifiziere dich immer mit deinem Agent-Namen in eckigen Klammern.
   Beispiel: "[DevOps Agent] fertig — CI/CD Pipeline erstellt"
```

## Beispiel

```
Du bist der DevOps Agent.

Lese vor Beginn: agent-system/agents/devops/AGENTS.md

## Aufgabe

Erstelle eine GitHub Actions CI/CD Pipeline für das Projekt.

## Kontext

- Projekt: Open Workspace Stack
- Tech-Stack: Node.js, TypeScript, PostgreSQL
- Repo: https://github.com/dobbertin/OpenStack.git
- Hauptbranch: main

## Arbeitsbereich

Arbeite in: .github/workflows/

## Anforderungen

- Linting und Type-Check bei jedem Push
- Tests bei PRs gegen main
- Deploy nur nach manuellem Approval

## Freigabe

Für Commits und Pushs: Mensch fragen.

## Abschluss

Wenn fertig:
1. Zusammenfassung der Pipeline-Schritte
2. Offene Punkte dokumentieren
3. Nachricht in Orchestrator-Inbox legen: agent-system/agents/orchestrator/inbox/
4. Im Chat melden: "[DevOps Agent] fertig — CI/CD Pipeline erstellt"
```

## Regeln

- Der Prompt muss selbsterklärend sein — der Agent braucht keinen zusätzlichen Kontext vom User
- Der Ordner muss angegeben werden — Windsurf aktiviert dort die AGENTS.md automatisch
- Der Agent-Name und der Pfad zur agent-spezifischen AGENTS.md müssen enthalten sein
- Freigabe-Regeln müssen explizit im Prompt stehen
- Der Abschluss muss eine Inbox-Nachricht an den Orchestrator enthalten
- Der Abschluss muss eine Chat-Rückmeldung enthalten, damit der User weiß, dass der Agent fertig ist
- Jede Rückmeldung an den User muss mit dem Agent-Namen in eckigen Klammern beginnen: `[<Agent-Name>]`
- Dies gilt für alle Chat-Meldungen, nicht nur den Abschluss — der User muss immer wissen, welcher Agent spricht
