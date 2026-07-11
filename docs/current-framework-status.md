# Aktueller Framework-Status

## Zweck

Dieses Dokument beschreibt den aktuellen Stand des KI-Agenten-Frameworks.

## Repository

Produkt-Repository:

`D:\Arbeit\KI-Agenten-Framework`

GitHub:

`https://github.com/dobbertin/KI-Agenten-Framework`

## Aktueller Git-Stand

Letzter bekannter Commit:

`c882516 feat: mandatory agent identification — all agents must prefix chat responses with [Agent-Name]`

## Architektur

Das Framework trennt:

- Produkt-Repository (Framework-Artefakte)
- Obsidian LLM-Wiki (dauerhaftes Wissen)
- Runtime-Nachrichten (lokaler Zustand)
- GitHub-Versionierung

## Produkt-Repository

Das Produkt-Repository enthält:

- Root `AGENTS.md` (global, immer aktiv)
- `agent-system/` (Policies, Templates, Agent-Bibliothek)
- Agentenspezifische `AGENTS.md` (Bibliothek unter `agent-system/agents/<name>/`)
- `handoff-prompt-template.md` (Orchestrator→Agent Handoff)
- Policies (12 Dateien)
- Workflows (25 unter `.windsurf/workflows/`)
- Skills (5 unter `.windsurf/skills/`)
- Dokumentation (`docs/`)

## Obsidian LLM-Wiki

Das kanonische LLM-Wiki liegt unter:

`D:\Dokumente\Obsidian\KI-Agenten-Framework`

Nur der Knowledge Agent darf Obsidian direkt ändern.

Andere Agenten senden KnowledgeIngestRequests.

### Wikis

- **agent-knowledge-wiki** — Agent-Learnings, Governance, Patterns
- **project-wiki** — Projektspezifisches Wissen
- **domain-wiki** — Domänenspezifisches Fachwissen

## Bestehende Agenten

Alle Agenten mit AGENTS.md definiert:

- Orchestrator Agent
- Onboarding Agent
- Architect Agent
- KI-Governance Agent
- Knowledge Agent
- Frontend Agent
- Backend Agent
- Database Agent
- Reviewer Agent
- Code Reviewer Agent
- Security Agent
- DSGVO Agent
- Documentation Agent
- Test Agent
- DevOps Agent
- GitHub Agent

## Zentrale Policies

Aktuell vorhanden:

- Runtime Context
- Preflight Checklist
- Completion Checklist
- Knowledge Preservation Policy
- Obsidian Write Policy
- Agent Communication Policy
- Self-Improvement Policy
- Research and Escalation Policy
- Instruction Budget Policy
- Skill Policy
- Insight Evaluation Policy
- Session Continuity Policy
- Project Structure Policy

## Zentrale Workflows

Aktuell vorhanden:

- `/agent-preflight`
- `/agent-send-message`
- `/agent-process-inbox`
- `/agent-knowledge-preservation-review`
- `/agent-self-improvement-review`
- `/agent-research-and-escalation`
- `/agent-select-target`
- `/wiki-ingest`
- `/wiki-query`
- `/wiki-lint`
- `/project-onboarding`
- `/framework-sync-back`
- `/github-repo-audit`
- `/governance-review-request`
- `/governance-lint-rules`
- `/governance-apply-approved-change`
- `/governance-check-agent-consistency`
- `/governance-triage-insight`
- `/governance-review-agent-improvement`
- `/governance-check-instruction-budget`

## Zentrale Skills

Aktuell vorhanden:

- `@preflight-safety`
- `@wiki-maintenance`
- `@governance-review`
- `@github-hygiene`
- `@agent-message-routing`

## AGENTS.md Scoping-Modell

Windsurf aktiviert `AGENTS.md` automatisch basierend auf dem Speicherort:

- Root `AGENTS.md`: immer aktiv (global + Orchestrator)
- `<ordner>/AGENTS.md`: automatisch aktiv bei Arbeit in diesem Ordner
- `agent-system/agents/<name>/AGENTS.md`: Bibliothek (Vorlagen, nicht aktiv im Projekt)

Bei Projekt-Onboarding kopiert der Onboarding Agent die passenden Agent-Regeln als `AGENTS.md` in die Arbeitsordner des Projekts.

## Multi-Chat-Workflow

Der Orchestrator generiert fertige Handoff-Prompts (nach `handoff-prompt-template.md`).
Der User öffnet neue Chat-Fenster und fügt die Prompts ein.
Agenten kommunizieren untereinander über Inbox/Outbox-System.

```
Chat 1 (Root): Orchestrator → Handoff-Prompt → "Öffne Chat 2 in <ordner>"
Chat 2 (<ordner>): User fügt Prompt ein → AGENTS.md auto-aktiv → Agent arbeitet → Inbox-Nachricht
Chat 1 (Root): User "Agent fertig" → Orchestrator liest Inbox → nächster Schritt
```

## Agent-Identifikation

Jeder Agent muss sich bei jeder Chat-Rückmeldung identifizieren:

`[<Agent-Name>] <Nachricht>`

## Messaging

Agentenkommunikation nutzt:

- source/outbox
- target/inbox
- target/archive
- Message ID
- Conversation ID

Runtime-Nachrichten werden im Framework-Repository nicht committed.

## Wissenssicherung

Dauerhaftes Wissen wird über den Knowledge Agent in Obsidian gepflegt.

KnowledgeIngestRequests aus Agentenkommunikation erzeugen Raw-Source-Snapshots.

## Offene Punkte

- Wiki-Lint regelmäßig durchführen
- Agentenspezifische AGENTS.md langfristig weiter verschlanken
- Skill-Set später um Fachskills erweitern
- Framework auf Zielprojekte anwenden (z.B. Open Workspace Stack)
- Masterprompt für Greenfield- und Bestandsprojekte erstellen
- Onboarding Agent im Projekt-Einsatz testen (dynamic querying)

## Framework-Onboarding und Sync

Das Framework unterstützt zwei Onboarding-Modi:

- Greenfield: `docs/onboarding-greenfield.md`
- Brownfield: `docs/onboarding-brownfield.md`

Sync-Mechanismus: `docs/framework-sync.md`

Standardisierter Ablageort in Projekten: `99_FrameworkVerbesserungen/`

Marker-Datei: `.framework-source.md` (Template: `docs/framework-source-template.md`)

Workflows:

- `/project-onboarding`
- `/framework-sync-back`

Der Onboarding Agent ist für das Setup zuständig.

Der Orchestrator im Quell-Framework ist der zentrale Knotenpunkt für Sync.
