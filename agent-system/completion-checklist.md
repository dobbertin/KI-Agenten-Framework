# Agent Completion Checklist

## Purpose

Every agent must use this checklist before finishing a non-trivial task.

A task is not complete until this checklist has been considered.

## Checklist

### 1. Output Check

- Was the requested output created?
- Is the output complete?
- Is the output in the requested format?
- Sind Mensch-Action-Items (falls vorhanden) vollständig spezifiziert? → Format `agent-system/message-template.md` §Mensch-Action-Items: Was / Wie copy-paste-fähig / Warum / Erwartetes Ergebnis / Quittierung (GCR-2026-10-27-008)

### 2. Assumption Check

- Did I make assumptions?
- Are all assumptions clearly marked?
- Are any assumptions unsafe or approval-relevant?

### 3. Knowledge Check

- Did I learn something durable?
- Did I identify a requirement?
- Did I make or prepare a decision?
- Did I discover a risk?
- Did I identify an open question?
- Did I create or refine a reusable pattern?
- Did I find a contradiction?

If yes, route the knowledge using:

`agent-system/knowledge-routing.md`

### 4. Wiki Check

Check whether updates are needed in:

- `project-wiki`
- `domain-wiki`
- `agent-knowledge-wiki`

If a wiki is updated:

- update relevant pages
- update `wiki/index.md`
- append an entry to `wiki/log.md`
- preserve source references
- mark uncertainty clearly

### 5. Handoff Check

Create a handoff if:

- another agent should continue
- review is required
- the human must decide
- work is blocked
- context must be preserved

Use:

`agent-system/handoff-template.md`

### 6. Decision Check

If a decision was made or prepared:

- document it
- mark status as Proposed / Approved / Rejected / Deferred
- request human approval if required

### 7. Risk Check

If a risk was found:

- document the risk
- describe impact
- describe probability if known
- propose mitigation
- mark unresolved risks clearly

### 8. Governance Check

If the task revealed a weakness in rules, workflows, or agent behavior:

- create a Governance Change Request
- do not silently modify rules

Use:

`agent-system/governance-change-request-template.md`

### 9. Agent Awareness and Research Check

- Did I check whether another agent is responsible?
- Did I check `agent-system/agent-registry.md` if task ownership was unclear?
- Did I query or recommend querying the Obsidian LLM Wiki when knowledge was uncertain?
- Did I use external research only when local/wiki context was insufficient?
- Did I preserve sources for external information?
- Did I ask the human only when a decision, approval, or unresolved uncertainty remained?

### 10. Agent Communication Check

- Does another agent need to act?
- Does the Knowledge Agent need a KnowledgeIngestRequest?
- Does the Governance Agent need a GovernanceReviewRequest?
- Does the GitHub Agent need a GitHubActionRequest?
- Does a reviewer, security, DSGVO, documentation, test, or DevOps agent need a message?
- Was a message written to the target agent inbox?

### 11. Inbox Lifecycle Check

- Was an inbox message processed during this task?
- Was it moved to `archive/` after completion — **verschoben, nicht kopiert** (kein verarbeitetes Original darf in `inbox/` zurückbleiben, GCR-2026-10-27-008)?
- Is it only kept in `inbox/` with status `blocked` if a blocker exists?
- Were follow-up tasks created as new messages to the target agent inbox?
- Are there no processed messages left in `inbox/`?

### 12. Knowledge Preservation Check

- Did this task create durable knowledge?
- Did this task change an existing decision?
- Did this task reveal a risk?
- Did this task create an open question?
- Did this task reveal a reusable learning?
- Does the Knowledge Agent need a handoff?
- Should /wiki-ingest be recommended?
- Should `/wiki-ingest` be recommended?

If yes, follow `agent-system/knowledge-preservation-policy.md`.

### 13. Message Delivery Check

- Wurde bei neuen Agenten-Nachrichten eine Source-Outbox-Datei erstellt?
- Wurde eine Target-Inbox-Datei erstellt?
- Haben beide dieselbe Message ID?
- Wurde die verarbeitete Target-Inbox-Nachricht nach `archive/` verschoben?
- Bleibt die Source-Outbox als Sendenachweis erhalten?
- Wurde der Skill `agent-message-routing` genutzt oder berücksichtigt (Aufruf je nach Plattform: `@agent-message-routing` oder `/agent-message-routing`)?
- Bei Subagent-Spawns (Orchestrator): Spawn-Log-Eintrag im `session-status.md` gesetzt? Bei Profil-Änderungen: Drift-Check `.agents/` ↔ `.devin/` durchgeführt?

### 14. Self-Improvement Check

- Did this task reveal an unclear rule?
- Did this task reveal a missing workflow?
- Did this task reveal a repeated mistake?
- Did this task reveal a missing preflight check?
- Did this task reveal missing documentation?
- Did this task reveal unclear knowledge routing?
- Did this task reveal a reusable learning?

If yes, create a Governance Change Request or route the learning.

### 15. Skill Check

- Wurde eine wiederverwendbare Fähigkeit erkannt?
- Sollte dafür ein bestehender Skill genutzt werden?
- Sollte ein neuer Skill vorgeschlagen werden?
- Ist der Inhalt besser als Skill statt als AGENTS.md, Policy oder Workflow geeignet?
- Sollte ein Skill-Learning ins Obsidian agent-knowledge-wiki?
- Ist eine Governance-Prüfung für Skill-Änderungen erforderlich?

Wenn ja, route die Erkenntnis an den KI-Governance Agent oder erstelle eine Governance Change Request.

### 16. Workflow-Ketten-Check

- Trug das TaskAssignment eine `Task-Klasse:`? (fehlend → im TaskResult vermerken; Klassifizierung ist Orchestrator-Pflicht)
- Wurde das eigene Ketten-Glied aus `agent-system/agent-workflow-chains.md` erfüllt?
- Wurde das Folge-Glied bzw. eine begründete Ausnahme im TaskResult vermerkt? (Escape-Hatch-Stufen beachten: operative Glieder per session-status-Begründung, Schutz-Glieder nur mit Mensch-Hinweis)
- `Task-Klasse:`-Echo im TaskResult gesetzt? (optional, zur Verifikation)

### 17. Self-Review

Before finishing, review for:

- correctness
- completeness
- contradictions
- missing sources
- missing approval
- missing handoff
- missing wiki update
- security impact
- privacy impact

## Final Rule

No relevant knowledge should remain only in chat.
