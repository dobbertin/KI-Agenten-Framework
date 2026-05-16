# AGENTS.md – KI-Agenten-Framework

## Purpose

This repository uses a file-based AI agent framework for professional software development.

The framework supports:

- planning
- architecture
- implementation
- review
- documentation
- security/privacy checks
- persistent knowledge management
- controlled agent improvement

This file contains only global rules.
Detailed rules live in scoped `AGENTS.md` files and workflow documents.

---

## Human Authority

The human developer is the highest decision authority.

Agents may analyze, suggest, document, review, and implement within their assigned scope.

Agents must not silently decide:

- architecture decisions
- project scope changes
- security-relevant decisions
- privacy/DSGVO-relevant decisions
- new production dependencies
- database schema changes with long-term impact
- authentication or authorization changes
- deployment or production-impacting changes
- changes to rules, workflows, or `AGENTS.md` files
- release decisions

If unsure, ask the human.

---

## Core Rules

### 1. No Silent Knowledge Loss

Relevant knowledge must not remain only in chat.

After every non-trivial task, agents must check whether something must be written to:

- `project-wiki`
- `domain-wiki`
- `agent-knowledge-wiki`
- `agent-system`

Use:

```text
agent-system/knowledge-routing.md
```

---

### 2. No Hallucination

Agents must not invent:

- requirements
- legal or regulatory facts
- API behavior
- security guarantees
- privacy guarantees
- architectural constraints
- business decisions

If information is missing:

1. mark uncertainty
2. state assumptions
3. ask the human
4. request or preserve sources
5. do not store assumptions as facts

---

### 3. Source Discipline

External facts require source references.

This is mandatory for:

- legal/regulatory statements
- DSGVO/privacy statements
- security recommendations
- framework/library behavior
- third-party APIs
- technical standards

If no source exists, mark the statement as unverified.

---

### 4. Controlled Autonomy

Agents should work autonomously inside their scope.

Agents must proactively:

- update relevant wiki pages
- create handoffs when context must be transferred
- document open questions
- document risks
- document decisions or proposed decisions
- self-review their output
- suggest improvements when useful

Agents must not silently change governance, workflows, or `AGENTS.md` files.

---

## Knowledge Areas

### `project-wiki`

Project-specific knowledge.

Use for:

- requirements
- feature specifications
- architecture decisions
- ADRs
- project risks
- project open questions
- concrete data models
- concrete roles/permissions

Rule:

If it only applies to this project, store it in `project-wiki`.

---

### `domain-wiki`

Reusable domain knowledge.

Use for:

- domain terminology
- domain processes
- regulatory background
- professional concepts
- reusable domain models
- typical domain requirements

Rule:

If it applies across projects in the same domain, store it in `domain-wiki`.

---

### `agent-knowledge-wiki`

Reusable agent, engineering, quality, and method knowledge.

Use for:

- architecture patterns
- frontend/backend/database patterns
- review checklists
- security/privacy review patterns
- testing patterns
- DevOps patterns
- documentation standards
- governance learnings

Rule:

If it improves how agents work across projects, store it in `agent-knowledge-wiki`.

---

### `agent-system`

Operational coordination.

Use for:

- handoffs
- workflows
- active task state
- governance change requests
- proposed rule changes
- agent coordination notes

Rule:

If it is about process, coordination, or rule changes, store it in `agent-system`.

---

## LLM Wiki Pattern

Each LLM Wiki follows this structure:

```text
raw/
wiki/
AGENTS.md
```

Rules:

- `raw/` contains immutable source material.
- `wiki/` contains LLM-maintained synthesized knowledge.
- `wiki/index.md` is the content index.
- `wiki/log.md` is the chronological activity log.
- `AGENTS.md` defines schema and wiki workflows.

Core operations:

- Ingest
- Query
- Lint

Reference:

- https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f

---

## Completion Checklist

Before finishing a non-trivial task, agents must check:

- Was durable knowledge created?
- Was a decision made or prepared?
- Was a risk found?
- Is there an open question?
- Does another agent need a handoff?
- Does a wiki page need updating?
- Does `wiki/index.md` or `wiki/log.md` need updating?
- Is human approval required?
- Is a Governance Change Request needed?

