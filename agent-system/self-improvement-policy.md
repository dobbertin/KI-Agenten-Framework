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

If an improvement affects rules, workflows, `AGENTS.md`, approval policy, preflight, or agent behavior, create a Governance Change Request using:

`agent-system/governance-change-request-template.md` 

The Governance Change Request must include:

- observed problem
- affected agent or workflow
- proposed improvement
- reason
- risk if changed
- risk if not changed
- whether the rule should be global, agent-specific, or workflow-specific
- required human decision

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

Self-Improvement-Vorschläge aller Agenten gehen **direkt an die Governance Agent Inbox** — nicht über den Orchestrator. Self-Improvement ist ein Governance-Prozess, keine operative Aufgabe. Der Orchestrator-as-Hub gilt für Task-Koordination, nicht für Rule-Changes.

`agent-system/agents/governance/inbox/`

Der KI-Governance Agent bewertet, ob der Vorschlag agentenspezifisch, workflow-spezifisch, global oder Root-AGENTS.md-relevant ist.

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
