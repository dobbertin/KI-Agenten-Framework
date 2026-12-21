# Plattform-Kompatibilität

## Zweck

Dieses Dokument beschreibt, wie das KI-Agenten-Framework mit verschiedenen agentischen Coding-Umgebungen zusammenarbeitet. Es dokumentiert die Unterschiede zwischen Windsurf/Cascade, Devin Desktop, Devin CLI und ZCode — die ersten drei plus ZCode sind **gleichrangige Plattformen** (GCR-2026-12-21-010, adaptiert aus OWS GCR-2026-12-02-082). Weitere Harnesses werden über `install-framework.ps1 -Platform` als Adapter bedient (Abschnitt unten).

## Regelhierarchie (plattformneutral)

### AGENTS.md

`AGENTS.md` ist der plattformübergreifende Mechanismus für automatisch aktive Regeln. Windsurf/Cascade, Devin und ZCode laden `AGENTS.md` automatisch nach Speicherort:

- **Root `AGENTS.md`**: immer aktiv (always-on)
- **`<verzeichnis>/AGENTS.md`**: aktiv bei Arbeit in diesem Verzeichnis (glob-basiert)
- **`agent-system/agents/<name>/AGENTS.md`**: Bibliothek (Vorlagen, nicht automatisch aktiv im Projekt)

### Skills

Skills enthalten wiederverwendbare Fähigkeiten und längere Prozeduren. Sie werden bei Erkennung, explizitem Aufruf oder Mention geladen — nicht als dauerhaft vollständig geladener Regelkontext.

Progressive Disclosure: Nur `name` und `description` aus dem YAML-Frontmatter sind dem Modell standardmäßig sichtbar. Der volle `SKILL.md`-Inhalt wird erst bei Aufruf geladen.

### Workflows

Workflows sind manuell gestartete Ablaufketten. Sie werden **nicht** automatisch ausgeführt. Der User muss einen Workflow aktiv selbst starten (z.B. per Slash Command `/workflow-name`).

Ein Agent darf einen Workflow nur empfehlen oder den User zur Aktivierung auffordern — er darf nicht behaupten, ein Workflow sei ausgeführt worden, wenn der User ihn nicht gestartet hat.

## Kompatibilitätsmatrix

| Funktion | Windsurf/Cascade | Devin Desktop | Devin CLI | ZCode |
|---|---|---|---|---|
| Root `AGENTS.md` | automatisch (always-on) | automatisch (always-on) | automatisch (always-on) | automatisch (always-on; plus `injectAgentsMd` in Subagent-Profilen) |
| Unterordner-`AGENTS.md` | automatisch nach Scope (glob) | automatisch nach Scope (glob) | automatisch nach Scope (lazy discovery) | automatisch nach Scope |
| Skills-Ablage | `.windsurf/skills/` | `.windsurf/skills/` + `.devin/skills/` + `.agents/skills/` | `.windsurf/skills/`, `.devin/skills/`, `.agents/skills/` u. a. | `.zcode/skills/` |
| Skill-Aufruf | `@skill-name` (Mention) oder automatische Erkennung | `@skill-name` (Mention) oder automatische Erkennung | `/skill-name` (Slash Command) oder automatische Erkennung | `/skill-name` oder automatische Erkennung |
| Workflows / Commands | `.windsurf/workflows/` (`/workflow-name`) | `.windsurf/workflows/` + `.devin/workflows/` (`/workflow-name`) | nicht voraussetzen | `.zcode/commands/` (manuell per `/command-name`) |
| Automatische Workflow-Ausführung | nein | nein | nein | nein |
| Plattform-Verzeichnis | `.windsurf/` | `.devin/` (bevorzugt vor `.windsurf/`) | `.devin/` (bevorzugt) | `.zcode/` (`agents/`, `skills/`, `commands/`) |
| Custom Subagents | nein (Multi-Chat) | ja (`run_subagent`, Session-Start-Cache) | ja (`run_subagent`, Session-Start-Cache) | ja (`Agent`/`SendMessage`, **Hot-Reload**) |

