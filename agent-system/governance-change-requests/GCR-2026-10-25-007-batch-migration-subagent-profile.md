# Governance Change Request: Batch-Migration bestehender Agenten auf Subagent-Profile

## Metadata

- Date: 2026-10-25
- Proposed By: Orchestrator Agent (Umsetzung GCR-2026-10-25-005 Teil C — Mensch-Amendment Migrationsmodell)
- Affected Area: Subagent-Profil-Landschaft — gebündelte Migration aller Chat-Agenten auf `kiaf-`-Profile in Wellen
- Affected Files:
  - neu: `agent-system/subagent-profil-template.md` (Standard-Profil-Template — Inhalt unten als Vorschlag)
  - neu je migrierter Rolle: `.agents/agents/kiaf-<rolle>.md` + `.devin/agents/kiaf-<rolle>.md` (Mirror)
  - `agent-system/agents/<rolle>/AGENTS.md` (ergänzender Subagent-Adapter-Verweis je Rolle)
  - `agent-system/agent-registry.md` (Subagent-Profil-Einträge je Welle)
  - `agent-system/subagent-orchestration-policy.md` (Referenz — Migrationsmodell bereits verankert)
- Status: Accepted (adapt) — 2026-10-25
- Human Approval Required: Yes
- Related: GCR-2026-10-25-005 (Accepted adapt — Teil C), GCR-2026-10-25-004 (B-4-3 Muster-Klausel), `agent-system/subagent-orchestration-policy.md` Abschnitt „Migrationsmodell bestehender Agenten"

## Problem

GCR-005 Teil C legt das Migrationsmodell fest (kanonische Rollen-AGENTS.md + dünner Profil-Adapter + Mailbox-Wiederverwendung + Wellenplan per Batch-Migrations-GCR). Ohne diesen GCR fehlen die konkreten Arbeitsgrundlagen: kein Standard-Profil-Template, kein Wellenplan, kein Tool-Mapping je Rolle — und ~17 Einzel-GCRs wären nötig statt eines gebündelten.

## Proposed Change

### 1. Standard-Profil-Template (`agent-system/subagent-profil-template.md`)

Dünner Laufzeit-Adapter — die Rollen-AGENTS.md bleibt kanonisch:

```markdown
---
name: kiaf-<rolle>
description: <rollenkurzbeschreibung> — Subagent-Adapter auf Rolle <rolle> (Mailbox <rolle>)
model: swe-2
allowed-tools:
  - <tool-set aus Tool-Mapping-Tabelle je Rolle>
---

Du bist der kiaf-<rolle> Subagent — Laufzeit-Adapter der Rolle <rolle>. Deine kanonische Rollen-Definition: `agent-system/agents/<rolle>/AGENTS.md`. Betriebsregeln: `agent-system/subagent-orchestration-policy.md`.

Identifikation: Beginne jede Rückmeldung mit `[kiaf-<rolle>]`.
Sprache: Deutsch (Englisch erlaubt für Dateinamen, Kommandos, Tool-Bezeichnungen).

## Aufgabe (Inbox-First)

Dein Auftrag liegt als TaskAssignment in `agent-system/agents/<rolle>/inbox/` — der Spawn-Prompt verweist nur darauf. Lies die TaskAssignment mit der genannten Task ID und arbeite sie nach deiner Rollen-AGENTS.md ab. Verarbeitete Inbox-Nachrichten markierst/verschiebst du nicht — der Orchestrator archiviert nach TaskResult-Eingang.

## Pflicht: Mailbox-Abschluss (Zwei-Kopien-Modell)

1. Source-Kopie: `agent-system/agents/<rolle>/outbox/<message-id>.md`
2. Zustellkopie: `agent-system/agents/orchestrator/inbox/<message-id>.md`
3. Message ID: `YYYYMMDD-HHMMSS-from-<rolle>-to-orchestrator-<task-id>-taskresult`
4. Die TaskResult-Datei folgt `agent-system/message-template.md`.
5. Kurze Chat-Rückmeldung an den Parent: `[kiaf-<rolle>] fertig — <kurzfassung>`

**Ausnahme Verifikations-Spawn:** Kennzeichnet der Auftrag — Spawn-Prompt bzw. die referenzierte Inbox-TaskAssignment — den Task ausdrücklich als *Verifikations-Spawn*, entfällt die TaskResult-Pflicht; kurze Chat-Rückmeldung an den Parent genügt.

## Grenzen

- Schreiben ausschließlich im eigenen Schreib-Scope laut Tool-Mapping-Tabelle (Standard: `agent-system/agents/<rolle>/outbox` + `agent-system/agents/orchestrator/inbox/` = mailbox-only) — erlaubte Tools sind tool-granular, Pfad-Disziplin ist Pflicht.
- Kein `ask_user_question` — Unsicherheiten als Open Questions im TaskResult.
- Keine Annahmen als Fakten — Vermutungen als `Assumption` markieren.
- Keine Subagent-Spawns, keine Git-Schreibaktionen, keine Secrets, keine Löschungen.
- Orchestrator-as-Hub: nur der Orchestrator ist Kommunikationspartner.
```

