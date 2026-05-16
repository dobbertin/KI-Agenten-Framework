# Architektur des KI-Agenten-Frameworks

## Zielbild

Das KI-Agenten-Framework ist ein dateibasiertes Framework für KI-gestützte Softwareentwicklung.

Es soll wiederverwendbar, nachvollziehbar und kompatibel mit agentischen Coding-Umgebungen wie Windsurf/Cascade und ähnlichen Systemen sein.

## Trennung von Wissen und Produkt

Das System trennt zwei Bereiche:

### 1. Obsidian LLM-Wiki

Pfad:

`D:\Dokumente\Obsidian\KI-Agenten-Framework`

Rolle:

- Wissensquelle
- Kontextspeicher
- Entscheidungsdokumentation
- LLM-Wiki nach Karpathy-Pattern
- Entwicklungswissen des Frameworks

### 2. IDE Framework-Repository

Pfad:

`D:\Arbeit\VsCode\Git\collaboration-skripte\Lokal\KI-Agenten-Framework`

Rolle:

- produktisierbares Framework
- wiederverwendbare Agentenstruktur
- Workflows
- Templates
- Prompts
- Scripts
- Dokumentation

## LLM-Wiki-Pattern

Das Obsidian-Wiki folgt dem Muster:

- `raw/`
- `wiki/`
- `AGENTS.md`
- `wiki/index.md`
- `wiki/log.md`

Die Kernoperationen sind:

- Ingest
- Query
- Lint

## IDE-Struktur

Das IDE-Repository soll keine aktiven Kopien der Wiki-Ordner enthalten.

Erlaubte aktive Hauptbereiche sind:

- `AGENTS.md`
- `agent-system/`
- `workflows/`
- `templates/`
- `prompts/`
- `scripts/`
- `docs/`
- `README.md`

## Agent-System

Das `agent-system/` enthält operative Framework-Artefakte:

- Agentenrollen
- Governance-Dateien
- Approval Policy
- Completion Checklist
- Handoff-Templates
- Governance Change Request Templates
- später agentenspezifische `AGENTS.md`

## Agent Registry und Research/Escalation

Agents must know which other agents exist. The `agent-system/agent-registry.md` defines all agents, their responsibilities, and mailboxes.

When uncertain, agents follow the research and escalation chain defined in `agent-system/research-and-escalation-policy.md`:

1. local rules and policies
2. Obsidian LLM Wiki
3. specialist agent via inbox message
4. external research if allowed
5. human as final decision authority

## Runtime Context und Preflight

Agents must use `agent-system/runtime-context.md` and `agent-system/preflight-checklist.md` before any state-changing operation.

This prevents agents from working in the wrong directory, wrong repository, or wrong wiki.

## Controlled Self-Improvement

All agents follow mandatory controlled self-improvement. After every non-trivial task, agents evaluate whether the framework itself can be improved.

Agents must not silently modify governance rules, workflows, or `AGENTS.md` files. Improvements must go through a Governance Change Request.

Details are defined in `agent-system/self-improvement-policy.md`.

## Mandatory Knowledge Preservation

All agents must check after every non-trivial task whether durable knowledge was created, discovered, or changed.

No durable knowledge may remain only in chat.

Agents must use `agent-system/knowledge-preservation-policy.md` and `agent-system/knowledge-routing.md` to route knowledge to the Obsidian LLM Wiki or create a handoff to the Knowledge Agent.

The canonical wiki is `D:\Dokumente\Obsidian\KI-Agenten-Framework`.

## Agent Communication

Agents communicate through file-based mailbox folders.

Each agent has:

- `inbox/` for incoming tasks or requests
- `outbox/` for outgoing messages
- `archive/` for processed messages

Path pattern: `agent-system/agents/<agent-name>/<mailbox>/`

When an agent discovers that another agent must act, review, decide, ingest knowledge, resolve a conflict, or continue work, it must create a structured message for the target agent using `agent-system/message-template.md`.

If durable knowledge was found, the source agent must create a `KnowledgeIngestRequest` for the Knowledge Agent or recommend `/wiki-ingest`.

## Entscheidungsregel

Wenn unklar ist, ob eine Information in das Wiki oder in das Produktrepository gehört:

- dauerhaftes Wissen, Entscheidungen, Quellen und Kontext gehören nach Obsidian
- wiederverwendbare Produktartefakte gehören in die IDE
- bei Unsicherheit muss der Orchestrator oder KI-Governance-Agent gefragt werden
