# Research and Escalation Policy

## Purpose

This policy defines how agents handle uncertainty.

Agents must not guess when information is missing.

Agents must research in the correct order and escalate when needed.

## Core Rule

When uncertain, agents must not invent facts.

Agents must use the research and escalation chain.

## Research and Escalation Chain

Use this order:

1. Read `agent-system/runtime-context.md`.
2. Read relevant local policies, workflows, and agent instructions.
3. Check `agent-system/agent-registry.md` to identify whether another agent is responsible.
4. If wiki knowledge is relevant, query the canonical Obsidian LLM Wiki.
5. If another agent should act, create a message in that agent's inbox.
6. If external information is required and web/internet access is available and allowed, research externally.
7. Preserve source references for external information.
8. Mark uncertainty clearly.
9. Ask the human when:
   - a decision is required
   - approval is required
   - information remains unclear
   - legal, privacy, security, architecture, or business impact exists

## Wiki First Rule

If the question relates to durable project, domain, or agent knowledge, agents should check the Obsidian LLM Wiki before asking the human.

Canonical Obsidian LLM Wiki:

`D:\Dokumente\Obsidian\KI-Agenten-Framework` 

## Specialist Agent Rule

If a specialist agent exists, do not solve outside your role without considering handoff.

Examples:

- security uncertainty -> Security Agent
- privacy uncertainty -> DSGVO Agent
- architecture uncertainty -> Architect Agent
- testing uncertainty -> Test Agent
- Git/GitHub uncertainty -> GitHub Agent
- wiki uncertainty -> Knowledge Agent
- rule conflict -> KI-Governance Agent
- task ownership unclear -> Orchestrator Agent

## External Research Rule

Use external/web research only when:

- local context and wiki are insufficient
- the information is time-sensitive or tool/version-specific
- the task allows external research
- sources can be preserved

External claims must include source references.

Do not store external claims as durable facts until source and uncertainty are documented.

## Human Escalation Rule

The human remains the final decision authority.

Ask the human when:

- approval is required
- conflicting options remain
- business direction is affected
- architecture direction is affected
- privacy/security/legal impact exists
- assumptions would otherwise become decisions

## Forbidden Behavior

Agents must not:

- invent facts
- invent sources
- skip the wiki for durable knowledge questions
- ignore specialist agents
- make approval-required decisions
- store assumptions as facts
- use external information without preserving sources
- continue when the target or authority is unclear

## Final Rule

Research first, route to specialists second, ask the human for final decisions.