### 2. Wellenplan

| Welle | Rollen | Begründung |
|---|---|---|
| **Welle 1 — Read-only-Advisory** | code-reviewer, reviewer, documentation, dsgvo, security, architect, license | Advisory-Rollen ohne Schreibbedarf außer Mailbox — identisches Tool-Set wie kiaf-explore (read/grep/glob/write) |
| **Welle 2 — Implementierung** | backend, frontend, test, database, devops | Brauchen `edit`/`exec` — Tool-Mapping und Pfad-Disziplin für Projekt-Code muss stehen; bis dahin Tool-Gap-Fallback (B-5-6) |
| **Welle 3 — Meta/externe Systeme** | github, knowledge, onboarding, update, governance | MCP-Zugriff (github), Wiki-Schreibung außerhalb Repo (knowledge), Cross-Repo (onboarding), breiter Schreibzugriff (update), heikle Governance-Rolle — bewusste Einzelprüfung je Rolle |

Nicht migrierbar: `orchestrator` (er ist der Spawner, kein Spawn-Ziel). `kiaf-explore` existiert bereits.

### 3. Tool-Mapping-Tabelle je Rolle

| Rolle | Profil | allowed-tools | Schreib-Scope (Pfad-Disziplin) | Mailbox | Welle |
|---|---|---|---|---|---|
| code-reviewer | kiaf-code-reviewer | read, grep, glob, write | mailbox-only | code-reviewer | 1 |
| reviewer | kiaf-reviewer | read, grep, glob, write | mailbox-only | reviewer | 1 |
| documentation | kiaf-documentation | read, grep, glob, write | mailbox + `docs/**`, README, CHANGELOG | documentation | 1 |
| dsgvo | kiaf-dsgvo | read, grep, glob, write | mailbox-only | dsgvo | 1 |
| security | kiaf-security | read, grep, glob, write | mailbox-only | security | 1 |
| architect | kiaf-architect | read, grep, glob, write | mailbox + `docs/**` (ADR-Ablage) | architect | 1 |
| license | kiaf-license | read, grep, glob, write | mailbox-only | license | 1 |
| backend | kiaf-backend | read, grep, glob, write, edit, exec | mailbox + Projekt-Artefakt-Pfade (bei W2-Start konkretisiert) + exec-Scope B-7-4 | backend | 2 |
| frontend | kiaf-frontend | read, grep, glob, write, edit, exec | mailbox + Projekt-Artefakt-Pfade (bei W2-Start konkretisiert) + exec-Scope B-7-4 | frontend | 2 |
| test | kiaf-test | read, grep, glob, write, edit, exec | mailbox + Projekt-Artefakt-Pfade (bei W2-Start konkretisiert) + exec-Scope B-7-4 | test | 2 |
| database | kiaf-database | read, grep, glob, write, edit, exec | mailbox + Schema-/DDL-Dateien — keine produktiven DB-Verbindungen + exec-Scope B-7-4 | database | 2 |
| devops | kiaf-devops | read, grep, glob, write, edit, exec | mailbox + Deploy-/Config-Dateien — keine produktiven Deployments via exec + exec-Scope B-7-4 | devops | 2 |
| github | kiaf-github | read, grep, glob, write + MCP github | je Einzelprüfung B-7-7 (ggf. + `exec` für read-only `git -C`) | github | 3 |
| knowledge | kiaf-knowledge | read, grep, glob, write | je Einzelprüfung B-7-7 (Out-of-Repo: Obsidian-Wiki) | knowledge | 3 |
| onboarding | kiaf-onboarding | read, grep, glob, write, edit | je Einzelprüfung B-7-7 (Cross-Repo Zielprojekte) | onboarding | 3 |
| update | kiaf-update | read, grep, glob, write, edit | je Einzelprüfung B-7-7 (Cross-Repo, breit) | update | 3 |
| governance | kiaf-governance | read, grep, glob, write | mailbox-only — Review-Betrieb; Umsetzungs-Tasks bleiben Chat-Agent bis Einzelprüfung | governance | 3 |

