# Architektur des KI-Agenten-Frameworks

## Zielbild

Das KI-Agenten-Framework ist ein dateibasiertes Framework für KI-gestützte Softwareentwicklung.

Es soll wiederverwendbar, nachvollziehbar und kompatibel mit agentischen Coding-Umgebungen wie Windsurf/Cascade und Devin sein.

## Trennung von Wissen und Produkt

Das System trennt zwei Bereiche:

### 1. Obsidian LLM-Wiki

Pfad:

install-spezifisch — kanonische Quelle: `agent-system/runtime-context.md`

Rolle:

- Wissensquelle
- Kontextspeicher
- Entscheidungsdokumentation
- LLM-Wiki nach Karpathy-Pattern
- Entwicklungswissen des Frameworks

### 2. IDE Framework-Repository

Pfad:

`D:\Arbeit\KI-Agenten-Framework`

Rolle:

- produktisierbares Framework
- wiederverwendbare Agentenstruktur
- Workflows
- Templates
- Prompts
- Scripts
- Dokumentation

## LLM-Wiki-Pattern

Das Obsidian-Wiki folgt dem Muster:

- `raw/`
- `wiki/`
- `AGENTS.md`
- `wiki/index.md`
- `wiki/log.md`

Die Kernoperationen sind:

- Ingest
- Query
- Lint

## IDE-Struktur

Das IDE-Repository soll keine aktiven Kopien der Wiki-Ordner enthalten.

Erlaubte aktive Hauptbereiche sind:

- `AGENTS.md`
- `agent-system/`
- `.windsurf/workflows/`
- `.windsurf/skills/`
- `docs/`
- `README.md`

## Agent-System

Das `agent-system/` enthält operative Framework-Artefakte:

- Agentenrollen
- Governance-Dateien
- Approval Policy
- Completion Checklist
- Handoff-Templates
- Governance Change Request Templates
- agentenspezifische `AGENTS.md` (Bibliothek)

## Arbeitsmodus: Quell-Framework vs Projekt

Das Framework hat zwei Betriebsmodi:

**Quell-Framework** (dieses Repo, `D:\Arbeit\KI-Agenten-Framework`):
- Agenten arbeiten direkt im Chat — kein Multi-Chat-Workflow erforderlich
- Orchestrator ist aktiv, aber Handoff-Prompts sind optional
- Framework-Verbesserungen haben Vorrang — direkte Bearbeitung von Policies, AGENTS.md, Workflows erlaubt
- Wissenssicherung läuft direkt über Knowledge Agent
- Self-Improvement läuft direkt über Governance Change Requests

**Projekt-Einsatz** (Onboarding-Kopie in Zielprojekt):
- Multi-Chat-Workflow ist der verbindliche Fallback — in Devin gilt Subagent-First bei Profil-Match (`run_subagent`, Inbox-First — Opt-in für Bestandsprojekte, Opt-out dokumentierbar bei Neu-Onboardings); Agenten werden über `run_subagent` oder Handoff-Prompts in separaten Chat-Fenstern aktiviert (`agent-system/subagent-orchestration-policy.md`)
- Kommunikation läuft ausschließlich über Inbox/Outbox
- Framework-Verbesserungen laufen über `99_FrameworkVerbesserungen/` und werden ins Quell-Framework zurückgesynced
- Agent-Regeln werden als `AGENTS.md` in Projektordner kopiert (nicht aus `agent-system/agents/` geladen)

## AGENTS.md Scoping-Modell

Windsurf/Cascade und Devin aktivieren `AGENTS.md`-Dateien automatisch basierend auf ihrem Speicherort:

- **Root `AGENTS.md`**: immer aktiv (always-on) — globale Regeln + Orchestrator
- **`<verzeichnis>/AGENTS.md`**: automatisch aktiv, wenn die Plattform in diesem Verzeichnis arbeitet

### Agent-Bibliothek vs Projekt-Einsatz

`agent-system/agents/<name>/AGENTS.md` ist die **Bibliothek** — Vorlagen, nicht aktiv im Projekt.

Bei Projekt-Onboarding kopiert der Onboarding Agent die passenden Agent-Regeln als `AGENTS.md` in die **Arbeitsordner** des Projekts:

```
Projekt-Root/
  AGENTS.md                    ← immer aktiv (global + Orchestrator)
  src/
    AGENTS.md                  ← aktiv bei Arbeit in src/
  src/api/
    AGENTS.md                  ← aktiv bei Arbeit in src/api/
  frontend/
    AGENTS.md                  ← aktiv bei Arbeit in frontend/
  tests/
    AGENTS.md                  ← aktiv bei Arbeit in tests/
  docs/
    AGENTS.md                  ← aktiv bei Arbeit in docs/
```

### Orchestrator als Directory-Router

Der Orchestrator ist über die Root `AGENTS.md` immer aktiv. Er:

- analysiert eingehende Aufgaben
- identifiziert, welcher Agent und welcher Ordner gebraucht wird
- generiert fertige Handoff-Prompts (nach `agent-system/handoff-prompt-template.md`)
- weist den User an: neues Chat-Fenster öffnen, Ordner mitgeben, Prompt einfügen
- prüft Inbox auf Nachrichten von fertiggestellten Agenten
- plant nächste Schritte

Der Orchestrator aktiviert Agenten in Devin per Subagent-Spawn (`run_subagent`, Default bei Profil-Match, Inbox-First) oder über Handoff-Prompts (Multi-Chat, Fallback — Regeln `agent-system/subagent-orchestration-policy.md`). Agenten erzeugen strukturierte Nachrichten für den vorgesehenen Empfänger. Der Mensch aktiviert Folgeagenten in separaten Chats und bleibt die zentrale Brücke zwischen den Agenten. Operative Routing-Entscheidungen liegen beim Orchestrator. Governance-Nachrichten (GCRs, Self-Improvement-Vorschläge) dürfen direkt an den Governance Agent gehen — der Orchestrator wird informativ benachrichtigt. Der Mensch bleibt finale Entscheidungsinstanz.

### Mensch als zentrale Steuerungsinstanz

Der Mensch ist die Brücke zwischen den Chat-Fenstern. Agenten können sich nicht selbst aktivieren. Der Orchestrator erzeugt nur Handoffs und Empfehlungen. Im Multi-Chat-Modus startet der Orchestrator keine Agenten und öffnet keine Chats selbst; Subagent-Spawns via `run_subagent` sind dagegen delegierte Orchestrator-Aufgabe (Transparenz-Protokoll in `agent-system/subagent-orchestration-policy.md`). Agenten dürfen keine selbstständigen Workflow-Chains ausführen. Workflow-Chains sind lediglich Planungs- und Empfehlungsvorschläge für den Menschen.

Verbindlicher Ablauf:

1. Mensch beschreibt die Aufgabe im Orchestrator-Chat.
2. Orchestrator analysiert die Aufgabe.
3. Orchestrator identifiziert Agent und Arbeitsordner.
4. Orchestrator erstellt einen Handoff-Prompt.
5. Orchestrator nennt dem Menschen: Zielordner, Zielagent, Handoff-Prompt, eventuell notwendigen Workflow.
6. Mensch öffnet ein neues Chat-Fenster oder startet den Agenten manuell.
7. Mensch kopiert den Handoff-Prompt in den neuen Chat.
8. Agent arbeitet gemäß den aktivierten AGENTS.md-Regeln.
9. Agent erstellt bei Bedarf eine strukturierte Nachricht.
10. Mensch meldet dem Orchestrator, dass der Agent fertig ist.
11. Orchestrator prüft Ergebnis und Inbox.
12. Mensch entscheidet über nächste Schritte, QS, Commit, Push oder Abbruch.

Hinweis: Im Subagent-Modus (Devin-Default bei Profil-Match) entfallen die Schritte 6–7 — der Orchestrator schreibt zuvor die TaskAssignment in die Ziel-Inbox (Inbox-First) und spawnt via `run_subagent`; die Parent-Session läuft weiter, kein Chat-Fenster und kein Orchestrator-Session-Handoff nötig. Details: `agent-system/subagent-orchestration-policy.md`.

### Multi-Chat-Workflow

