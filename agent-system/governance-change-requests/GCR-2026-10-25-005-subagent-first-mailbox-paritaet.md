# Governance Change Request: Subagent-First-Modus + Mailbox-Parität

## Metadata

- Date: 2026-10-25
- Proposed By: Orchestrator Agent (auf Mensch-Anweisung 2026-10-25)
- Affected Area: Agenten-Aktivierungsmodell — **Default-Wechsel** (Hybrid → Subagent-First in Devin) + Mailbox-Gleichbehandlung
- Affected Files:
  - `agent-system/subagent-orchestration-policy.md` (Default-Regel, Mailbox-Parität, Inbox-First-Ablauf)
  - `agent-system/handoff-prompt-template.md` (Spawn-Ableitung auf Inbox-Verweis — B-5-1)
  - `AGENTS.md` (Root — Orchestrator-Rolle, Agentenkommunikation)
  - `agent-system/agents/orchestrator/AGENTS.md` (Aktivierungsreihenfolge — Budget beachten: 177/180)
  - `.agents/agents/kiaf-explore.md` + `.devin/agents/kiaf-explore.md` (Inbox-First-Verhalten, Archivierungs-Regel — Profil-GCR-pflichtig)
  - `agent-system/agents/kiaf-explore/AGENTS.md` (Inbox-First-Verhalten)
  - `docs/architecture.md`, `docs/platform-compatibility.md`, `docs/current-framework-status.md` (Narrativ-Angleichung)
  - `agent-system/agent-communication-policy.md` (Aktivierungswege)
