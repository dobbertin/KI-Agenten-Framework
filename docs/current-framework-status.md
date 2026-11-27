# Aktueller Framework-Status

## Zweck

Dieses Dokument beschreibt den aktuellen Stand des KI-Agenten-Frameworks.

## Repository

Produkt-Repository:

`D:\Arbeit\KI-Agenten-Framework`

GitHub:

`https://github.com/dobbertin/KI-Agenten-Framework`

## Aktueller Git-Stand

Letzter Commit:

`c846756 fix(scripts): devin-zentrische formulierungen neutralisiert` — danach uncommitted: GCR-2026-11-27-009 OWS Sync-back Bundle 2

(Stand: 2026-11-27 — GCR-008 committed; GCR-009-Umsetzung im Working Tree, noch uncommitted)

## Architektur

Das Framework trennt:

- Produkt-Repository (Framework-Artefakte)
- Obsidian LLM-Wiki (dauerhaftes Wissen)
- Runtime-Nachrichten (lokaler Zustand)
- GitHub-Versionierung

## Produkt-Repository

Das Produkt-Repository enthält:

- Root `AGENTS.md` (global, immer aktiv)
- `agent-system/` (37 Steuerdateien: Policies, Templates, Checklisten, Registry — plus `agent-system/AGENTS.md`)
- Agentenspezifische `AGENTS.md` (Bibliothek unter `agent-system/agents/<name>/` — 22 Mailbox-/Rollenordner)
- `handoff-prompt-template.md` (Orchestrator→Agent Handoff)
- Workflows (25 unter `.windsurf/workflows/`)
- Skills (6 unter `.windsurf/skills/`)
- Subagent-Profile (17 Paare: `.agents/agents/` kanonisch + `.devin/agents/` Mirror)
- `framework-updates/` (versionierte Update-Pakete)
- `scripts/` (u.a. `validate-framework.ps1`)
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
- License Agent
- Update Agent
- Persona Agent
- PM Agent
- kiaf-explore Subagent (Devin-Profil)

Subagent-Profile (`.agents/agents/` + `.devin/agents/`, Stand GCR-009): kiaf-explore, kiaf-architect, kiaf-backend, kiaf-code-reviewer, kiaf-database, kiaf-devops, kiaf-documentation, kiaf-dsgvo, kiaf-frontend, kiaf-governance, kiaf-knowledge, kiaf-license, kiaf-persona, kiaf-pm, kiaf-reviewer, kiaf-security, kiaf-test

## Zentrale Policies

Aktuell vorhanden:

- Runtime Context
- Preflight Checklist
- Completion Checklist
- Knowledge Preservation Policy
- Obsidian Write Policy
- Agent Communication Policy
- Message Catalog
- Message Routing Policy
- Decision Classification Policy
- Delegation Request Policy
- Coding Policy
- Self-Improvement Policy
- Research and Escalation Policy
- Instruction Budget Policy
- Skill Policy
- Skill Index
- Insight Evaluation Policy
- Session Continuity Policy
- Project Structure Policy
- Subagent Orchestration Policy
- Approval Policy
- Model Whitelist
- Server Operations Policy (Template)
- Knowledge Routing

Templates: message-template, handoff-prompt-template, handoff-template, orchestrator-session-handoff-template, framework-update-prompt-template, governance-change-request-template, subagent-profil-template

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
- `/github-initial-setup-plan`
- `/github-issue-plan`
- `/github-pr-prep`
- `/github-release-prep`
- `/wiki-routing-review`
- `/wiki-update-from-decision`

## Zentrale Skills

Aktuell vorhanden (plattformneutral, Aufrufsyntax je nach Plattform — siehe `docs/platform-compatibility.md`):

- `preflight-safety`
- `wiki-maintenance`
- `governance-review`
- `github-hygiene`
- `agent-message-routing`
- `architect-research`

Aufruf:

- Windsurf/Cascade: `@skill-name`
- Devin: `/skill-name` oder Skill-Auswahl

## AGENTS.md Scoping-Modell

Windsurf/Cascade und Devin aktivieren `AGENTS.md` automatisch basierend auf dem Speicherort:

- Root `AGENTS.md`: immer aktiv (global + Orchestrator)
- `<ordner>/AGENTS.md`: automatisch aktiv bei Arbeit in diesem Ordner
- `agent-system/agents/<name>/AGENTS.md`: Bibliothek (Vorlagen, nicht aktiv im Projekt)

Bei Projekt-Onboarding kopiert der Onboarding Agent die passenden Agent-Regeln als `AGENTS.md` in die Arbeitsordner des Projekts.

## Arbeitsmodus: Quell-Framework vs Projekt

**Quell-Framework** (dieses Repo): Agenten arbeiten direkt im Chat. Multi-Chat optional. Framework-Verbesserungen haben Vorrang. Direkte Bearbeitung von Policies, AGENTS.md, Workflows erlaubt.

**Projekt-Einsatz** (Onboarding-Kopie): Multi-Chat verbindlicher Fallback; in Devin Subagent-First bei Profil-Match (`run_subagent`, Inbox-First — Opt-in für Bestandsprojekte, Opt-out dokumentierbar bei Neu-Onboardings; `agent-system/subagent-orchestration-policy.md`). Agenten über `run_subagent` oder Handoff-Prompts in separaten Chat-Fenstern. Kommunikation über Inbox/Outbox. Verbesserungen über `99_FrameworkVerbesserungen/`.

## Orchestrator-as-Hub

