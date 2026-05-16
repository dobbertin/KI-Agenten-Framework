---
name: agent-message-routing
description: Unterstützt das vollständige Agenten-Messaging mit Source-Outbox, Target-Inbox, Message ID, Inbox-Verarbeitung, Archive und Backfill.
---

# Agent Message Routing Skill

## Zweck

Nutze diesen Skill, wenn ein anderer Agent handeln, prüfen, entscheiden oder Wissen übernehmen soll.

Dieser Skill unterstützt das vollständige Delivery Model:

- Source-Outbox
- Target-Inbox
- Message ID
- Inbox-Verarbeitung
- Archive
- Backfill bei fehlenden Outbox-Spuren

## Unterstützende Ressourcen

- `delivery-model.md` — Verbindliches Zustellmodell
- `message-id-rules.md` — Regeln für Message ID und Conversation ID
- `backfill-outbox-procedure.md` — Reparatur fehlender Outbox-Spuren
- `message-routing-checklist.md` — Prüfliste für Senden und Verarbeiten

## Schritte

1. Lies `agent-system/agent-registry.md`.
2. Lies `agent-system/agent-communication-policy.md`.
3. Lies `agent-system/message-template.md`.
4. Lies `delivery-model.md`.
5. Lies `message-id-rules.md`.
6. Bestimme Zielagent:
   - Knowledge Agent
   - KI-Governance Agent
   - GitHub Agent
   - Orchestrator Agent
   - Fachagent
7. Erzeuge eine Message ID.
8. Erstelle eine strukturierte Nachricht in der Source-Outbox:

   `agent-system/agents/<source-agent>/outbox/`

9. Erstelle eine Zustellkopie in der Target-Inbox:

   `agent-system/agents/<target-agent>/inbox/`

10. Beide Dateien enthalten dieselbe Message ID.
11. Dokumentiere Kontext, erwartete Aktion, Freigabebedarf und offene Fragen.
12. Prüfe mit `message-routing-checklist.md`.

## Ergebnis

Gib aus:

- Zielagent
- Nachrichtentyp
- Message ID
- Source-Outbox-Pfad
- Target-Inbox-Pfad
- offene Fragen
