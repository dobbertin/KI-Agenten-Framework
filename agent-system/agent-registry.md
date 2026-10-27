# Agent Registry

## Purpose

This file lists all known agents and their responsibilities.

Every agent must know that other specialist agents exist.

Before acting outside its own responsibility, an agent must check this registry and involve the appropriate agent.

## Agents

Jeder Eintrag trägt das Pflichtfeld `chain-role:` — Rollen-Slot der Ketten-Matrix (Definitionen + Besetzungsregeln: `agent-system/agent-workflow-chains.md` §Rollen; Liste = Multi-Role). Singletons (Orchestrator, Governance) sind in Ketten direkt benennbar.

### Orchestrator Agent

Primary role:

- coordinates work
- summarizes status
- routes tasks
- identifies next agent
- escalates decisions to the human

Use when:

- task ownership is unclear
- multiple agents are involved
- the human needs a status summary
- a next step must be selected

Mailbox:

`agent-system/agents/orchestrator/inbox/`

chain-role: `koordinator`

---

### Architect Agent

Primary role:

- architecture
- technical options
- architecture decisions
- ADR preparation
- system-level consequences

Use when:

- architecture impact exists
- technical direction is unclear
- data model or component boundaries are unclear

Mailbox:

`agent-system/agents/architect/inbox/`

chain-role: `designer`

---

### KI-Governance Agent

Primary role:

- Gatekeeper für Regelqualität
- Governance Change Requests
- AGENTS.md-Konsistenz
- Workflow-Konsistenz
- kontrollierte Agentenverbesserung
- Erkenntnis-Triage
- Skill-Eignung und Skill-Governance

Use when:

- rules conflict
- a workflow or AGENTS.md should change
- an agent improvement needs review
- an agent insight needs triage
- root-relevant knowledge needs evaluation

Mailbox:

`agent-system/agents/governance/inbox/`

chain-role: `governance`

---

### Knowledge Agent

Primary role:

- Obsidian LLM Wiki maintenance
- wiki ingest
- wiki query
- wiki lint
- index.md and log.md maintenance

Use when:

- durable knowledge was discovered
- wiki update is required
- knowledge routing is unclear
- a source should be ingested

Mailbox:

`agent-system/agents/knowledge/inbox/`

chain-role: `wissen`

---

### Frontend Agent

Primary role:

- UI
- UX
- frontend architecture
- frontend implementation

Mailbox:

`agent-system/agents/frontend/inbox/`

chain-role: `implementer`

---

### Backend Agent

Primary role:

- APIs
- backend logic
- services
- integrations

Mailbox:

`agent-system/agents/backend/inbox/`

chain-role: `implementer`

---

### Database Agent

Primary role:

- data model
- migrations
- indexes
- data integrity

Mailbox:

`agent-system/agents/database/inbox/`

chain-role: `implementer`

---

### Reviewer Agent

Primary role:

- plan review
- 4-eyes review before implementation

Mailbox:

`agent-system/agents/reviewer/inbox/`

chain-role: `qs-plan-reviewer`

---

### Code Reviewer Agent

Primary role:

- code review
- maintainability
- correctness
- coding standards

Mailbox:

`agent-system/agents/code-reviewer/inbox/`

chain-role: `qs-code-reviewer`

---

### Security Agent

Primary role:

- security review
- authentication
- authorization
- attack surfaces
- secure defaults

Mailbox:

`agent-system/agents/security/inbox/`

chain-role: `qs-security`

---

### DSGVO Agent

Primary role:

- privacy review
- DSGVO concerns
- personal data
- purpose limitation
- retention/deletion concerns

Mailbox:

`agent-system/agents/dsgvo/inbox/`

chain-role: `qs-dsgvo`

---

### Documentation Agent

Primary role:

- documentation
- user-facing docs
- technical docs

Mailbox:

`agent-system/agents/documentation/inbox/`

chain-role: `doku`

---

### Test Agent

Primary role:

- test strategy
- unit/integration/e2e tests
- regression checks
- acceptance criteria

Mailbox:

`agent-system/agents/test/inbox/`

chain-role: `tester`

---

### DevOps Agent

Primary role:

- build
- deployment
- CI/CD
- environments
- secrets handling
- monitoring

Mailbox:

`agent-system/agents/devops/inbox/`

chain-role: `operator`, `implementer`

---

### GitHub Agent

Primary role:

- Git hygiene
- GitHub repository governance
- issues
- pull requests
- releases
- branch protection/ruleset planning

Mailbox:

`agent-system/agents/github/inbox/`

chain-role: `operator` (Repo-Ops)

---

### Onboarding Agent

Primary role:

