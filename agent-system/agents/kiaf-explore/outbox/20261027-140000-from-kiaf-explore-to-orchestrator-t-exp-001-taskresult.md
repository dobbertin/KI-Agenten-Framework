# Agent Message: TaskResult — T-EXP-001 OWS Live-Projekt-Analyse

## Metadata

- Message ID: 20261027-140000-from-kiaf-explore-to-orchestrator-t-exp-001-taskresult
- Conversation ID:
- Task ID: T-EXP-001
- Message Type: TaskResult
- Source Agent: kiaf-explore
- Target Agent: Orchestrator Agent
- Created: 2026-10-27 14:00
- Priority: high
- Status: done
- Human Approval Required: yes (Sync-Entscheide + Git-Delegation-Autonomie)
- Source Outbox Path: agent-system/agents/kiaf-explore/outbox/
- Target Inbox Path: agent-system/agents/orchestrator/inbox/
- Related Message ID: 20261027-131000-from-orchestrator-to-kiaf-explore-t-exp-001-ows-improvement-analysis
- Delivery Note: M-5a-Fallback — Subagent lieferte Chat-Report, Orchestrator legte Zwei-Kopien orchestriert ab

## Context

Analyse des Live-Projekts OWS (Branch `chore/framework-update-v1.0`): 30 GCRs (006/024 existieren nicht), 10 Framework-Beobachtungen, 5 neue Policies, 14 Profil-Paare — alle gegen Quell-Stand verglichen.

## Ergebnis / Findings

### GCR-Klassifikation (30 Dateien, alle entschieden: Accepted/Implemented; 025 teil-implementiert)

- **(c) bereits übernommen:** GCR-001..014 im Kern (T-SYNC-001 lief bereits: S1–S9 adopt/adapt, P1–P3 als Template); einzelne Status-Marker stale
- **(a) Sync-Kandidaten:**
  - **016** Session-Start-Archivierung (durchnummerierter Ablauf + "niemals lesen ohne archivieren")
  - **017** Mailbox-Regeln R1–R6 (Edit-Freeze, Lost-Recovery+Hash, Typ-Token-Naming+gitignore-Negationen, Live-Ops-Bann, Profil-Sichtbarkeit, Mindest-Redundanz, Selbst-Archivierung)
  - **018** Welle-2-Profil-Paare (6: backend/frontend/database/test/devops/governance)
  - **019** Spawn/Auswertung entkoppeln (session-entkoppelte TaskResult-Verarbeitung)
  - **020** `Projekt-Repository:`-Pflichtzeile in Übergabe-Prompts
  - **021** Handoff-Prompt-Kurzform-Mindestprofil (Form-Auswahl + Selbstcheck)
  - **022** `improvement-backlog.md` + ≥2-Belege-Schwelle + Turnus-Review
  - **023** `agent-workflow-chains.md` (10 Task-Klassen, 14 chain-role-Slots, zweistufiger Escape-Hatch)
  - **025** Regel-Bausteine (150er-Audit, 170er-Sperre, Pointer-Fähigkeit, `Pflichtlektüre:`) — P2/P3 auch in OWS offen
  - **026** Mailbox-Zuverlässigkeit (Absenz-Protokoll, Ziel-Adress-Check, Stale-Original, Namensmuster-Pflichtfeld)
  - **027** `git-delegation-policy.md` (Begriffstrennung GitHub-Aktion vs Git-Op, `Git-Freigabe:`-Feld) — Autonomie-Entscheid, Mensch nötig
  - **028** Subagent-exec-Verwendungs-Whitelist
  - **029** Mensch-Action-Item-Spezifikation (Pflicht-Format)
  - **031 B1** Fehlversuch-Recherche-Gate (3 Fehlversuche → Pflicht-Web-Recherche)
- **(b) projektspezifisch, NICHT syncen:** midpoint-operations-policy.md, server-operations-policy.md (Instanz, ~529 Z./200er-Budget), .devin/skills/ows-authentik/, runtime-context §Environment Facts, Parallel-Limit 5, jml-test*-Regime, NUC/Dell-Whitelists, JML-CRUD (031 B2), improvement-backlog-Einträge, Mailbox-Inhalte, GCR-Dokumente selbst
- **Gemischt:** GCR-030 (b) OWS-Ops, generischer Kern (Post-Deploy-Coverage-Gate) optional als Template-Notiz; GCR-015 nichts zu tun (Parametrisierung existiert); GCR-032 (b)

