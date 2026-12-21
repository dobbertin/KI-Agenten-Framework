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

install-spezifisch — kanonische Quelle: `agent-system/runtime-context.md`

**Wiki-Lese-Regime (GCR-2026-11-26-062):** Lese-Zugriff auf das kanonische Wiki (Pfad in `agent-system/runtime-context.md`) ist **allen Agenten erlaubt** (Chat-Agenten und `kiaf-`-Subagenten — `read`-Tool außerhalb Repo-Root verifiziert, Befund T-GOV-084) und bei durable-knowledge-/Entscheidungs-Fragen **Pflicht vor Mensch-Frage** (Wiki First).

Schreiben bleibt KA-exklusiv (`agent-system/obsidian-write-policy.md`).

**Vorgehen Selbst-Query:** `wiki/index.md` lesen → relevante Seiten identifizieren → lesen → Belege im TaskResult §Source/Evidence zitieren; bei „kein Treffer" dies ausdrücklich vermerken (kein Blindflug-Query).

Stellvertreter-Query via Knowledge Agent bleibt der Weg, wenn die eigene Lektüre nicht reicht.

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

## Fehlversuch-Recherche-Gate

After **3 failed solution attempts** on the same problem, structured web research is **mandatory** before starting a 4th attempt.

- "Attempt" = an independent solution approach with verify evidence. **Modified variants of the same approach at the same sub-goal count fully** (a tweaked parameter/variant is a new attempt, not a free retry) — only typo fixes, transient failures (timeout/network), and identical repetitions without any change do not count (GCR-2026-12-02-084, adaptiert).
- **Pflicht-Stopp:** after the counter reaches 3, a 4th attempt on an unchanged knowledge base is forbidden — first the mandatory research step (below), then escalation; new information (research outcome, new evidence) is what legitimizes a further attempt.
- **Verbindliche Gate-Reihenfolge:** (1) lokales Wissen + Wiki First (`§Wiki First Rule`), (2) externe Recherche (`§External Research Rule`), (3) erst danach Ops-/Spezial-Pfade (in Projekten mit instanziierten Ops-Policies: `blocked` → Orchestrator spawnt passenden Recherche-/Ops-Weg).
- Counter scope: **per problem** — attempts count against the same root cause/symptom; splitting the error into sub-issues does not reset the counter (OQ-2/E-031-4, GCR-2026-10-27-031).
- Fixed norm: 3 attempts; override only via explicit declaration in the TaskAssignment (OQ-1).
- Distinction (M-031-3): a "solution attempt" (intra-task diagnose/fix iteration with verify evidence) is not the orchestrator task retry (`agent-system/message-routing-policy.md` §Retry- und Recovery-Verfahren — max. 2 total attempts → `blocked`). Both regimes apply in parallel on different levels; this gate does not replace the task-retry regime.
- Minimum research scope: upstream/vendor documentation of the affected component **in the deployed version** + relevant issue trackers/changelogs; document sources (URL + retrieval date) — the §External Research Rule stays in force (source duty, no facts without evidence).
- Counter evidence: list the attempts in the TaskResult (approach → result), plus the research outcome and what it changed.
- Relation to the escalation chain: the gate complements it — if the problem remains unsolved after research, the chain continues (specialist agent → human). No endless loop.
- Gate exit (M-031-4): if web research is technically impossible (no `web_search`) or not available/allowed (condition of §External Research Rule), then: TaskResult with research need to the orchestrator or `blocked` + human — no 4th attempt on an unchanged knowledge base.
- Scope: all agents with implementation/diagnosis tasks.

## Human Escalation Rule

The human remains the final decision authority.

Ask the human when:

- approval is required
- conflicting options remain
- business direction is affected
- architecture direction is affected
- privacy/security/legal impact exists
- assumptions would otherwise become decisions

Entscheidungs-Klassifizierung: die Schwelle „a decision is required" ist in `agent-system/decision-classification-policy.md` spezifiziert — D-LOW ist dokumentiert autonom, ≥ D-MED erfordert den Menschen; diese Rule bleibt unverändert maßgeblich.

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
- repeat the same solution approach beyond the failure-attempt gate (§Fehlversuch-Recherche-Gate) without new information

## Final Rule

Research first, route to specialists second, ask the human for final decisions.
