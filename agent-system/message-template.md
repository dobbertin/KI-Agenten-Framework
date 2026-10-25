# Agent Message Template

Use this template for agent-to-agent communication.

## Template

# Agent Message: <short-title>

## Metadata

- Message ID:
- Conversation ID:
- Task ID:
- Message Type:
- Source Agent:
- Target Agent:
- Created:
- Priority: low / medium / high / critical
- Status: new / in-progress / blocked / done / archived / cancelled / superseded
- Human Approval Required: yes / no / unclear
- Live-Ops-Freigabe: (optional; nur TaskAssignments in Projekten mit Ops-Klassen-Policy — z.B. `Klasse A`, `A+`; leer/none = keine Live-Ops delegiert)
- Source Outbox Path:
- Target Inbox Path:
- Related Message ID:

## Context

Briefly explain why this message exists.

## Requested Action

Describe exactly what the target agent should do.

## Expected Output

Describe the expected result.

## Ergebnis / Findings (optional)

Optionaler Abschnitt für Ergebnis-Meldungen (z.B. `TaskResult`): Findings, Belege, Abweichungen — mit Datei-/Zeilen-Referenzen wo möglich.

## Related Files

- 

## Affected Files

Dateien die voraussichtlich geändert werden (für Konfliktprüfung bei parallelen Agenten):

-

## Knowledge Routing

If this message involves durable knowledge, suggest one:

- project-wiki
- domain-wiki
- agent-knowledge-wiki
- agent-system
- not applicable
- unclear

## Source / Evidence

List sources, references, logs, files, or observations.

## Assumptions

- 

## Open Questions

- 

## Risks

- 

## Recommended Next Step

State the next concrete step.