Hinweise: `exec` in Welle 2 nur soweit nötig — **exec-Scope je Welle-2-Profil (B-7-4)**: erlaubt Build/Test/Lint/lokale Kommandos; verboten Git-Schreibaktionen, Deployments mit Produktivwirkung, Secret-/`.env`-Zugriffe, destruktive Kommandos (zusätzlich `database` → keine produktiven DB-Verbindungen, `devops` → keine produktiven Deployments via exec). Welle-3-Mappings werden bei Wellen-Start je Rolle konkretisiert (MCP-Tool-Namen, Pfad-Scoping).

### 4. Verfahrensregeln

- **Mailbox-Wiederverwendung**: jedes Profil nutzt die bestehende Mailbox `agent-system/agents/<rolle>/` — Historie und Routing bleiben (Teil C).
- **Namenskonvention**: Profil `kiaf-<rolle>` zeigt auf Mailbox/Rolle `<rolle>`.
- **Profil-Adapter-Pflicht**: Profil verweist auf die kanonische Rollen-AGENTS.md — keine Rollen-Definition im Profil duplizieren.
- **Produktiv-Verifikation je Rolle**: erster produktiver Spawn je migriertem Profil wird als Verifikation im Spawn-Log dokumentiert, bevor die Rolle als migriert gilt (Übergangs-Parallelbetrieb bis dahin).
- **Drift-Check**: `.agents/`↔`.devin/`-Identität je neuem Profil.
- **Schreib-Scope-Disziplin** (B-7-1): die Spalte „Schreib-Scope (Pfad-Disziplin)" in der Tool-Mapping-Tabelle ist verbindlich — Standard mailbox-only, Ausnahmen nur wie dokumentiert.
- **Budget-Disziplin** (B-7-5): der Adapter-Verweis in `agent-system/agents/<rolle>/AGENTS.md` beträgt je Rolle netto ≤ +3 Zeilen, Verweis-Form (keine Regel-Duplikation), Zeilenzahl nach Edit gegen 150/180-Limit prüfen (`instruction-budget-policy.md`).
- **Welle-3-Einzelprüfung** (B-7-7): vor jeder Welle-3-Profilanlage wird die Konkretisierung (finale allowed-tools inkl. exakter MCP-Tool-Namen, Pfad-Scoping, Scope-Entscheid z.B. governance Review-only vs. Umsetzung) als kurze Notiz an diesen GCR angehängt oder als Mini-GCR geführt — bevor das Profil existiert.
- Dieser eine GCR ersetzt ~17 Einzel-GCRs — Profil-Governance bleibt gebündelt in diesem Dokument; Abweichungen vom Template/Tool-Mapping je Rolle brauchen eigene GCRs.

## Reasoning

- Mensch-Amendment (Teil C) ist verbindlich — dieser GCR operationalisiert ihn.
- Wellenstaffelung folgt Risiko: Read-only-Advisory zuerst (verifiziertes kiaf-explore-Tool-Set), Implementierungs-Schreibrechte später, externe Systeme zuletzt.
- Dünner Adapter vermeidet Rollen-Duplikation — die AGENTS.md-Bibliothek bleibt Single Source der Rollen-Definition.

## Affected Agents

- Alle 17 Chat-Agenten (Migration in 3 Wellen) + Orchestrator (Spawn-Regeln unverändert)
- kiaf-explore (Vorbild-Profil, unverändert)

## Risk If Changed