```
Chat 1 (Root): Mensch beschreibt Aufgabe → Orchestrator analysiert, generiert Handoff-Prompt
    → "Öffne neues Chat-Fenster. Arbeite in: <ordner>. Prompt: [...]"
    ↓
Chat 2 (<ordner>): Mensch fügt Prompt ein → AGENTS.md auto-aktiv → Agent arbeitet
    → legt Nachricht in Orchestrator-Inbox → meldet: "[<Agent-Name>] fertig"
    ↓
Chat 1 (Root): Mensch "Agent fertig" → Orchestrator liest Inbox → plant nächste Schritte
    → Mensch entscheidet über nächste Schritte, QS, Commit, Push oder Abbruch
```

## Agent Registry und Research/Escalation

Agents must know which other agents exist. The `agent-system/agent-registry.md` defines all agents, their responsibilities, and mailboxes.

When uncertain, agents follow the research and escalation chain defined in `agent-system/research-and-escalation-policy.md`:

1. local rules and policies
2. Obsidian LLM Wiki
3. specialist agent via inbox message
4. external research if allowed
5. human as final decision authority

## Runtime Context und Preflight

Agents must use `agent-system/runtime-context.md` and `agent-system/preflight-checklist.md` before any state-changing operation.

This prevents agents from working in the wrong directory, wrong repository, or wrong wiki.

## Controlled Self-Improvement

All agents follow mandatory controlled self-improvement. After every non-trivial task, agents evaluate whether the framework itself can be improved.

Agents must not silently modify governance rules, workflows, or `AGENTS.md` files. Improvements must go through a Governance Change Request.

Details are defined in `agent-system/self-improvement-policy.md`.

The KI-Governance Agent triages insights from other agents, evaluates root relevance, and notifies affected agents via inbox messages.

The framework also uses Skills under `.windsurf/skills/` for reusable capabilities with supporting resources. Skills werden bei Erkennung, explizitem Aufruf oder Mention geladen — nicht als dauerhaft geladener Regelkontext. Die Aufrufsyntax unterscheidet sich je nach Plattform (siehe `docs/platform-compatibility.md`). See `agent-system/skill-policy.md`.

## Mandatory Knowledge Preservation

All agents must check after every non-trivial task whether durable knowledge was created, discovered, or changed.

No durable knowledge may remain only in chat.

Agents must use `agent-system/knowledge-preservation-policy.md` and `agent-system/knowledge-routing.md` to route knowledge to the Obsidian LLM Wiki or create a handoff to the Knowledge Agent.

The canonical wiki path is defined in `agent-system/runtime-context.md` (install-specific).

## Agent Communication

Agents communicate through file-based mailbox folders.

Each agent has:

- `inbox/` for incoming tasks or requests
- `outbox/` for outgoing messages
- `archive/` for processed messages

Path pattern: `agent-system/agents/<agent-name>/<mailbox>/`

Mailbox folders are part of the framework structure. Concrete messages are runtime state and are excluded from commits in the framework repository via `.gitignore`. Only `.gitkeep` files are versioned.

Konkrete Agenten-Nachrichten sind Runtime-Zustand und werden im Framework-Repository nicht versioniert.

When an agent discovers that another agent must act, review, decide, ingest knowledge, resolve a conflict, or continue work, it must create a structured message for the target agent using `agent-system/message-template.md`.

If durable knowledge was found, the source agent must create a `KnowledgeIngestRequest` for the Knowledge Agent or recommend `/wiki-ingest`.

Only the Knowledge Agent may write to Obsidian directly. Other agents must route knowledge through KnowledgeIngestRequests. Details in `agent-system/obsidian-write-policy.md`.

Messages must follow the Delivery Model: source outbox + target inbox with matching Message ID, target moves to archive after processing, source outbox remains as proof of delivery. Details in `agent-system/agent-communication-policy.md`.

Processed messages must be moved to `archive/`. Blocked messages remain in `inbox/` with status `blocked`. No additional `done/` folder.

## Human Workflows

The human remains the highest decision authority. When an agent needs a decision, approval, or clarification, `docs/human-workflows.md` describes the approach for typical situations.

## Entscheidungsregel

Wenn unklar ist, ob eine Information in das Wiki oder in das Produktrepository gehört:

- dauerhaftes Wissen, Entscheidungen, Quellen und Kontext gehören nach Obsidian
- wiederverwendbare Produktartefakte gehören in die IDE
- bei Unsicherheit muss der Orchestrator oder KI-Governance-Agent gefragt werden