### Divergenz-Stichproben (Datei-Edits für Sync)

- `orchestrator/AGENTS.md`: OWS 124 Z. vs Quelle 179 — Chains-Pointer, Inbox-Ablauf+Archivierung, Git↔GitHub-Begriffstrennung, Mensch-Action-Items-Pointer, Selbstcheck, Pflichtlektüre-Modell
- `subagent-orchestration-policy.md`: Quelle vor GCR-017/018/019/028 (fehlen: session-entkoppelte Verarbeitung, R4, exec-Whitelist, Selbst-Archivierung, R6, Hash-Pflicht, W2-Status)
- `.gitignore`: Quelle ohne Mailbox-Negationsmuster (R3-Problem)
- `handoff-prompt-template.md`: fehlen Projekt-Repository-Zeile, Form-Auswahl, Mindestprofil, Selbstcheck, Git-Freigabe
- `message-template.md`: fehlen Task-Klasse, Git-Freigabe, TaskResult-Namensmuster, §Mensch-Action-Items, File-Naming, Pfadkonvention
- `instruction-budget-policy.md`: fehlen 150er-Audit, 170er-Sperre, Pointer, Pflichtlektüre
- `self-improvement-policy.md`: fehlt §Wiederkehrende-Reibung/Backlog
- `research-and-escalation-policy.md`: fehlt Fehlversuch-Gate
- `completion-checklist.md`: fehlt Ketten-Check + "verschoben nicht kopiert"
- `subagent-profil-template.md` + alle Profil-Paare: fehlen exec-Grenzzeile, Selbst-Archivierung, Infix-Naming
- `agent-registry.md`: chain-role-Pflichtfeld + 6 W2-Einträge

### Auffälligkeiten

1. Stale Status-Marker: GCR-002 Header "Proposed" trotz Impl.; Registry Z.381 License "wartet auf Freigabe" obwohl produktiv; GCR-001 "reviewed"
2. Nummernlücken: 006 depriorisiert, 024 reserviert (Session-Handoff-Ökonomie, IB-004 — GCR nie geschrieben)
3. OWS server-operations-policy.md ~529/200 Z. Budget-Verstoß (IB-008)
4. Offene IBs: IB-001 (transiente Mailbox-Unsichtbarkeit), IB-007 (rm nicht whitelisted), IB-009 (operator-Nachpflege-Glied)
5. GCR-025 unvollendet auch in OWS (P2 common-rules ~350–450 Dup-Zeilen, P3)
6. Muster "Interim-Direktive → GCR nachträglich" (GCR-011-Muster)
7. Uncommitted-Stand in OWS (GCR-027/030/031/032 IMPL-Vermerke)
8. DevOps-Inbox: 2 unbearbeitete TaskAssignments (Live-Ops läuft)

## Related Files

- OWS: agent-system/governance-change-requests/, 99_FrameworkVerbesserungen/, agent-workflow-chains.md, git-delegation-policy.md, improvement-backlog.md, server-operations-policy.md, midpoint-operations-policy.md

## Affected Files

Keine — Lese-Analyse.

## Knowledge Routing

agent-system

## Source / Evidence

- Direkte Dateilektüre aller 30 OWS-GCRs + Policies + Diff-Stichproben gegen Quell-Stand

## Assumptions

- OWS-Branch chore/framework-update-v1.0 = relevanter Stand

## Open Questions

1. Git-Delegation (GCR-027) auch im Quell-Framework? Autonomie-Frage unentschieden — Mensch nötig
2. Welle-2-Profile in Quelle übernehmen obwohl OWS-Produktiv-Verifikation aussteht?
3. Stale Status-Marker (Auffälligkeit 1) beim Sync gleich mit fixen?

## Risks

- Sync-Paket berührt ~15 Quell-Dateien + 8 Profil-Paare → koordinierte Edit-Welle + GCR-Bund nötig
- Git-Delegation ist Autonomie-Regime-Änderung — kein rein technischer Sync

## Recommended Next Step

Sync-back als Update-Paket v1.1 in 2 Bündeln: Paket A = Mailbox-Fundament (016/017/026) + Template-Bündel (020/021/029) + Backlog (022); Paket B = Chains (023) + Budget (025) + Git-Delegation (027, Mensch-Entscheid) + Subagent-Paket (018/019/028). GCR-024-Thema in OWS erst entscheiden lassen.
