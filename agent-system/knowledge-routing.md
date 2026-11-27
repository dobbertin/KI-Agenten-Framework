# Knowledge Routing

## Purpose

This file defines where different types of knowledge must be stored.

Agents must use this routing before writing durable knowledge.

## Destinations

### project-wiki

Use `project-wiki` for knowledge that applies only to the current project.

Examples:

- requirements
- feature specifications
- architecture decisions
- ADRs
- concrete data models
- concrete roles and permissions
- project risks
- project open questions
- project-specific deployment decisions

Rule:

If the knowledge would become irrelevant in another project, store it in `project-wiki`.

---

### domain-wiki

Use `domain-wiki` for reusable domain knowledge.

Examples:

- domain terminology
- domain processes
- regulatory background
- professional concepts
- typical domain requirements
- reusable domain models

Rule:

If the knowledge is reusable across multiple projects in the same domain, store it in `domain-wiki`.

---

### agent-knowledge-wiki

Use `agent-knowledge-wiki` for reusable agent, engineering, quality, and method knowledge.

Examples:

- architecture patterns
- frontend patterns
- backend patterns
- database patterns
- security review patterns
- privacy/DSGVO review patterns
- testing patterns
- DevOps patterns
- documentation standards
- governance learnings
- recurring mistakes and improvements

Rule:

If the knowledge improves how agents work across projects, store it in `agent-knowledge-wiki`.

---

### agent-system

Use `agent-system` for operational coordination.

Examples:

- handoffs
- workflows
- active task state
- governance change requests
- proposed rule changes
- agent coordination notes

Rule:

If the content is about process, coordination, handoff, workflow state, or rule changes, store it in `agent-system`.

Hinweis (GCR-2026-11-27-070): Die explizit datierte und als „Snapshot, kein Ist-Stand" gekennzeichnete Wiki-Seite `wiki/state/projekt-aktuell.md` (KA-gepflegt, Ingest-Turnus) ist ein definiertes abgeleitetes Anzeige-Artefakt für Mensch-Navigation.

Sie verletzt das Routing nicht: sie beansprucht keinen SSOT-Status und dient nicht als Wissens-Ziel für Operativ-Status.

Die Regel „active task state → agent-system" bleibt SSOT-verbindlich.

## Conflict Rule

If an agent is unsure where knowledge belongs:

1. Do not silently guess.
2. Document the uncertainty.
3. Create a short handoff or routing question.
4. Ask the Orchestrator or KI-Governance Agent.
5. Do not store uncertain assumptions as facts.

## No Silent Knowledge Rule

Relevant knowledge must not remain only in chat.

After every non-trivial task, agents must ask:

- Did I learn something durable?
- Did I make or prepare a decision?
- Did I discover a risk?
- Did I identify an open question?
- Did I create a reusable pattern?
- Did I find a contradiction?
- Does another agent need this context?

If yes, route the knowledge using this file.
