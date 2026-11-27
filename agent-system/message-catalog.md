# Message Catalog

Budget: ≤200 nicht-leere Zeilen (Index/Registry-analog, `agent-system/instruction-budget-policy.md` §Limits). Inhalte ausgelagert aus `agent-system/agent-communication-policy.md` (GCR-2026-11-23-056, B2) — Sektions-Anker-Namen stabil gehalten.

## Zweck

Dieser Katalog enthält die referenzierten Listen und Beispiele der Agentenkommunikation: Agent-Mailboxen (Pfad-Muster), Message-Types (Erläuterungen), Routing-Beispiele und den Task-Lifecycle. Die Was-gilt-Kernregeln stehen in `agent-system/agent-communication-policy.md`; die Prozedur-Details (Mailbox-Lifecycle, Processing Rule, Duplikate, Versionierung, Retry) in `agent-system/message-routing-policy.md`.

## Agent Mailboxes

Each agent has:

- `inbox/` für neue, offene, in-bearbeitung befindliche oder blockierte Nachrichten
- `outbox/` für vom Agenten erzeugte ausgehende Nachrichten
- `archive/` für erledigte, abgebrochene, ersetzte oder verarbeitete Nachrichten

Path pattern (relativ zum Projekt-Repository):

`agent-system/agents/<agent-name>/inbox/` 

`agent-system/agents/<agent-name>/outbox/` 

`agent-system/agents/<agent-name>/archive/` 

## Message Types

Use these message types — die verbindliche Kurz-Liste der Typ-Namen steht in `agent-system/agent-communication-policy.md` §Message Types; hier die Erläuterungen/Details:

- `TaskAssignment` (Auftrag an einen Agenten — kanonisch; `TaskRequest` ist deprecated Alias, nur in historischen Nachrichten/Archiven)
- `DelegationAssignment` (Arbeitspaket-Übergabe Parent→Kind im Self-Spawn-Regime — Ablage in der eigenen Rollen-Inbox des Parents, Flag `delegated-child: true`, Selbst-Archivierung durch das Kind analog GCR-2026-10-25-017; delegierte Kinder sind mailbox-neutral — Ergebnisse erreichen den Hub ausschließlich konsolidiert über das Parent-TaskResult; Regelwerk: `agent-system/subagent-orchestration-policy.md` §Delegierte Spawns / Self-Spawn-Regime)
- `DelegationRequest` (strukturierte Split-/Spawn-Anfrage eines Fachagenten an die Orc-Inbox — Orc prüft und aktiviert das Kind per Subagent-Spawn oder Multi-Chat; Regelwerk: `agent-system/delegation-request-policy.md`, GCR-2026-11-16-044)
- `DelegationResponse` (Orc-Antwort auf einen DelegationRequest — `angenommen` / `abgelehnt` / `geparkt`; Regelwerk: `agent-system/delegation-request-policy.md`)
- `TaskResult` (Ergebnis-Meldung eines Agenten)
- `KnowledgeIngestRequest` 
- `DecisionRequest` 
- `ReviewRequest` 
- `RiskReviewRequest` 
- `SecurityReviewRequest` 
- `DSGVOReviewRequest` 
- `GovernanceReviewRequest`
- `InsightReviewRequest`
- `AgentImprovementRequest`
- `GitHubActionRequest` 
- `Handoff` 
- `Blocked` 

## Routing Examples

Agenten legen Empfehlungen in die **Orchestrator-Inbox**. Der Orchestrator routet an den Ziel-Agenten.

- durable knowledge found -> Orchestrator empfiehlt Knowledge Agent
- rule conflict found -> Orchestrator empfiehlt Governance Agent
- architecture decision needed -> Orchestrator empfiehlt Architect Agent
- plan review needed -> Orchestrator empfiehlt Reviewer Agent
- code review needed -> Orchestrator empfiehlt Code Reviewer Agent
- security issue found -> Orchestrator empfiehlt Security Agent
- privacy issue found -> Orchestrator empfiehlt DSGVO Agent
- Git/GitHub task found -> Orchestrator empfiehlt GitHub Agent
- deployment/task automation issue -> Orchestrator empfiehlt DevOps Agent
- documentation update needed -> Orchestrator empfiehlt Documentation Agent

Use `agent-system/agent-registry.md` to select the correct target agent.

## Task-Lifecycle

Jeder Task durchläuft einen definierten Lifecycle. Der Orchestrator vergibt die Task ID und trackt den Status im `session-status.md`.

| Status | Bedeutung |
|---|---|
| `pending` | Task erkannt, noch nicht zugewiesen |
| `assigned` | Handoff-Prompt generiert, wartet auf Agent-Start |
| `in-progress` | Agent arbeitet am Task |
| `done` | Task abgeschlossen, Akzeptanzkriterien erfüllt |
| `blocked` | Task blockiert — Freigabe, Entscheidung oder Klärung nötig |
| `cancelled` | Task abgebrochen — nicht mehr relevant oder superseded |

Übergänge:

- `pending → assigned`: Orchestrator generiert Handoff-Prompt (Multi-Chat-Fallback) oder — Devin-Default bei Profil-Match — schreibt die Inbox-TaskAssignment und startet den Subagent-Spawn via `run_subagent` (`agent-system/subagent-orchestration-policy.md`)
- `assigned → in-progress`: Agent bestätigt Start (siehe Handoff-Prompt-Template)
- `in-progress → done`: Agent meldet Fertig, Akzeptanzkriterien erfüllt
- `in-progress → blocked`: Agent meldet Blockade
- `any → cancelled`: Orchestrator oder Mensch bricht ab