## Plattform-spezifische Details

### Windsurf/Cascade

- Skills liegen in `.windsurf/skills/<name>/SKILL.md`
- Globale Skills: `~/.codeium/windsurf/skills/`
- Workflows liegen in `.windsurf/workflows/<name>.md`
- Globale Workflows: `~/.codeium/windsurf/global_workflows/`
- Skill-Frontmatter: `name` (required), `description` (required)
- Skill-Aufruf: `@skill-name` oder automatische Erkennung (progressive disclosure)
- Workflow-Aufruf: `/workflow-name` (manuell)
- AGENTS.md: Root = always-on, Subdirectory = glob-basiert

Quellen:
- https://docs.windsurf.com/windsurf/cascade/agents-md
- https://docs.windsurf.com/windsurf/cascade/skills
- https://docs.windsurf.com/windsurf/cascade/workflows

### Devin Desktop

- Verwendet dieselben Cascade-Engines wie Windsurf/Cascade
- `.devin/` ist das bevorzugte Verzeichnis (precedence over `.windsurf/`)
- `.windsurf/` wird als Fallback gelesen (Backward Compatibility)
- Skills: `.windsurf/skills/` oder `.devin/skills/` — beide werden gescannt
- Workflows: `.windsurf/workflows/` oder `.devin/workflows/` — beide werden gescannt
- Skill-Aufruf: `@skill-name` oder automatische Erkennung (progressive disclosure)
- Workflow-Aufruf: `/workflow-name` (manuell)
- AGENTS.md: identisch zu Windsurf/Cascade
- Zusätzlich: `.agents/skills/` und `~/.agents/skills/` werden gescannt

Quellen:
- https://docs.devin.ai/desktop/cascade/agents-md
- https://docs.devin.ai/desktop/cascade/skills
- https://docs.devin.ai/desktop/cascade/workflows
- https://docs.devin.ai/desktop/cascade/memories

### Devin CLI

- Liest AGENTS.md, AGENTS.local.md, AGENT.md und `.windsurfrules` als always-on Rules
- Subdirectory-AGENTS.md: lazy discovery bei Dateizugriff in diesem Verzeichnis
- Skills: liest `.windsurf/skills/`, `.devin/skills/`, `.agents/skills/`, `.claude/skills/`, `.cursor/skills/`, `.github/skills/`, `.codex/skills/`, `.cognition/skills/`
- Skill-Aufruf: `/skill-name` (Slash Command) oder automatische Erkennung
- Skill-Frontmatter: `name`, `description`, `argument-hint`, `model`, `subagent`, `allowed-tools`, `triggers`
- Workflows: Windsurf-Workflows (`.windsurf/workflows/`) werden **nicht** als Skills importiert
- Workflow-Aktivierung: nicht voraussetzen — Devin CLI hat kein direktes Äquivalent zu Windsurf-Workflows
- Kann Windsurf-Konfiguration importieren (Rules, Skills, MCP servers)

Quellen:
- https://docs.devin.ai/cli/extensibility/rules
- https://docs.devin.ai/cli/extensibility/skills/overview
- https://docs.devin.ai/cli/extensibility/skills/creating-skills
- https://docs.devin.ai/cli/extensibility/configuration
- https://docs.devin.ai/cli/reference/configuration/read-config-from

### Devin Custom Subagents (Devin-only, Subagent-First)

Devin Desktop/CLI unterstützt Custom Subagent-Profile, die der Orchestrator per `run_subagent`-Tool spawnen kann (Foreground/Background). Profil = Markdown-Datei mit YAML-Frontmatter (`name`, `description`, `model`, `allowed-tools`, `max-nesting`) + System-Prompt-Body.

