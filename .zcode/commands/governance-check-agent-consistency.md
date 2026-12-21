---
description: "Prüft, ob Agentenregeln konsistent mit Root-Regeln und Policies sind."
---

# Governance Check Agent Consistency

## Description

Prüft, ob Agentenregeln konsistent mit Root-Regeln und Policies sind.

Invocation:

`/governance-check-agent-consistency`

## Schritte

1. Lies Root `AGENTS.md`.
2. Lies `agent-system/agent-registry.md`.
3. Lies alle vorhandenen `agent-system/agents/*/AGENTS.md`.
4. Prüfe je Agent:
   - Sprache
   - Rolle
   - Preflight-Pflicht
   - Knowledge Preservation
   - Agent Communication
   - Research/Escalation
   - Self-Improvement
   - menschliche Entscheidungshoheit
   - keine Rechteausweitung
5. Dokumentiere Abweichungen.
6. Erstelle Governance Change Requests bei Änderungsbedarf.

## Sicherheit

Keine Agentenregeln direkt ändern.
