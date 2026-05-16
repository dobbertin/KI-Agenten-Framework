# Message ID Rules

## Zweck

Message IDs machen Agentenkommunikation nachvollziehbar.

## Format

Empfohlenes Format:

`YYYYMMDD-HHMMSS-from-<source-agent>-to-<target-agent>-<short-topic>`

Beispiel:

`20260517-010000-from-governance-to-knowledge-instruction-budget-learning`

## Pflichtfelder

Jede Nachricht enthält:

- Message ID
- Conversation ID
- Source Agent
- Target Agent
- Source Outbox Path
- Target Inbox Path
- Related Message ID

## Regeln

- Source-Outbox und Target-Inbox verwenden dieselbe Message ID.
- Antworten erhalten eine neue Message ID.
- Antworten verweisen über Related Message ID auf die ursprüngliche Nachricht.
- Conversation ID verbindet zusammengehörige Nachrichten.