- **Ablage**: `.agents/agents/` = kanonisch, `.devin/agents/` = gespiegelte Kopie (Devin-Discovery). Beide Pfade werden im Betrieb aufgenommen (verifiziert in T-POC-001).
- **Mindestversion**: `write`-Grant via `allowed-tools` erfordert devin ≥ v3000.11.1 (darunter: orchestrierter Fallback ohne eigene Mailbox-Schreibung).
- **Aufnahme**: Profile werden bei Session-Start entdeckt — neue/geänderte Profile brauchen eine neue Devin-Session.
- **Windsurf/Cascade**: kein Äquivalent — dort bleibt der Multi-Chat-Workflow der einzige Aktivierungsweg.

Verbindliche Betriebsregeln (Subagent-First-Default, Inbox-First-Ablauf, Fallback-Katalog, Profil-Governance, QS-Pflicht, Projekt-Modus): `agent-system/subagent-orchestration-policy.md`.

### ZCode

ZCode ist eine zu Devin und Windsurf **gleichrangige Plattform** (GCR-2026-12-21-010, adaptiert aus OWS GCR-2026-12-02-082) mit nativer Unterstützung für `AGENTS.md`, Skills, Slash-Commands und Custom Subagents:

- **Ablage**: `.zcode/agents/` (Subagent-Profile, Markdown + YAML-Frontmatter: `name`, `description`, `model`, `thoughtLevel`, `tools`, `disallowedTools`, `injectAgentsMd`), `.zcode/skills/` (Skills), `.zcode/commands/` (Slash-Commands als Workflow-Äquivalent).
- **AGENTS.md-Loading**: Root `AGENTS.md` always-on, Unterordner nach Scope; `injectAgentsMd: true` injiziert die Projekt-Regeln zusätzlich in den Subagent-Kontext (Devin-Äquivalent existiert nicht).
- **Skill-/Command-Aufruf**: automatische Skill-Erkennung + `/skill-name`; Commands manuell per `/command-name` (die Workflow-Hinweis-Regel gilt unverändert — keine automatische Ausführung).
- **Hot-Reload**: Profil-, Skill- und Command-Änderungen greifen **ohne Session-Neustart** (Unterschied zu Devin, wo Profile bei Session-Start gecacht werden).
- **Modell-Pin**: konto-qualifizierte ID mit fester Stufe `thoughtLevel: high`, gilt für alle ZCode-Profile inkl. künftiger Profile/Onboardings — SSOT: `agent-system/model-whitelist.md` §ZCode-Harness (Beispielwert dort dokumentiert; konto-/umgebungsspezifisch).
- **Subagent-Spawn & Tool-Mapping**: Spawn via `Agent`/`SendMessage` (Mapping von `run_subagent`); `AskUserQuestion` ist per `disallowedTools` gesperrt (Multi-Chat-Pflicht für Mensch-Dialog bleibt). Verbindliche Tool-Mapping-Tabelle: `agent-system/subagent-orchestration-policy.md` §Profil-Ablage (Tool-Mapping ZCode).
- **Profil-Spiegel**: 3-Wege-Spiegel `.agents/agents/` (kanonisch) + `.devin/agents/` (byte-identisch) + `.zcode/agents/` (fachlich synchron: gleicher Profil-Satz + Einheits-Pin) — Check: `scripts/agent-system/sync-profiles.sh --check`.

### Weitere Harnesses (Adapter via `install-framework.ps1 -Platform`)

