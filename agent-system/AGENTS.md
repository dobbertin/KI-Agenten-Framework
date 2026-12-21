# agent-system/AGENTS.md

## Zweck

Dieser Ordner enthält die operative Struktur des KI-Agenten-Frameworks.

agent-system ist kein LLM-Wiki.

Das kanonische LLM-Wiki liegt in Obsidian:

install-spezifisch — kanonische Quelle: `agent-system/runtime-context.md`

## Inhalt

Dieser Ordner enthält:

- Agentendefinitionen
- Agenten-Mailboxen
- Policies
- Templates
- Governance Change Requests
- Handoffs
- interne Workflow-Referenzen

Ausführbare Windsurf Workflows liegen nicht hier, sondern unter:

`.windsurf/workflows/`

## Pflichtregeln

Für alle Inhalte unter agent-system gelten:

- Runtime Context beachten
- Preflight ausführen
- Wissen sichern
- Agentenkommunikation nutzen
- Self-Improvement prüfen
- Research/Escalation beachten
- menschliche Entscheidungshoheit respektieren

Relevante Dateien:

- runtime-context.md
- preflight-checklist.md
- completion-checklist.md
- knowledge-preservation-policy.md
- knowledge-routing.md
- agent-communication-policy.md
- message-catalog.md
- message-routing-policy.md
- decision-classification-policy.md
- delegation-request-policy.md
- coding-policy.md
- skill-policy.md
- skill-index.md
- research-and-escalation-policy.md
- self-improvement-policy.md
- agent-registry.md
- message-template.md
- server-operations-policy-template.md

## Agenten-Mailboxen

Jeder Agent besitzt:

- `inbox/`
- `outbox/`
- `archive/`

Nachrichten an Agenten werden in die jeweilige Inbox geschrieben:

`agent-system/agents/<agent-name>/inbox/`

## Governance

Agenten dürfen Governance-Regeln, Workflows oder AGENTS.md-Dateien nicht heimlich ändern.

Änderungen müssen über Governance Change Requests laufen.

## Abschlussregel

agent-system enthält die operative Agentensteuerung.

Dauerhaftes Wissen gehört ins kanonische Obsidian LLM-Wiki.

Produktartefakte gehören ins Produkt-Repository.
