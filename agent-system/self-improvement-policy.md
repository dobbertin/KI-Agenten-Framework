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

1. **Klassifizieren**: Projekt-Verbesserung oder Framework-Verbesserung?
2. **GCR erstellen** using `agent-system/governance-change-request-template.md`
3. **GCR an Governance Agent** senden (zur Review)
4. Bei Framework-Verbesserung: **Orchestrator informieren** (damit er dem Menschen Bescheid geben kann)

### Klassifizierung: Projekt vs Framework

| Kriterium | Projekt-Verbesserung | Framework-Verbesserung |
|---|---|---|
| Trifft nur dieses Projekt zu? | ✅ | ❌ |
| Sind projektspezifische Pfade/Abhängigkeiten betroffen? | ✅ | ❌ |
| Wäre die Verbesserung in anderen Projekten auch nützlich? | ❌ | ✅ |
| Sind Policies, Workflows, Skills oder AGENTS.md-Struktur betroffen? | ❌ | ✅ |
| Ist der Self-Improvement-Check "reusable learning for future projects" zutreffend? | ❌ | ✅ |

Bei Unklarheit: als Framework-Verbesserung einstufen — der Governance Agent kann herabstufen.

### Fall A: Projekt-Verbesserung

```
Agent erkennt Verbesserung → GCR an Governance Agent
    ↓
Governance Agent prüft: real? belegt? Risiko?
  → prüft alle Agenten auf Widersprüche
  → bestätigt: projekt-spezifisch
    ↓
Mensch freigt ab
    ↓
Governance Agent pflegt Verbesserung im Projekt ein
    ↓
Feedback-Loop: Governance Agent informiert Agent
```

Kein Sync, kein `99_FrameworkVerbesserungen/`.

### Fall B: Framework-Verbesserung

```
Agent erkennt Verbesserung → GCR an Governance Agent
    ↓
Parallel: Notiz an Orchestrator → informiert Mensch
  "Framework-Verbesserung vorgeschlagen: <titel>"
    ↓
Governance Agent prüft: real? belegt? Risiko? framework-relevant?
  → bestätigt: framework-relevant
    ↓
GCR in 99_FrameworkVerbesserungen/governance-change-requests/ ablegen
    ↓
Mensch freigt im Projekt ab
    ↓
Mensch übergibt Vorschlag an Quell-Framework
    ↓
Quell-Framework: Governance Agent verarbeitet Vorschlag
  → prüft auf Root-Relevanz, Konflikte, betroffene Agenten
  → formuliert Empfehlung
    ↓
Mensch im Quell-Framework freigt ab
    ↓
Governance Agent wendet Änderung im Quell-Framework an
    ↓
Feedback-Loop: Governance Agent informiert Agent
```

### Orchestrator-Informationspflicht

Bei Framework-Verbesserungen sendet der Agent eine Notiz an die Orchestrator-Inbox: "Framework-Verbesserung vorgeschlagen: <kurz-titel>." Der Orchestrator informiert den Menschen. Der Orchestrator routet nicht — er informiert nur.

## Knowledge Routing

Reusable learnings must be routed according to:

`agent-system/knowledge-routing.md` 

Typical routing:

- project-specific learning -> `project-wiki` 
- reusable domain learning -> `domain-wiki` 
- reusable agent/method/engineering learning -> `agent-knowledge-wiki` 
- operational rule or workflow proposal -> `agent-system` 

## Governance Gate

The KI-Governance Agent reviews Governance Change Requests.

Self-Improvement-Vorschläge aller Agenten gehen **direkt an die Governance Agent Inbox** — nicht über den Orchestrator. Der Orchestrator wird **zusätzlich informiert** damit er dem Menschen Bescheid geben kann, aber er routet nicht.

`agent-system/agents/governance/inbox/`

Der KI-Governance Agent bewertet, ob der Vorschlag:
- **projekt-spezifisch** ist (nur lokal behandeln)
- **framework-relevant** ist (Sync ins Quell-Framework nötig)
- agentenspezifisch, workflow-spezifisch, global oder Root-AGENTS.md-relevant ist

The human remains the final decision authority.

Only after approval may rules, workflows, or `AGENTS.md` files be changed.

## Feedback-Loop

Nach Bewertung eines GCRs informiert der Governance Agent den ursprünglichen Agenten über die Entscheidung (angenommen / abgelehnt / verschoben). Dies geht über die Orchestrator-Inbox (operativ) oder direkt an die Agent-Inbox (im Quell-Framework). So erfährt der Agent, ob sein Vorschlag wirksam wurde.

## Projekt-Modus: 99_FrameworkVerbesserungen/

Im Projekt-Einsatz sammeln Agenten Verbesserungsvorschläge in `99_FrameworkVerbesserungen/governance-change-requests/`. Der Governance Agent im Quell-Framework wertet diese beim Sync aus. Details: `docs/framework-sync.md`.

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