Der Orchestrator ist der **Single Point of Contact** für alle Agenten. Agenten kommunizieren nicht direkt untereinander.

- **Operative Kommunikation** (Tasks, QS-Trigger, Workflow-Chains) → via Orchestrator
- **Governance-Kommunikation** (GCRs, Self-Improvement) → direkt an Governance Agent (Ausnahme, Orchestrator erhält informative Notiz)

### QS-Trigger

Wenn ein Agent fertig meldet, prüft der Orchestrator ob QS-Agenten aktiviert werden müssen (Code Reviewer, Test Agent, Security Agent, Knowledge Agent, etc.). Agenten können QS-Bedarf empfehlen — der Orchestrator entscheidet.

### Workflow-Chains

Der Orchestrator plant ganze Ketten: `Architect → Reviewer → Backend → Code Reviewer → Test → Documentation → Knowledge`. Ketten sind nicht starr — anpassbar an Aufgabe, Risiko und Empfehlungen.

### Task-Queue-Disziplin

Unabhängige Aufgaben werden parallel geplant und aktiviert (Parallelität-by-default, bis 10 Agenten-Aktivierungen); sequentiell nur bei Konflikt-Katalog-Treffer oder begründeter Ausnahme. Blockaden markieren und nächsten freien Task starten. Details: `agent-system/subagent-orchestration-policy.md` §Parallel-Saturation-Modus.

## Multi-Chat-Workflow

Der Orchestrator generiert fertige Handoff-Prompts (nach `handoff-prompt-template.md`).
Der User öffnet neue Chat-Fenster und fügt die Prompts ein.
Agenten melden Ergebnisse an Orchestrator-Inbox.

```
Chat 1 (Root): Orchestrator → Handoff-Prompt → "Öffne Chat 2 in <ordner>"
Chat 2 (<ordner>): User fügt Prompt ein → AGENTS.md auto-aktiv → Agent arbeitet → Abschlussmeldung an Orchestrator-Inbox
Chat 1 (Root): User "Agent fertig" → Orchestrator liest Inbox → QS-Trigger prüfen → nächster Schritt
```

Default in Devin (bei Profil-Match): Der Orchestrator schreibt die TaskAssignment in die Ziel-Inbox (Inbox-First) und aktiviert das registrierte `kiaf-`-Profil per `run_subagent` — TaskResults landen ebenfalls in der Orchestrator-Inbox (Zwei-Kopien-Modell). Multi-Chat bleibt der dokumentierte Fallback. Regeln: `agent-system/subagent-orchestration-policy.md`.

## Agent-Identifikation

Jeder Agent muss sich bei jeder Chat-Rückmeldung identifizieren:

`[<Agent-Name>] <Nachricht>`

## Three-Tier Boundaries

Alle 19 Agent-AGENTS.md nutzen das `Always / Ask First / Never` Modell:

- **Always**: Was der Agent immer tun darf (ohne Freigabe)
- **Ask First**: Was explizite Freigabe erfordert
- **Never**: Was der Agent nie tun darf

## Self-Improvement-Schleife

```
Agent führt Aufgabe aus
    ↓
Nach jeder nicht-trivialen Aufgabe: 9-Check-Fragen (unklare Regel? Fehlender Workflow? Wiederholter Fehler?)
    ↓
Verbesserung erkannt?
    ├── Nein → dokumentieren
    └── Ja → Governance Change Request (GCR) direkt an Governance Agent Inbox
              ↓
              Governance Agent reviewed: real? betroffen? Risiko?
              ↓
              Mensch freigt ab
              ↓
              Genehmigte Änderung wird umgesetzt
              ↓
              Feedback-Loop: Governance Agent informiert ursprünglichen Agenten
```

Im Projekt-Modus: Framework-Beobachtungen in `99_FrameworkVerbesserungen/framework-observations/`, menschlicher Transfer ins Quell-Framework nach Projektabschluss.

## Messaging

Agentenkommunikation nutzt:

- source/outbox
- target/inbox (via Orchestrator, außer Governance)
- target/archive
- Message ID
- Conversation ID

Runtime-Nachrichten werden im Framework-Repository nicht committed.

## Wissenssicherung

Dauerhaftes Wissen wird über den Knowledge Agent in Obsidian gepflegt.

KnowledgeIngestRequests aus Agentenkommunikation erzeugen Raw-Source-Snapshots.

## Onboarding-Pflichten

Der Onboarding Agent muss bei Projekt-Setup sicherstellen:

- **Project Map**: `docs/project-map.md` mit ASCII-Baum, verweis von Root-AGENTS.md (nicht eingebettet — 150-Zeilen-Limit)
- **Test-Commands**: Build-, Test- und Lint-Commands als copy-pastbare Code-Blöcke in Root-AGENTS.md
- **Three-Tier Boundaries**: Always / Ask First / Never in jeder Agent-AGENTS.md
- **Agent-Regeln**: Passende AGENTS.md in Projektordner kopiert

## Offene Punkte

- Wiki-Lint regelmäßig durchführen
- Subagent-Profile produktiv verifizieren (Welle 1/2/3 inkl. neuer Profile `kiaf-persona`, `kiaf-pm`, `kiaf-knowledge`)
- GCR-2026-11-27-009 (OWS Sync-back Bundle 2) final committen/pushen nach Mensch-Freigabe
- Weiteres Brownfield-Onboarding (Install-Anleitung: `INSTALL.md`)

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

Der Governance Agent besitzt den Sync-Back-Prozess. Der Orchestrator informiert den Menschen über anstehende Framework-Verbesserungen.