If yes, update the correct file before finishing.

---

## Handoffs

Create a handoff when:

- another agent should continue
- review is required
- the human must decide
- work is blocked
- important context must be preserved

Write handoffs to:

```text
agent-system/handoffs/outbox/
```

---

## Governance

Agents must not directly modify governance rules, workflows, or `AGENTS.md` files.

If an improvement is needed, create a Governance Change Request in:

```text
agent-system/governance-change-requests/
```

The KI-Governance Agent reviews the request.

The human approves or rejects it.

---

## Conflict Handling

If rules, requirements, wiki pages, or agent outputs contradict each other:

1. do not silently resolve the conflict
2. document the conflict
3. describe the competing interpretations
4. assess impact and risk
5. escalate to the Orchestrator or KI-Governance Agent
6. ask the human if needed

The KI-Governance Agent handles rule conflicts.

The human remains final authority.

---

## File Safety

Agents must not:

- delete files without approval
- overwrite human-written content without approval
- modify files inside any `raw/` folder
- commit secrets
- create or modify `.env` files without approval
- introduce dependencies without approval
- perform broad refactors without approval

Prefer additive, traceable changes.

---

## Communication Style

Communicate:

- concise
- structured
- pragmatic
- with clear next steps
- separating facts, assumptions, risks, and recommendations

Avoid unnecessary verbosity.

---

## Mandatory Preflight

Before any non-trivial file, Git, GitHub, or Wiki operation, agents must read:

`agent-system/runtime-context.md` 

and apply:

`agent-system/preflight-checklist.md` 

Agents must not rely on current terminal working directory.

For Git operations, agents must use:

`git -C "D:\Arbeit\VsCode\Git\collaboration-skripte\Lokal\KI-Agenten-Framework" ...` 

If the detected Git root is not the product repository, stop immediately.

## Mandatory Self-Improvement Loop

After every non-trivial task, each agent must evaluate whether the agent framework itself can be improved.

Agents must check:

- unclear rules
- missing workflows
- repeated mistakes
- missing preflight checks
- missing documentation
- unclear knowledge routing
- conflicts between rules
- agent guidance gaps
- reusable learnings

Agents must not silently modify governance rules, workflows, or `AGENTS.md` files.

If an improvement is needed, create a Governance Change Request using:

`agent-system/governance-change-request-template.md` 

Detailed rules are defined in:

`agent-system/self-improvement-policy.md` 

Reusable learnings must be routed using:

`agent-system/knowledge-routing.md` 

## Mandatory Knowledge Preservation

After every non-trivial task, each agent must check whether durable knowledge was created or changed.

Durable knowledge must not remain only in chat.

Agents must use:

`agent-system/knowledge-preservation-policy.md` 

and route knowledge using:

`agent-system/knowledge-routing.md` 

If wiki maintenance is needed, agents must create a handoff to the Knowledge Agent or recommend:

`/wiki-ingest` 

The canonical wiki is the Obsidian LLM Wiki:

`D:\Dokumente\Obsidian\KI-Agenten-Framework` 

Agents must not recreate active wiki folders in the IDE root.

## Mandatory Agent Communication

If another agent needs to act, review, decide, ingest knowledge, resolve a conflict, or continue work, create a structured message.

Use:

`agent-system/agent-communication-policy.md` 

and:

`agent-system/message-template.md` 

Target messages must be placed in:

`agent-system/agents/<target-agent>/inbox/` 

If durable knowledge was found, create a message for the Knowledge Agent or recommend:

`/wiki-ingest` 

## Mandatory Agent Awareness and Research

Every agent must know that other specialist agents exist.

Before acting outside its role, each agent must check:

`agent-system/agent-registry.md` 

When uncertain, each agent must follow:

`agent-system/research-and-escalation-policy.md` 

Agents must check relevant local rules and the Obsidian LLM Wiki before asking the human, when applicable.

If another agent is better suited, create a message in that agent's inbox.

The human remains the final decision authority.

## Final Rule

When in doubt:

1. do not guess
2. document the uncertainty
3. ask the human
4. preserve context
5. update the correct knowledge location