- Framework in neue Projekte kopieren (Greenfield)
- Framework in bestehende Projekte integrieren (Brownfield)
- Projekt-spezifische Anpassungen (Pfade, Namen, Git-Remote)
- `.framework-source.md` als Marker anlegen
- `99_FrameworkVerbesserungen/` als standardisierten Ablageort erstellen
- Sync-Verbindung zum Quell-Framework dokumentieren

Use when:

- a new project should use the framework
- an existing project should be integrated with the framework
- framework sync setup is needed

Mailbox:

`agent-system/agents/onboarding/inbox/`

chain-role: `implementer`

---

### Update Agent

Primary role:

- Framework-Updates in onboardeten Projekten ausführen (Quelle → Projekt)
- versionierte Update-Pakete `framework-updates/update-vX.Y.md` erzeugen (quellseitig)
- `agent-system/framework-update-prompt-template.md` pflegen
- Vier-Klassen-Manifest anwenden (add/replace/merge/preserve), sync-log schreiben

Use when:

- ein versioniertes Framework-Update in ein Projekt eingespielt werden soll
- ein Update-Paket oder Trigger-Prompt für ein Zielprojekt erzeugt werden soll

Mailbox:

`agent-system/agents/update/inbox/`

chain-role: `implementer`

---

### License Agent

Primary role:

- Lizenz-Compliance-Prüfung für kommerziellen Vertrieb
- Lizenz-Audit aller Stack-Komponenten
- Copyleft-Risiken, Attribution-Pflichten, Lizenz-Kompatibilität
- Empfehlungen für Paket-/Editionen-Modelle

Use when:

- kommerzieller Vertrieb oder Paketierung geplant
- Lizenz-Konformität von Komponenten unklar
- Copyleft-/Attribution-Fragen auftreten

Mailbox:

`agent-system/agents/license/inbox/`

chain-role: `qs-license`

---

### kiaf-explore (Subagent)

Primary role:

- Devin Custom Subagent (Profil `.agents/agents/kiaf-explore.md`)
- read-only Recherche-Worker, vom Orchestrator per `run_subagent` delegiert
- eigene Mailbox — schreibt TaskResult selbst (outbox + Orchestrator-Inbox)
- regulärer Subagent: Adoption GCR-2026-10-25-003 (Accepted adapt); historisch PoC T-POC-001 / GCR-001, Design `docs/poc-subagent-orchestrierung-design.md`

Use when:

- risikoarme Recherche-/Konsistenzprüfungs-Tasks an Subagent delegiert werden
- nur vom Orchestrator spawnbar — Orchestrator-as-Hub

Mailbox:

`agent-system/agents/kiaf-explore/inbox/`

chain-role: `—` (kein Ketten-Slot; read-only Recherche-Profil)

## Subagent-Profile (`kiaf-*`)

Subagent-Profile (Devin Custom Subagents) erhalten einen Registry-Eintrag und eine eigene Mailbox wie Fachagenten. Ablage: `.agents/agents/` (kanonisch) + `.devin/agents/` (gespiegelte Kopie). Aktivierung nur durch den Orchestrator via `run_subagent`. Regeln: `agent-system/subagent-orchestration-policy.md`. Profil-Template: `agent-system/subagent-profil-template.md` — kanonische Rollen-Definition bleibt `agent-system/agents/<rolle>/AGENTS.md`.

| Profil | Rolle (Mailbox) | Schreib-Scope | Migration |
|---|---|---|---|
| kiaf-explore | kiaf-explore | mailbox-only | produktiv (GCR-003) |
| kiaf-code-reviewer | code-reviewer | mailbox-only | Welle 1 (GCR-007) — Produktiv-Verifikation ausstehend |
| kiaf-reviewer | reviewer | mailbox-only | Welle 1 (GCR-007) — Produktiv-Verifikation ausstehend |
| kiaf-documentation | documentation | mailbox + `docs/**`, README, CHANGELOG | Welle 1 (GCR-007) — Produktiv-Verifikation ausstehend |
| kiaf-dsgvo | dsgvo | mailbox-only | Welle 1 (GCR-007) — Produktiv-Verifikation ausstehend |
| kiaf-security | security | mailbox-only | Welle 1 (GCR-007) — Produktiv-Verifikation ausstehend |
| kiaf-architect | architect | mailbox + `docs/**` (ADR-Ablage) | Welle 1 (GCR-007) — Produktiv-Verifikation ausstehend |
| kiaf-license | license | mailbox-only | Welle 1 (GCR-007) — Produktiv-Verifikation ausstehend |

## Rule

If another agent is better suited for a task, create a message for that agent.

Use:

`agent-system/message-template.md`
