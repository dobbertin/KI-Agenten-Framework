# kiaf-explore (Subagent)

Agent-specific rules live in `AGENTS.md` in this folder; operative Verhaltensdefinition im Profil `.agents/agents/kiaf-explore.md` (Mirror: `.devin/agents/kiaf-explore.md`).

Role: read-only Recherche-Worker — Devin Custom Subagent, vom Orchestrator per `run_subagent` aktiviert. Regeln: `agent-system/subagent-orchestration-policy.md`.

Mailbox: `inbox/` (TaskAssignments, optionaler Weg), `outbox/` (TaskResult Source-Kopien), `archive/`.
