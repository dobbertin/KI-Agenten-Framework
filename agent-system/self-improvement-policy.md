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

### Fall B: Framework-Beobachtung

```
Agent erkennt Lücke im Quell-Framework
    ↓
Notiz schreiben: Was wurde beobachtet? Warum ist es eine Lücke?
  Welcher Agent/Workflow/Policy ist betroffen?
  Welchen Einfluss hätte eine Verbesserung?
    ↓
Notiz in 99_FrameworkVerbesserungen/framework-observations/ ablegen
    ↓
Orchestrator informieren: "Framework-Beobachtung notiert: <titel>"
  → Orchestrator informiert Mensch bei Abschlussbericht
    ↓
Weiterarbeiten — keine Blockade, keine Review während des Projekts
```

Die Bewertung findet erst später im Quell-Framework statt:

```
Projekt abgeschlossen
    ↓
Mensch nimmt Notizen aus 99_FrameworkVerbesserungen/
    ↓
Mensch geht ins Quell-Framework
    ↓
Mensch präsentiert Notizen im Kontext des allgemeinen Frameworks
    ↓
Quell-Framework: Governance Agent bewertet im Framework-Kontext
  → Ist die Lücke real? Welche Agenten betroffen?
  → Welche Lösung passt ins allgemeine Framework?
    ↓
Mensch freigt ab
    ↓
Governance Agent wendet Änderung im Quell-Framework an
```

### Orchestrator-Informationspflicht

Bei Framework-Beobachtungen sendet der Agent eine Notiz an die Orchestrator-Inbox: "Framework-Beobachtung notiert: <kurz-titel>." Der Orchestrator erwähnt alle gesammelten Beobachtungen im Abschlussbericht. Der Orchestrator routet nicht — er informiert nur den Menschen.

## Knowledge Routing

Reusable learnings must be routed according to:

`agent-system/knowledge-routing.md` 

Typical routing:

- project-specific learning -> `project-wiki` 
- reusable domain learning -> `domain-wiki` 
- reusable agent/method/engineering learning -> `agent-knowledge-wiki` 
- operational rule or workflow proposal -> `agent-system` 

## Governance Gate

The KI-Governance Agent reviews Governance Change Requests **für Projekt-Verbesserungen**.

Framework-Beobachtungen gehen nicht an den Governance Agent im Projekt — sie werden nur in `99_FrameworkVerbesserungen/` notiert und vom Menschen nach Projektabschluss ins Quell-Framework gebracht.

`agent-system/agents/governance/inbox/`

Der KI-Governance Agent bewertet Projekt-Verbesserungen auf:
- Realität und Belegung des Problems
- Widersprüche zu anderen Agenten-Regeln
- Risiko bei Änderung und Nicht-Änderung

The human remains the final decision authority.

Only after approval may rules, workflows, or `AGENTS.md` files be changed.

## Feedback-Loop

Nach Bewertung eines GCRs informiert der Governance Agent den ursprünglichen Agenten über die Entscheidung (angenommen / abgelehnt / verschoben). Dies geht über die Orchestrator-Inbox (operativ) oder direkt an die Agent-Inbox (im Quell-Framework). So erfährt der Agent, ob sein Vorschlag wirksam wurde.

## Projekt-Modus: 99_FrameworkVerbesserungen/

Im Projekt-Einsatz sammeln Agenten Framework-Beobachtungen in `99_FrameworkVerbesserungen/framework-observations/`. Diese werden **nicht während des Projekts bewertet** — sie sind Notizen für später. Der Mensch nimmt sie nach Projektabschluss ins Quell-Framework mit. Details: `docs/framework-sync.md`.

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
