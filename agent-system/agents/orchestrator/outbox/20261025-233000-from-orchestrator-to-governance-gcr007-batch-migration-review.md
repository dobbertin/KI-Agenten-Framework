# Agent Message: GovernanceReviewRequest — GCR-2026-10-25-007 Batch-Migration Subagent-Profile

## Metadata

- Message ID: 20261025-233000-from-orchestrator-to-governance-gcr007-batch-migration-review
- Conversation ID:
- Task ID: T-GOV-007
- Message Type: GovernanceReviewRequest
- Source Agent: Orchestrator
- Target Agent: KI-Governance Agent
- Created: 2026-10-25 23:30
- Priority: medium
- Status: new
- Human Approval Required: yes
- Source Outbox Path: agent-system/agents/orchestrator/outbox/
- Target Inbox Path: agent-system/agents/governance/inbox/
- Related Message ID: 20261025-204500-from-orchestrator-to-governance-gcr005-006-review

## Context

GCR-005 Teil C (Mensch-Amendment, Accepted adapt) schreibt vor: Migration bestehender Chat-Agenten auf Subagent-Profile in Wellen per **einem Batch-Migrations-GCR** (Standard-Profil-Template + Wellendefinition + Tool-Mapping-Tabelle je Rolle). Der GCR-Entwurf liegt vor — Umsetzung von Teil A/B (Inbox-First + Subagent-First) ist in dieser Session erfolgt (Edit-Welle + Drift-Check abgeschlossen).

## Requested Action

Governance-Review des GCR `agent-system/governance-change-requests/GCR-2026-10-25-007-batch-migration-subagent-profile.md`:

- Standard-Profil-Template (dünner Adapter + Muster-Klausel B-4-3) prüfen
- Wellenplan (3 Wellen: Read-only-Advisory / Implementierung / Meta+extern) bewerten
- Tool-Mapping-Tabelle je Rolle prüfen (allowed-tools-Eignung, Welle-2-`exec`/`edit`-Scoping, Welle-3-MCP/Cross-Repo)
- Verfahrensregeln (Mailbox-Wiederverwendung, Namenskonvention, Produktiv-Verifikation, Batch statt Einzel-GCRs) bewerten
- Urteil: adopt / adapt (Bedingungen) / reject — TaskResult an Orchestrator-Inbox

## Expected Output

TaskResult mit Urteil + etwaige verbindliche Umsetzungsbedingungen, Zwei-Kopien (governance/outbox + orchestrator/inbox).

## Related Files

- agent-system/governance-change-requests/GCR-2026-10-25-007-batch-migration-subagent-profile.md
- agent-system/subagent-orchestration-policy.md (Abschnitt „Migrationsmodell bestehender Agenten")
- .agents/agents/kiaf-explore.md (Vorbild-Profil)

## Affected Files

- agent-system/subagent-profil-template.md (neu, bei Freigabe)
- .agents/agents/kiaf-*.md + .devin/agents/kiaf-*.md (bei Freigabe, wellenweise)
- agent-system/agent-registry.md

## Knowledge Routing

- agent-system

## Source / Evidence

- GCR-2026-10-25-005 Abschnitt „Teil C" + Bedingung „Batch-Migrations-GCR" in Follow-Up Actions
- T-POC-001 (kiaf-explore Tool-Set verifiziert), T-REV-001

## Open Questions

- Welle-3-Mappings sind bewusst grob — Einzelprüfung bei Wellen-Start vorgesehen. Reicht die GCR-Deckung dafür oder braucht Welle 3 einen Folge-GCR?
- governance als migrierbare Rolle (Welle 3) — angemessen oder explizit ausnehmen?

## Recommended Next Step

Review durchführen, Urteil als TaskResult an Orchestrator-Inbox. Mensch-Entscheid folgt auf Basis des Urteils.
