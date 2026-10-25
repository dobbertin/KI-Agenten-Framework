# Self-Improvement Policy

## Purpose

This policy defines how agents may improve the KI-Agenten-Framework safely.

The framework is designed to be self-improving, but only through controlled governance.

Agents must never silently modify their own rules, global rules, workflows, or `AGENTS.md` files.

## Core Rule

Agents may detect improvement opportunities.

Agents must not apply governance or rule changes directly.

Instead, agents must create a Governance Change Request.

## Mandatory Self-Improvement Check

After every non-trivial task, each agent must check:

- Did the task reveal an unclear rule?
- Did the task reveal a missing workflow?
- Did the task reveal a repeated mistake?
- Did the task reveal a missing preflight check?
- Did the task reveal missing documentation?
- Did the task reveal unclear knowledge routing?
- Did the task reveal a conflict between rules?
- Did the task reveal that another agent needs updated guidance?
- Did the task reveal a reusable learning for future projects?

If yes, the agent must document the finding.

## Required Action

If an improvement affects rules, workflows, `AGENTS.md`, approval policy, preflight, or agent behavior, the agent must:

1. **Klassifizieren**: Projekt-Verbesserung oder Framework-Beobachtung?
2. **GCR erstellen** using `agent-system/governance-change-request-template.md`
3. Entsprechend klassifizieren:
   - **Projekt-Verbesserung**: GCR an Governance Agent (zur Review + Einpflegung im Projekt)
   - **Framework-Beobachtung**: Notiz in `99_FrameworkVerbesserungen/` ablegen + Orchestrator informieren

### Klassifizierung: Projekt vs Framework

| Kriterium | Projekt-Verbesserung | Framework-Beobachtung |
|---|---|---|
| Trifft nur dieses Projekt zu? | ✅ | ❌ |
| Sind projektspezifische Pfade/Abhängigkeiten betroffen? | ✅ | ❌ |
| Wäre die Verbesserung in anderen Projekten auch nützlich? | ❌ | ✅ |
| Sind Policies, Workflows, Skills oder AGENTS.md-Struktur betroffen? | ❌ | ✅ |
| Ist der Self-Improvement-Check "reusable learning for future projects" zutreffend? | ❌ | ✅ |

Bei Unklarheit: als Framework-Beobachtung einstufen — wird später im Quell-Framework bewertet.

### Fall A: Projekt-Verbesserung

```
Agent erkennt Verbesserung → GCR an Governance Agent
    ↓
Governance Agent bewertet: real? belegt? Risiko?
  → prüft alle Agenten auf Widersprüche
  → klassifiziert: projekt-spezifisch
    ↓
Mensch freigt ab
    ↓
Governance Agent pflegt Verbesserung im Projekt ein
    ↓
Feedback-Loop: Governance Agent informiert Agent
```

Kein Sync, kein `99_FrameworkVerbesserungen/`.

### Fall B: Framework-Beobachtung

```
Agent erkennt Lücke (fehlende Leitplanke, Skill, Workflow, etc.)
    ↓
GCR an Governance Agent
    ↓
Governance Agent bewertet: real? belegt? Risiko?
  → klassifiziert: framework-relevant
    ↓
Mensch freigt ab
    ↓
Governance Agent setzt Verbesserung IM PROJEKT um
  (damit das Projekt weiterlaufen kann)
    ↓
Governance Agent dokumentiert:
  - Was wurde umgesetzt?
  - Warum wurde es umgesetzt?
  - Was ist das Ziel der Verbesserung?
  - Wie wurde es im Projekt gelöst?
    ↓
Dokumentation in 99_FrameworkVerbesserungen/framework-observations/ ablegen
    ↓
Orchestrator informieren: "Framework-Beobachtung umgesetzt + dokumentiert: <titel>"
  → Orchestrator erwähnt im Abschlussbericht
```

Die Bewertung im Quell-Framework findet erst nach Projektabschluss statt:

