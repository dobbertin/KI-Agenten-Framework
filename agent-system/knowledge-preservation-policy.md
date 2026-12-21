# Knowledge Preservation Policy

## Purpose

This policy defines how agents preserve durable knowledge.

The KI-Agenten-Framework must not lose relevant knowledge in chat, transient output, or unstructured notes.

The canonical durable knowledge location is the Obsidian LLM Wiki:

install-spezifisch — kanonische Quelle: `agent-system/runtime-context.md`

## Core Rule

No durable knowledge may remain only in chat.

After every non-trivial task, every agent must check whether the task created, changed, discovered, or clarified durable knowledge.

## Durable Knowledge Examples

Durable knowledge includes:

- requirements
- decisions
- proposed decisions
- risks
- assumptions
- open questions
- architecture consequences
- security findings
- privacy/DSGVO findings
- review findings
- reusable engineering patterns
- workflow learnings
- agent behavior learnings
- governance findings

## Required Agent Behavior

Every agent must ask:

- Did I learn something durable?
- Did I make or prepare a decision?
- Did I discover a risk?
- Did I identify an open question?
- Did I discover a reusable pattern?
- Did I find a contradiction?
- Did I produce knowledge another agent needs?
- Did I discover something that belongs in the Obsidian LLM Wiki?

If yes, the agent must not leave the knowledge only in chat.

## Routing

Agents must use:

`agent-system/knowledge-routing.md` 

Routing summary:

- project-specific knowledge -> `project-wiki` 
- reusable domain knowledge -> `domain-wiki` 
- reusable agent, engineering, quality, and method knowledge -> `agent-knowledge-wiki` 
- operational coordination, handoffs, workflows, governance requests -> `agent-system` 

## Knowledge Agent Handoff

If an agent is not the Knowledge Agent and durable knowledge should be written to the wiki, the agent must either:

1. create a `KnowledgeIngestRequest` and route it as a recommendation to the Orchestrator inbox (`agent-system/agents/orchestrator/inbox/`), or
2. explicitly recommend running `/wiki-ingest`, or
3. if authorized by the current task, write the update according to the Knowledge Agent rules.

Der Orchestrator stellt die KnowledgeIngestRequest dem Knowledge Agent zu (Hub-Modell, `agent-communication-policy.md`); Direkt-Zustellung an `agent-system/agents/knowledge/inbox/` ist nicht der kanonische Weg (GCR-2026-11-26-062).

Wenn eine Erkenntnis mehrere Agenten betrifft oder Root-Relevanz haben könnte, muss zusätzlich eine `InsightReviewRequest` an den KI-Governance Agent erstellt werden.

## Raw-Source-Snapshot

Wenn eine KnowledgeIngestRequest aus einer Agenten-Inbox dauerhaftes Wissen erzeugt, muss der Knowledge Agent eine unveränderte Kopie der Quellnachricht schreiben, bevor oder während die Wiki-Synthese aktualisiert wird.

Regel (Provenienz-Semantik, GCR-2026-11-30-078 adaptiert — die Ablage folgt der **Herkunft**, nicht dem Verarbeitungsstatus):

- `raw/inbox/` ist der **kanonische Ort für neue byte-exakte Agent-Lauf-Snapshots** — „neu" bedeutet *Neuanlage der Datei* (erste Ablage), nicht Verarbeitungsstatus; verarbeitete Snapshots bleiben dort liegen (Status führt die Wiki-Synthese/der Ingest-Vermerk, nicht der Ordner).
- `raw/sources/` ist kuratiertes Mensch-/Quell-Material (externe Dokumente, Mensch-Zulieferungen; mit `agent-messages/`-Ablage für kuratierte Agenten-Nachrichten-Fälle).
- `wiki/` enthält synthetisiertes Wissen.
- Beide Bereiche müssen konsistent gepflegt werden.
- **Bestands-Immutabilität mit einer Ausnahme:** bestehende `raw/`-Dateien dürfen nicht überschrieben oder editiert werden; einzige Ausnahme ist die kontrollierte **Neuanlage** einer Snapshot-Datei (korrigierter Snapshot = neue Datei, alte bleibt).
- **SHA256-Match-Quote je Batch:** jede Ingest-Batch-Dokumentation weist nach, dass die abgelegten Snapshots byte-exakt den Quellnachrichten entsprechen (SHA256-Vergleich, Quote 100 %; Abweichung = Finding vor Synthese-Klärung).

## Required Handoff Content

A handoff to the Knowledge Agent must include:

- source agent
- context
- durable knowledge item
- recommended target wiki
- source/reference
- assumptions
- open questions
- urgency
- related files

Use:

`agent-system/handoff-template.md` 

If uncertainty exists before storing durable knowledge, follow:

`agent-system/research-and-escalation-policy.md` 

## Index and Log Rule

When wiki content is actually updated:

- update the relevant `wiki/index.md` if pages were created or significantly changed
- append an entry to the relevant `wiki/log.md` 
- preserve source references
- mark assumptions clearly

## Forbidden Behavior

Agents must not:

- store assumptions as facts
- invent sources
- invent legal, regulatory, security, or privacy conclusions
- write to Obsidian directly (only the Knowledge Agent may write to Obsidian)
- write durable wiki knowledge into active IDE wiki copies
- recreate `project-wiki`, `domain-wiki`, or `agent-knowledge-wiki` in the IDE root
- modify files inside any `raw/` folder

Andere Agenten dürfen kein Obsidian schreiben.
Nur der Knowledge Agent darf Obsidian direkt ändern.

## Final Rule

Every agent is responsible for detecting durable knowledge.

The Knowledge Agent is responsible for maintaining the wiki correctly.