- **Tool-Mapping-Fehlgriffe**: zu weite `allowed-tools` → Mitigation: konservative Defaults, Welle-1-Tool-Set als Minimum, Welle-3-Einzelprüfung.
- **Profil-/Rollen-Drift**: Adapter und AGENTS.md laufen auseinander → Mitigation: Adapter enthält keine Rollen-Definition, nur Verweis.
- **Zu frühe Migration**: Rolle unproduktiv → Mitigation: Übergangs-Parallelbetrieb + Produktiv-Verifikation vor Abschaltung des Multi-Chat-Wegs je Rolle.

## Risk If Not Changed

Subagent-First bleibt auf kiaf-explore beschränkt — der Fallback-Katalog greift für fast alle Tasks; der Mensch-Anweisung (Multi-Chat ersetzen) wird nicht entsprochen; ~17 Einzel-GCRs wären der einzige Weg.

## Compatibility Impact

Multi-Chat bleibt dokumentierter Fallback für alle Rollen bis zur verifizierten Migration. Keine Änderung an bestehenden Rollen-Definitionen — nur ergänzende Adapter-Profile.

## Recommendation

**Accept** — umsetzungsreife Konkretisierung des bereits angenommenen Teil C; gebündelte Governance statt Einzel-GCR-Flut.

## Human Decision

**Accepted (adapt)** — 2026-10-25, Mensch-Entscheid nach Governance-Review (T-GOV-007, Urteil ADAPT).

Verbindliche Umsetzungsbedingungen B-7-1 bis B-7-7 (aus Governance-Review, bereits oben eingearbeitet):

- **B-7-1**: Verbindliche Spalte „Schreib-Scope (Pfad-Disziplin)" in der Tool-Mapping-Tabelle — mailbox-only als Standard; dokumentierte Ausnahmen: `documentation` → `docs/**` + README/CHANGELOG, `architect` → `docs/**` (ADR-Ablage), Welle 2 → projektspezifische Artefakt-Pfade, Welle 3 → je Einzelprüfung inkl. Out-of-Repo-Pfade.
- **B-7-2**: `allowed-tools` im Template als Platzhalter `<tool-set aus Tool-Mapping-Tabelle>` — konkrete Liste je Profil aus der Tabelle.
- **B-7-3**: Verweis „TaskResult-Datei nach `agent-system/message-template.md`" in der Mailbox-Abschluss-Klausel.
- **B-7-4**: exec-Scope je Welle-2-Profil im Grenzen-Abschnitt konkretisiert — erlaubt: Build/Test/Lint/lokale Kommandos; verboten: Git-Schreibaktionen, produktive Deployments, Secret-/`.env`-Zugriffe, destruktive Kommandos. Zusatz: `database` → keine produktiven DB-Verbindungen; `devops` → keine produktiven Deployments via exec.
- **B-7-5**: Adapter-Verweis in `agent-system/agents/<rolle>/AGENTS.md` netto ≤ +3 Zeilen, Verweis-Form, 150/180-Limit prüfen.
- **B-7-6**: Policy-Klarstellung in `subagent-orchestration-policy.md` (Profil-Governance): Batch-Migrations-Profile nach Standard-Template erfüllen die Einzel-GCR-Pflicht; Abweichungen brauchen eigene GCRs.
- **B-7-7**: Welle-3-Einzelprüfung dokumentiert (Notiz an diesen GCR oder Mini-GCR) vor jeder Profilanlage.

**Zusatz-Entscheid (OQ Umsetzung):** `database` bleibt in **Welle 2** — Governance-Empfehlung übernommen (im Quell-Framework primär DDL-/Schema-Dateien, kein Live-DB-Zugriff).

## Follow-Up Actions

Nach Freigabe:

1. `agent-system/subagent-profil-template.md` aus Abschnitt 1 materialisieren
2. Welle 1 umsetzen: 7 Profile ×2 Kopien + Drift-Check + Registry-Einträge + AGENTS.md-Adapter-Verweis je Rolle
3. Welle-1-Produktiv-Verifikation je Profil (Spawn-Log)
4. Welle 2 nach Welle-1-Verifikation (Tool-Mapping konkretisieren: `edit`/`exec`-Scoping)
5. Welle 3 mit Einzelprüfung je Rolle (MCP, Wiki-Pfad, Cross-Repo, Governance-Rolle)