```
Projekt abgeschlossen
    ↓
Mensch nimmt Dokumentationen aus 99_FrameworkVerbesserungen/
    ↓
Mensch geht ins Quell-Framework
    ↓
Mensch präsentiert Dokumentationen im Kontext des allgemeinen Frameworks
    ↓
Quell-Framework: Governance Agent bewertet im Framework-Kontext
  → Ist die Lösung generalisierbar?
  → Passt sie ins allgemeine Framework?
  → Gibt es Konflikte mit bestehenden Regeln?
    ↓
Mensch freigt ab
    ↓
Governance Agent wendet Änderung im Quell-Framework an
```

### Orchestrator-Informationspflicht

Bei Framework-Beobachtungen sendet der Agent eine Notiz an die Orchestrator-Inbox: "Framework-Beobachtung umgesetzt + dokumentiert: <kurz-titel>." Der Orchestrator erwähnt alle gesammelten Beobachtungen im Abschlussbericht. Der Orchestrator routet nicht — er informiert nur den Menschen.

## Knowledge Routing

Reusable learnings must be routed according to:

`agent-system/knowledge-routing.md` 

Typical routing:

- project-specific learning -> `project-wiki` 
- reusable domain learning -> `domain-wiki` 
- reusable agent/method/engineering learning -> `agent-knowledge-wiki` 
- operational rule or workflow proposal -> `agent-system` 

## Governance Gate

The KI-Governance Agent reviews Governance Change Requests **für beide Fälle**.

Bei jeder Verbesserung klassifiziert der Governance Agent:
- **Projekt-spezifisch**: nur in diesem Projekt relevant → im Projekt umsetzen nach Freigabe
- **Framework-relevant**: auch für andere Projekte relevant → im Projekt umsetzen nach Freigabe + Dokumentation in `99_FrameworkVerbesserungen/` für späteren Sync

`agent-system/agents/governance/inbox/`

Der KI-Governance Agent bewertet:
- Realität und Belegung des Problems
- Widersprüche zu anderen Agenten-Regeln
- Risiko bei Änderung und Nicht-Änderung
- Projekt-spezifisch oder framework-relevant

The human remains the final decision authority.

Only after approval may rules, workflows, or `AGENTS.md` files be changed.

## Definition: Vorbereitung vs. Umsetzung

**Vorbereitung** (vor Freigabe erlaubt):
- GCR-Dokument erstellen
- Vorschlag ausarbeiten (Problem, Lösung, Begründung, Risiken)
- Betroffene Dateien/Agenten identifizieren
- Risiken bewerten
- Empfehlung formulieren

**Umsetzung** (nur nach menschlicher Freigabe erlaubt):
- Dateien erstellen oder ändern
- AGENTS.md-Dateien erstellen oder ändern
- Registry aktualisieren
- Workflows ändern
- Policies ändern
- Mailbox-Ordner anlegen
- Jegliche Schreibaktion, die den Projektzustand verändert

**Regel**: Wenn im GCR "Human Approval Required: Yes" und "Status: Proposed" steht, ist nur Vorbereitung erlaubt. Umsetzung erfordert "Status: Accepted" durch menschliche Freigabe.

## Feedback-Loop

Nach Bewertung eines GCRs informiert der Governance Agent den ursprünglichen Agenten über die Entscheidung (angenommen / abgelehnt / verschoben). Dies geht über die Orchestrator-Inbox (operativ) oder direkt an die Agent-Inbox (im Quell-Framework). So erfährt der Agent, ob sein Vorschlag wirksam wurde.

## Projekt-Modus: 99_FrameworkVerbesserungen/

Im Projekt-Einsatz sammelt der Governance Agent Dokumentationen über framework-relevante Verbesserungen in `99_FrameworkVerbesserungen/framework-observations/`. Diese werden im Projekt bereits umgesetzt — die Dokumentation ist für den späteren Sync ins Quell-Framework. Der Mensch nimmt sie nach Projektabschluss ins Quell-Framework mit. Details: `docs/framework-sync.md`.

## Forbidden Behavior

Agents must not:

- silently change global rules
- silently change their own `AGENTS.md` 
- silently change another agent's `AGENTS.md` 
- silently change workflows
- silently grant themselves additional permissions
- turn a single unverified observation into a global rule
- store assumptions as facts
- bypass human approval

## Final Rule

Self-improvement is mandatory, but self-modification is forbidden without governance and human approval.
