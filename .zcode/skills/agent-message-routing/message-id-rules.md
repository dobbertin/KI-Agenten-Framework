# Message ID Rules

## Zweck

Message IDs machen Agentenkommunikation nachvollziehbar.

## Format

Empfohlenes Format (mit Typ-Token, GCR-2026-10-25-017):

`YYYYMMDD-HHMMSS-from-<source-agent>-to-<target-agent>-<msgtype>-<short-topic>`

`<msgtype>` ist der Message-Type als lowercase-Token (`taskassignment`, `taskresult`, `reviewrequest`, `addendum`, …) — er macht die Nachrichtenart im Dateinamen selektierbar (u.a. `.gitignore`-Negationsmuster). Altbestand ohne Typ-Token bleibt gültig.

Beispiel:

`20260517-010000-from-governance-to-knowledge-taskresult-instruction-budget-learning`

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