| Funktion | VS Code Copilot (`copilot`) | Cline (`cline`) | Claude Code (`claude`) | Sonstige (`generic`) |
|---|---|---|---|---|
| Root `AGENTS.md` | automatisch (auch nested) | automatisch (>= v3.37, rekursiv) | `CLAUDE.md` nativ; AGENTS.md via Shim | harness-abhängig |
| Skills | `.github/skills/`, `.claude/skills/`, **`.agents/skills/`** | `.cline/skills/` (experimental), `.agents/skills/` | `.claude/skills/` | `.agents/skills/` installiert, Erkennung prüfen |
| Custom Agents | `.github/agents/*.md` | `.cline/agents/` | `.claude/agents/` | recherchieren |
| Workflow-Äquivalent | `.github/prompts/*.prompt.md` | `.cline/workflows/` | `.claude/commands/` | recherchieren |
| Shim-Datei | `.github/copilot-instructions.md` | nicht nötig (AGENTS.md nativ) | `CLAUDE.md` → `@AGENTS.md` | per T-INIT-002 |
| `run_subagent`-Äquivalent | keins (Subagents = Runtime, nicht file-basiert) | eingeschränkt | Subagent/Task-Mechanismus vorhanden | recherchieren |

Quellen: docs.github.com/en/copilot (custom-instructions-support, customization-cheat-sheet, custom-agents), docs.cline.bot (cline-rules — AGENTS.md seit v3.37.0 via PR #7437, skills), Claude Code Docs.

**Generic-Fallback**: Bei `-Platform generic` enthält der generierte `docs/first-orchestrator-prompt.md` den verbindlichen Task **T-INIT-002** (Harness-Recherche + Adapterbau). Bei `copilot`/`cline`/`claude` ist T-INIT-002 eine Verifikations-Checkliste — insbesondere die Frontmatter-Formate der Agent-Profile (`allowed-tools` vs. `tools` o.ä.) können je nach Harness Mapping brauchen. `run_subagent` bleibt Devin-exklusiv — anderswo gilt der Multi-Chat-Workflow als verbindlicher Aktivierungsweg.

**DeepSeek Harness (`dsh`, Developer Preview)**: Install via `-Platform dsh` (`.dsh/skills` Prio-100 + T-INIT-002 mit Spawn-Rezept). Root- + nested `AGENTS.md` nativ (`dsh-agent-instructions`, nested = zugriffsgetriggert — live-verifiziert). Subagent-Äquivalent: `subagent`/`subagent_fork` (self-contained Prompts + Mailbox-File-Writes). Skills nativ via `skill-filesystem`: scannt `<projekt>/.dsh/skills` (Prio 100) und **`.agents/skills/`** (Prio 200) — Format `<name>/SKILL.md` mit `name`+`description`, exakt unser Format. Agent-Profile: **kein** Markdown-Drop — Cordis-Presets unter `$DSH_HOME/profiles/` (Konvertierung manuell). Subagent-Mechanismus existiert (`subagent/`+`preset/`-Packages, konfig-getrieben). Achtung: Developer Preview mit Breaking Changes. Quellen: github.com/deepseek-ai/deepseek-harness (packages/context/agent-instructions, packages/skill/skill-filesystem, packages/preset).

## Framework-Konsequenzen

### Was plattformneutral funktioniert

- **AGENTS.md**: Alle Plattformen laden Root- und Subdirectory-AGENTS.md automatisch
- **Skills in `.windsurf/skills/`**: Alle Plattformen erkennen dieses Verzeichnis
- **SKILL.md-Format**: YAML-Frontmatter mit `name` und `description` wird von allen Plattformen unterstützt
- **Policies in `agent-system/`**: Werden über AGENTS.md-Verweise geladen, plattformunabhängig

### Was plattformspezifisch ist

- **Skill-Aufrufsyntax**: Windsurf/Cascade und Devin Desktop verwenden `@skill-name`, Devin CLI verwendet `/skill-name`
- **Workflows**: Windsurf/Cascade und Devin Desktop unterstützen `.windsurf/workflows/` mit `/workflow-name`. Devin CLI importiert diese nicht — Workflows dürfen für Devin CLI nicht vorausgesetzt werden.
- **Globale Skills/Workflows**: Unterschiedliche Pfade je Plattform

### Framework-Strategie

Das Framework verwendet `.windsurf/` als primäres Verzeichnis. Das wird von allen drei Plattformen gelesen (Devin Desktop und CLI als Fallback/Compat). Bei Devin-spezifischen Projekten kann `.devin/` als bevorzugtes Verzeichnis verwendet werden.

## Skill-Aufrufsyntax im Framework

Skills werden im Framework plattformneutral dokumentiert. Die konkrete Aufrufsyntax wird in Dateien angegeben:

```
Windsurf/Cascade: `@skill-name`
Devin Desktop: `@skill-name`
Devin CLI / ZCode: `/skill-name` oder Skill-Auswahl
```

In Policies und AGENTS.md-Dateien wird die allgemeine Form verwendet: "Nutze den Skill `skill-name` über die in der aktiven Plattform unterstützte Aufrufsyntax."

## Workflow-Hinweis-Regel

Wenn ein Workflow notwendig oder empfohlen ist, muss der User ausdrücklich informiert werden:

**Pflicht-Workflow** (muss manuell aktiviert werden):
```
Der folgende Workflow muss manuell aktiviert werden:
`/workflow-name`

Bitte führe den Workflow im aktuellen Chat aus und bestätige danach den Abschluss.
Der Workflow gilt nicht als ausgeführt, solange du ihn nicht manuell gestartet hast.
```

**Optional empfohlen**:
```
Empfohlener Workflow:
`/workflow-name`

Die Aktivierung ist optional. Der Workflow wurde noch nicht ausgeführt.
```

Ein Agent darf niemals aus der bloßen Existenz einer Workflow-Datei schließen, dass der Workflow ausgeführt wurde.

## Menschliche Steuerung bleibt verbindlich

Unabhängig von der Plattform gilt:

- **AGENTS.md** ist der gemeinsame automatische Regelmechanismus — alle Plattformen laden ihn automatisch.
- **Skills** werden je nach Plattform automatisch erkannt oder manuell aufgerufen.
- **Workflows** sind manuell — keine Plattform führt sie automatisch aus.
- **Devin CLI** darf nicht als Workflow-kompatibel vorausgesetzt werden.
- Der Mensch bleibt für Workflow-Start und Agentenaktivierung im Multi-Chat-Fallback verantwortlich; Subagent-Spawns via `run_subagent` (Devin) bzw. `Agent`/`SendMessage` (ZCode) sind delegierte Orchestrator-Aufgabe (siehe Abschnitte „Devin Custom Subagents" und „ZCode").
- Keine Formulierung darf suggerieren, dass eine Plattform den gesamten Multi-Chat-Prozess selbstständig orchestriert.
- Windsurf/Cascade, Devin und ZCode sind gleichrangige Plattformen — `.windsurf/`, `.devin/` und `.zcode/` werden je nach aktiver Umgebung genutzt und bei Profil-Änderungen per 3-Wege-Drift-Check synchron gehalten.
- Devin-only-Adapterplattformen (`copilot`/`cline`/`claude`/`dsh`/`generic`) haben kein Profil-Mirror-Anrecht; ihr Aktivierungsweg bleibt je Adapter dokumentiert (Abschnitt „Weitere Harnesses").

## Offene Plattformfragen

1. **Devin CLI Workflow-Äquivalent**: Devin CLI importiert Windsurf-Workflows nicht. Bei reinem Devin-CLI-Einsatz müssen Workflow-Schritte als Skill oder manuelle Anweisung formuliert werden.
2. **Devin Desktop `.devin/` Migration**: Devin Desktop bevorzugt `.devin/` über `.windsurf/`. Bei reinen Devin-Projekten sollte `.devin/` verwendet werden. Das Framework verwendet `.windsurf/` als plattformübergreifenden Standard.
3. **Skill-Frontmatter-Erweiterungen**: Devin CLI unterstützt erweiterte Frontmatter-Felder (`triggers`, `allowed-tools`, `subagent`). Windsurf/Cascade ignoriert diese sicher. Das Framework verwendet nur `name` und `description` als gemeinsamen Nenner.