- Status: Accepted (adapt)
- Human Approval Required: Yes
- Related: GCR-2026-10-25-003 (Accepted adapt — dieser GCR ändert dessen Kernfestlegung „Multi-Chat bleibt Default"), T-POC-001, T-REV-001

## Problem

Der Mensch hat entschieden: **Die Multi-Chat-Systematik soll durch Subagenten ersetzt werden.** Konkret:

1. **Mailbox-Parität fehlt:** Der Subagent erhielt bisher nur den Spawn-Prompt — keine TaskAssignment-Nachricht in seiner Inbox, wie sie ein Chat-Agent bekommt. Die Mailbox-Dokumentation bleibt damit unvollständig (kein Assignment-Beleg, nur TaskResult). Der Mensch will sehen, dass Subagenten exakt wie Chat-Fenster-Agenten arbeiten — gleiche Nachrichtenflüsse, gleiche Nachvollziehbarkeit.
2. **Hybrid war nur Zwischenschritt:** GCR-003 etablierte Subagenten als *optionale* Alternative. Ziel des Menschen ist **Subagent-First** in Devin: keine Extra-Chat-Fenster mehr — der Mensch arbeitet nur noch im Orchestrator-Chat.
3. **Spawn-Prompt als Sonderkanal:** Bisher trug der Spawn-Prompt die volle Aufgabe — damit existieren zwei Auftragswege (Prompt vs. Mailbox). Gleichbehandlung erfordert: die TaskAssignment liegt in der Mailbox (Single Source), der Spawn-Prompt verweist nur darauf.

## Proposed Change

### Teil A — Mailbox-Parität (Inbox-First-Ablauf)

Der Subagent-Ablauf wird dem Chat-Agent-Ablauf angeglichen:

1. **Orchestrator schreibt TaskAssignment**: Source-Kopie `agent-system/agents/orchestrator/outbox/` + Zustellkopie `agent-system/agents/<kiaf-*>/inbox/` — gleiche Message ID, message-template, **vor** dem Spawn, Delivery-Check per Datei-Listing.
2. **Spawn-Prompt minimal**: „Du bist <profil>, Task T-NNN — lies deine Inbox `agent-system/agents/<kiaf-*>/inbox/` und bearbeite die TaskAssignment." (Kein duplizierter Aufgabentext mehr — Mailbox ist Single Source.)
3. **Subagent verarbeitet** die Inbox-Nachricht wie ein Chat-Agent (lesen → arbeiten).
4. **Abschluss unverändert**: TaskResult Zwei-Kopien (outbox + orchestrator/inbox).
5. **Archivierung**: Subagenten können nicht verschieben/löschen (Tool-Limit) → der Orchestrator archiviert die verarbeitete Inbox-TaskAssignment nach TaskResult-Eingang (im Spawn-Log vermerkt). Alternativ kann der Subagent die Nachricht per `write` mit Status `done` markieren, wenn das Tool-Set es erlaubt.

Erforderliche Profil-Änderung (GCR-pflichtig): Inbox-First-Anweisung in `.agents/agents/kiaf-explore.md` + Mirror + `kiaf-explore/AGENTS.md` — Spawn-Prompt verweist auf Inbox statt Aufgabe zu duplizieren.

### Teil B — Subagent-First als Default (Devin)

- **Default in Devin**: Wenn für einen Task ein registriertes `kiaf-`-Profil passt, aktiviert der Orchestrator per `run_subagent` — ohne Chat-Fenster.
- **Multi-Chat bleibt Fallback** (nicht abgeschafft): für Agenten ohne Subagent-Profil, für Nicht-Devin-Plattformen, für Tasks mit nötigem Mensch-Dialog (Subagenten haben kein `ask_user_question`), und auf explizite Mensch-Wahl.
- **Kein Orchestrator-Session-Handoff** im Subagent-Betrieb (Parent-Session läuft weiter — bereits geklärt via F-8-Fix).
- **QS-Pflicht, Transparenz-Protokoll, Parallel-Limit, Profil-Governance** unverändert (GCR-003-Auflagen bleiben voll wirksam).
- **Profil-Roadmap**: Subagent-First deckt initial nur profilierte Rollen ab (aktuell: kiaf-explore). Weitere `kiaf-`-Profile je Rolle per eigenem GCR — Profil-Governance bleibt der Freigabeweg.

### Teil C — Migration bestehender Agenten (Mensch-Amendment 2026-10-25)

Bestehende Chat-Agenten werden nicht ersetzt, sondern migriert. Modell:

1. **Rolle bleibt kanonisch**: `agent-system/agents/<name>/AGENTS.md` bleibt die Rollen-Definition. Das Subagent-Profil ist ein dünner Laufzeit-Adapter: verweist auf die Rollen-AGENTS.md, deklariert `allowed-tools`, trägt Mailbox- + Identifikations-Disziplin.
2. **Mailbox-Wiederverwendung**: Migrations-Profile nutzen die bestehende Mailbox `agent-system/agents/<name>/` (Historie + Routing bleiben erhalten) — keine neue `kiaf-<name>`-Mailbox für migrierte Rollen.
3. **Namenskonvention**: Profil `kiaf-<name>` (z.B. `kiaf-code-reviewer`) zeigt auf Mailbox/Rolle `<name>`.
4. **Kernarbeit = Tool-Mapping je Rolle**: `allowed-tools` muss zur Rolle passen. Read-only-Rollen (code-reviewer, reviewer, documentation, dsgvo, security) migrieren zuerst. Rollen mit `exec`-/Git-/MCP-Bedarf (backend, frontend, devops, test, database, github, knowledge) folgen später — bis dahin greift der Fallback „Task benötigt Tools außerhalb des Profils" (B-5-6).
5. **Wellenplan statt Einzel-GCRs**: Migration erfolgt in Wellen per **einem Batch-Migrations-GCR** (Standard-Profil-Template aus B-4-3 + Wellendefinition + Tool-Mapping-Tabelle je Rolle). Profil-Governance bleibt — aber gebündelt statt ~16 Einzel-GCRs. Welle 1 = Read-only-Advisory, Welle 2 = Implementierung, Welle 3 = MCP/externe Systeme.
6. **Übergangs-Parallelbetrieb**: nicht-migrierte Rollen laufen weiter über Multi-Chat (Teil B Fallback). Keine Rolle wird abgeschaltet, bevor ihr Profil produktiv verifiziert ist.

## Reasoning

- **Mensch-Anweisung**: Der Mensch ist die höchste Entscheidungsinstanz — er will die Fenster-Arbeitsweise abgeschafft und einen sauberen, sichtbar identischen Nachrichtenfluss.
- **Mailbox-Parität schließt den Audit-Gap**: Assignment + Result in der Mailbox = vollständige Nachverfolgbarkeit (heute fehlt die Assignment-Hälfte).
- **Technisch verifiziert**: Subagenten können Mailbox lesen (read) und schreiben (write, devin ≥ 11.1); der Inbox-First-Fluss nutzt exakt die im PoC verifizierten Fähigkeiten.
- **Fallback bleibt**: Plattformneutralität und Sonderfälle bleiben abgedeckt — kein Plattform-Zwang.

## Affected Agents

- Orchestrator (neuer Default-Ablauf: Assignment → Spawn → Result → Archivierung)
- kiaf-explore (Profil-Update Inbox-First)
- Alle künftigen `kiaf-`-Profile (Muster)
- Governance (Review), alle Chat-Agenten (nur indirekt — Multi-Chat bleibt für sie der Weg bis ein Profil existiert)

## Risk If Changed

- **Kontextverlust-Gefahr**: Minimaler Spawn-Prompt setzt voraus, dass die Inbox-Datei vollständig ist — Mitigation: TaskAssignment-Template bleibt verbindlich, Delivery-Check vor Spawn.
- **Profil-Lücke**: Subagent-First deckt nur profilierte Rollen ab — Mitigation: expliziter Fallback-Satz + Profil-Ausbau per GCR.
- **Regel-Fluktuation**: GCR-003 ist frisch — dieser GCR ändert dessen Default-Festlegung → klare Nachverfolgbarkeit im GCR (Related-Feld).

## Risk If Not Changed

- Fenster-Overhead bleibt (der vom Menschen beklagte Hauptreibungspunkt); Mailbox bleibt halbdokumentiert (kein Assignment-Beleg für Subagent-Tasks).

## Compatibility Impact

- Multi-Chat bleibt dokumentierter Fallback → Plattformneutralität gewahrt (Windsurf/Cascade unverändert).
- Inbox-First-Fluss funktioniert nur mit schreibfähigen Profilen (devin ≥ 3000.11.1); darunter M-5a-Fallback-Kette.
- Projekt-Modus (A-5 aus GCR-003) bleibt: Opt-in Bestand / Opt-out Neu — dort gilt Subagent-First dann ebenso als Default.

## Recommendation

**Accept** — Mensch-Anweisung, technisch verifiziert, Fallback erhalten. Die Mailbox-Parität erhöht die Auditierbarkeit gegenüber dem PoC-Stand.

## Human Decision

**Accepted (adapt) — 2026-10-25** nach Governance-Review T-GOV-005 (Urteil: ADAPT) + Mensch-Amendment Teil C (Migrationsmodell).

Verbindliche Umsetzungsbedingungen:

- **B-5-1** `agent-system/handoff-prompt-template.md` in Affected Files aufnehmen (Spawn-Ableitung auf Inbox-Verweis umstellen).
- **B-5-2** Budget-Disziplin (A-1 bleibt bindend): orchestrator/AGENTS.md (177/180) nur Verweis-Form-Edits, netto ≤ +3 Zeilen, sonst kompensierende Kürzung. Policy nach Erweiterung neu zählen (≤200).
- **B-5-3** Archivierungs-Regel verbindlich: Orchestrator archiviert verarbeitete Inbox-TaskAssignments nach TaskResult-Eingang (Spawn-Log-Vermerk). Write-Markierungs-Alternative gestrichen.
- **B-5-4 Mensch-Entscheid:** Verifikations-Spawns erhalten eine Inbox-TaskAssignment mit explizitem Verifikations-Flag (Mailbox = Single Source; kein TaskResult nötig — GCR-004-Klausel greift).
- **B-5-5** Koordinierte Edit-Welle mit GCR-004 (dieselben drei Dateien: 2× Profil + kiaf-explore/AGENTS.md), ein abschließender Drift-Check.
- **B-5-6** Fallback-Katalog explizit: „Task benötigt Tools/Rechte außerhalb des Profils" als fünfter dokumentierter Fallback-Fall.
- **Teil C (Mensch-Amendment):** Migrationsmodell für bestehende Agenten — kanonische Rollen-AGENTS.md + dünner Profil-Adapter + Mailbox-Wiederverwendung + Wellenplan per Batch-Migrations-GCR.

## Follow-Up Actions

Nach Freigabe:

1. `subagent-orchestration-policy.md`: Default-Wechsel + Inbox-First-Ablauf + Archivierungs-Regel
2. Profil-Update kiaf-explore (beide Kopien, Drift-Check) + kiaf-explore/AGENTS.md
3. AGENTS.md-Narrative angleichen (Root, orchestrator — Budget!), architecture/platform-compatibility/current-framework-status
4. Spawn-Log-Schema um Assignment-Message-ID erweitern
5. Ersten produktiven Spawn im Inbox-First-Modus verifizieren (Verifikations-Spawn oder echter Task)
6. **Batch-Migrations-GCR** (Teil C) erstellen: Standard-Profil-Template + Wellenplan + Tool-Mapping-Tabelle für alle bestehenden Rollen — Routing an Governance nach Umsetzung von Teil A/B
