# Agent Message: GovernanceReviewRequest GCR-005 + GCR-006

## Metadata

- Message ID: `20261025-204500-from-orchestrator-to-governance-gcr005-006-review`
- Conversation ID: conv-poc-subagent-orchestrierung
- Task ID: T-GOV-005 / T-GOV-006
- Message Type: GovernanceReviewRequest
- Source Agent: Orchestrator
- Target Agent: KI-Governance Agent
- Created: 2026-10-25 20:45
- Priority: high
- Status: done
- Human Approval Required: yes (Mensch-Entscheide nach Review)
- Source Outbox Path: `agent-system/agents/orchestrator/outbox/20261025-204500-from-orchestrator-to-governance-gcr005-006-review.md`
- Target Inbox Path: `agent-system/agents/governance/inbox/20261025-204500-from-orchestrator-to-governance-gcr005-006-review.md`
- Related Message ID: `20261025-203000-from-orchestrator-to-governance-gcr004-verifikations-spawn-review` (kann im selben Review-Durchlauf mitbearbeitet werden)

## Context

Der Mensch hat die Richtung verschärft: **Die Multi-Chat-Systematik soll durch Subagenten ersetzt werden** (Subagent-First statt Hybrid), Subagenten sollen exakt wie Chat-Agenten arbeiten (Mailbox-Parität), und Projekt-Updates sollen über einen Orchestrator-Update-Prompt laufen statt manueller Dateiübertragung.

Daraus zwei neue GCRs:

- **GCR-2026-10-25-005** Subagent-First-Modus + Mailbox-Parität: Default-Wechsel in Devin (`run_subagent` als primärer Aktivierungsweg für profilierte Rollen; Multi-Chat = Fallback für nicht-profilisierte Agenten, Nicht-Devin, Mensch-Dialog-Tasks, Mensch-Wahl). Inbox-First-Ablauf: TaskAssignment in Subagent-Inbox vor Spawn, Spawn-Prompt verweist nur darauf; Orchestrator archiviert nach TaskResult.
- **GCR-2026-10-25-006** Framework-Update-Prompt-Mechanismus: standardisierter Prompt (Template + Manifest + Preservation-/Substitutions-Regeln), den der Mensch im Zielprojekt-Orchestrator-Chat einfügt; erster Pilot: OWS-Update.

## Requested Action

Read-only-Review beider GCRs: jeweils adopt / adapt / reject + verbindliche Bedingungen + Entscheidungs-Briefing für den Menschen.

Besondere Prüfpunkte:

- GCR-005: Konflikt/Kohärenz mit GCR-003-Auflagen (A-1..A-6 bleiben wirksam?), Budget-Grenze orchestrator/AGENTS.md (177/180 — Default-Wechsel muss in Verweis-Form bleiben), Inbox-First gegen Toolset der Subagenten (Archivierung durch Orchestrator — kein move/delete im Toolset), Auswirkung auf QS-Trigger/Workflow-Chains, Profil-Roadmap-Regel.
- GCR-006: Preservation-Vollständigkeit (welche Dateien sind projekt-spezifisch?), Verhältnis zu `docs/framework-sync.md` Copy-Paste-Weg, Governance-Verankerung der Update-Prompt-Erzeugung, Anwendbarkeit auf OWS als Pilot.

Gegenprobe gegen: `subagent-orchestration-policy.md`, Root-AGENTS.md, orchestrator/AGENTS.md, `agent-communication-policy.md`, `docs/framework-sync.md`, `.agents/agents/kiaf-explore.md`, `docs/onboarding-*.md`, `message-template.md`, `handoff-prompt-template.md`.

## Expected Output

TaskResult (GovernanceReviewResponse) an Orchestrator-Inbox: Urteile, Bedingungen, Entscheidungs-Briefings, Findings mit Zeilenbelegen.

## Related Files

- `agent-system/governance-change-requests/GCR-2026-10-25-005-subagent-first-mailbox-paritaet.md`
- `agent-system/governance-change-requests/GCR-2026-10-25-006-framework-update-prompt.md`
- `agent-system/governance-change-requests/GCR-2026-10-25-004-verifikations-spawn-ausnahme-profil.md` (eigenständiger Request 203000 — batchbar)
- `agent-system/subagent-orchestration-policy.md`, `docs/framework-sync.md`

## Open Questions

- GCR-005: Reicht der Fallback-Katalog (nicht-profilisiert / Nicht-Devin / Mensch-Dialog / Mensch-Wahl), oder braucht es weitere Ausnahmen (z.B. Langläufer-Tasks, parallele Chat-Agenten)?
- GCR-006: Soll der Update-Prompt auch den sync-log-Eintrag auf Quell-Seite vorbereiten (Zwei-Seiten-Log)?

## Recommended Next Step

Review aller drei offenen GCRs (004, 005, 006) in einem Governance-Durchlauf, TaskResult an Orchestrator-Inbox.
