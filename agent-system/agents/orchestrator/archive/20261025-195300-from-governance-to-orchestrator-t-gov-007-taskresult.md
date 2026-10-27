# Agent Message: TaskResult T-GOV-007 — Governance-Review GCR-2026-10-25-007 (Batch-Migration Subagent-Profile)

## Metadata

- Message ID: 20261025-195300-from-governance-to-orchestrator-t-gov-007-taskresult
- Conversation ID: governance-session-2026-10-25
- Task ID: T-GOV-007
- Message Type: TaskResult
- Source Agent: governance
- Target Agent: orchestrator
- Created: 2026-10-25 19:53
- Priority: high
- Status: done
- Human Approval Required: yes (GCR-Entscheid bleibt Mensch-Sache)
- Source Outbox Path: agent-system/agents/governance/outbox/20261025-195300-from-governance-to-orchestrator-t-gov-007-taskresult.md
- Target Inbox Path: agent-system/agents/orchestrator/inbox/20261025-195300-from-governance-to-orchestrator-t-gov-007-taskresult.md
- Related Message ID: (ReviewRequest 20261025-233000-* — nicht zugestellt, siehe Abweichungen)

## Context

Governance-Review des GCR `agent-system/governance-change-requests/GCR-2026-10-25-007-batch-migration-subagent-profile.md` — Umsetzung GCR-2026-10-25-005 Teil C (Accepted adapt, Mensch-Amendment Migrationsmodell). Der GCR enthält Standard-Profil-Template (dünner Adapter), 3-Wellen-Plan, Tool-Mapping-Tabelle für 17 Rollen, Verfahrensregeln.

## Ergebnis / Findings

### Urteil: **ADAPT** — annehmen mit verbindlichen Umsetzungsbedingungen B-7-1 bis B-7-7

Der GCR ist substanziell korrekt und umsetzungsreif: Er operationalisiert exakt das in GCR-005 Teil C vom Menschen festgelegte Migrationsmodell (kanonische Rollen-AGENTS.md + dünner Adapter + Mailbox-Wiederverwendung + Wellenplan per Batch-GCR). Konsistenz zur `subagent-orchestration-policy.md` ist gegeben: B-4-3-Verifikations-Klausel im Template enthalten, Inbox-First-Ablauf, Zwei-Kopien-Modell, Orchestrator-Archivierung, `model: swe-2` whitelist-konform, `max-nesting` ungesetzt, `kiaf-`-Namenskonvention, Übergangs-Parallelbetrieb.

### Geprüfte Deckung

- **Vollzähligkeit**: Registry listet 18 Rollen + kiaf-explore. Minus orchestrator (Spawner, korrekt ausgeschlossen) minus kiaf-explore (existiert) = 17 migrierbare Rollen. Die Tabelle erfasst exakt alle 17 — keine Lücke, keine Doppelung.
- **Wellenlogik**: risikobasiert korrekt — W1 verifiziertes kiaf-explore-Tool-Set, W2 Schreibrechte, W3 externe Systeme.
- **Hauptbefund Schreib-Scope**: Das Template begrenzt Schreiben auf `agent-system/agents/<rolle>/outbox` + `orchestrator/inbox`. Das passt für reine Advisory-Rollen (code-reviewer, reviewer, dsgvo, security, license). Es passt **nicht** für `documentation` (Kernaufgabe: `docs/` pflegen) und `architect` (Kernaufgabe: ADR-Dateien erstellen) — beide in Welle 1 eingeplant. Ohne Artefakt-Schreib-Scope können beide Profile ihre Rollen-AGENTS.md nicht erfüllen → Bedingung B-7-1.
- **exec-Risiko Welle 2**: `exec` ist tool-seitig nicht scopbar — ein Welle-2-Subagent könnte technisch `git push`, Löschungen, Secret-Zugriffe, Deployments ausführen. Durchsetzung läuft nur über Verhaltenspflicht im Profil. Die Template-Grenzen-Klausel nennt Verbote generisch; Welle-2-Profile brauchen je eine konkrete exec-Scope-Definition → Bedingung B-7-4.
- **Template-Detail**: Mailbox-Abschluss-Klausel nennt keinen Verweis auf `agent-system/message-template.md` (kiaf-explore hat ihn) → B-7-3.
- **Policy-Auslegungsrisiko**: Profil-Governance verlangt „jedes Profil braucht eigenen GCR", Migrationsmodell erlaubt Batch-GCR. Der GCR selbst ist die Batch-Ausnahme, aber spätere Reviewer könnten Welle-2/3-Profile als GCR-los beanstanden → Klarstellungs-Satz in der Policy → B-7-6.

### Beantwortung der Open Questions

**1. Welle-3-Deckung** — **Vollständig.** Alle Rollen mit Sonderbedarf sind in Welle 3: github (MCP), knowledge (Out-of-Repo-Write: Obsidian `D:\Dokumente\Obsidian\...`), onboarding + update (Cross-Repo-Schreiben), governance (Regel-Sensitivität). Keine unberücksichtigte Rolle. Zwei Detailfragen sind bewusst der Einzelprüfung vorbehalten und dort zu klären: (a) github braucht vermutlich zusätzlich `exec` für read-only `git -C`-Kommandos (status/diff/log) — Mapping hat nur MCP; (b) ob Subagent-`write`/`edit` außerhalb des Workspace-Roots technisch greift (knowledge → Obsidian, onboarding/update → Zielprojekte) — falls nein, greift M-5a-/Multi-Chat-Fallback und das ist zu dokumentieren.

**2. governance als migrierbare Rolle** — **Ja, eingeschränkt migrierbar.** Der Hauptteil der Governance-Arbeit (GCR-Reviews, Erkenntnis-Triage, Konfliktprüfung, Empfehlungen) ist Analyse + TaskResult — vollständig mit read/grep/glob/write + Mailbox-Scope abbildbar. Nicht abbildbar: die *Umsetzung* freigegebener Änderungen (Edits an AGENTS.md, Policies, Registry — erfordert Schreib-Scope auf `agent-system/**` bzw. `edit`). Da Governance-Umsetzung ohnehin nur nach Mensch-Freigabe läuft, ist ein mailbox-only-Profil für den Review-Betrieb ausreichend; Umsetzungs-Tasks laufen bis zur Welle-3-Einzelprüfung weiter im Chat-Agenten (Teilfunktions-Migration, durch Übergangs-Parallelbetrieb abgedeckt). Welle-3-Platzierung mit Einzelprüfung ist die richtige Vorsichtsmaßnahme — kein Grund, governance ganz auszunehmen.

### Verbindliche Umsetzungsbedingungen (bei Acceptance adapt)

- **B-7-1 Schreib-Scope-Spalte**: Die Tool-Mapping-Tabelle wird um eine verbindliche Spalte „Schreib-Scope (Pfad-Disziplin)" erweitert. Standard = mailbox-only. Dokumentierte Ausnahmen je Rolle: `documentation` → `docs/**` + README/CHANGELOG; `architect` → ADR-Ablageort (`docs/**` o.ä. bei Umsetzung festlegen); Welle-2-Rollen → projektspezifische Artefakt-Pfade; Welle-3 → je Einzelprüfung (inkl. Out-of-Repo-Pfade). Ohne diese Spalte sind documentation/architect in Welle 1 nicht arbeitsfähig.
- **B-7-2 allowed-tools als Platzhalter**: Im Template wird die fixe `allowed-tools`-Liste durch Platzhalter `<tool-set aus Mapping-Tabelle>` ersetzt — vermeidet Copy-Paste-Fehler (17 identische Profile trotz unterschiedlicher Mappings).
- **B-7-3 message-template-Verweis**: In der Mailbox-Abschluss-Klausel ergänzen: „TaskResult-Datei nach `agent-system/message-template.md`" (Parität zu kiaf-explore-Profil).
- **B-7-4 exec-Scope je Welle-2-Profil**: Der Grenzen-Abschnitt jedes Welle-2-Profils muss exec konkretisieren — erlaubt: Build/Test/Lint/lokale Kommandos; verboten: Git-Schreibaktionen, Deployments mit Produktivwirkung, Secret-/`.env`-Zugriffe, destruktive Kommandos. Zusätzlich: `database` → „keine produktiven DB-Verbindungen"; `devops` → „keine produktiven Deployments via exec".
- **B-7-5 Budget-Disziplin**: Der Adapter-Verweis in `agent-system/agents/<rolle>/AGENTS.md` je Rolle netto ≤ +3 Zeilen, Verweis-Form (keine Regel-Duplikation), Zeilenzahl nach Edit gegen 150/180-Limit prüfen (`instruction-budget-policy.md`).
- **B-7-6 Policy-Klarstellung**: In `subagent-orchestration-policy.md` Abschnitt Profil-Governance einen Satz ergänzen: „Profile, die im Rahmen eines freigegebenen Batch-Migrations-GCR nach dem Standard-Template angelegt werden, erfüllen die Einzel-GCR-Pflicht; Abweichungen vom Template/Tool-Mapping brauchen weiterhin eigene GCRs." (Die Datei ist bereits Affected File des GCR.)
- **B-7-7 Welle-3-Einzelprüfung dokumentiert**: Vor jeder Welle-3-Profilanlage wird die Konkretisierung (finale allowed-tools inkl. exakter MCP-Tool-Namen, Pfad-Scoping, Scope-Entscheid z.B. governance Review-only vs. Umsetzung) als kurze Notiz an diesen GCR angehängt oder als Mini-GCR geführt — bevor das Profil existiert.

## Related Files

- `agent-system/governance-change-requests/GCR-2026-10-25-007-batch-migration-subagent-profile.md` (Prüfgegenstand)
- `agent-system/governance-change-requests/GCR-2026-10-25-005-subagent-first-mailbox-paritaet.md` (Teil C — Rechtsgrundlage)
- `agent-system/subagent-orchestration-policy.md` (Migrationsmodell, Profil-Governance)
- `.agents/agents/kiaf-explore.md` (Referenzprofil)
- `agent-system/model-whitelist.md` (swe-2 freigegeben)
- `agent-system/agent-registry.md` (Vollzähligkeits-Prüfbasis: 17 migrierbare Rollen)

## Affected Files

- `agent-system/agents/governance/outbox/20261025-195300-from-governance-to-orchestrator-t-gov-007-taskresult.md`
- `agent-system/agents/orchestrator/inbox/20261025-195300-from-governance-to-orchestrator-t-gov-007-taskresult.md`

## Knowledge Routing

- agent-knowledge-wiki (optional): Learning „Migrations-Profile brauchen rollenspezifischen Schreib-Scope — mailbox-only reicht nur für reine Advisory-Rollen" — nach Mensch-Entscheid routbar; kein separater KnowledgeIngestRequest nötig, da im GCR verankert.

## Source / Evidence

- GCR-007 Zeilen 24–151 (Template, Wellenplan, Tool-Mapping, Verfahrensregeln)
- GCR-005 Zeilen 51–60 (Teil C Mensch-Amendment — verbindliches Migrationsmodell)
- `subagent-orchestration-policy.md` Zeilen 43–58 (Profil-Governance, Migrationsmodell)
- `agent-system/agents/documentation/AGENTS.md` (Hauptaufgaben: Dokumentation erstellen/pflegen → Repo-Schreibbedarf)
- `agent-system/agents/architect/AGENTS.md` (Always: ADR-Entwürfe erstellen → Repo-Schreibbedarf)
- `agent-system/agents/github/AGENTS.md` (git -C Pflicht → exec-Bedarf für lokale Git-Reads)
- `agent-system/agents/knowledge/AGENTS.md` (Obsidian-Pfad außerhalb Repo)
- `agent-system/agents/update/AGENTS.md` (Cross-Repo-Schreiben in Zielprojekte)
- `agent-system/model-whitelist.md` Zeile 28 (`swe-2` aktiv)
- `.agents/agents/kiaf-explore.md` (verifiziertes Referenz-Tool-Set read/grep/glob/write)

## Assumptions

- Assumption: Die fehlende Inbox-ReviewRequest war als Zustellung geplant; Aufgabe wurde über direkten User-Prompt erteilt. Im Quell-Framework ist direkte Bearbeitung erlaubt (Root-AGENTS.md, Arbeitsmodus) — kein Regelbruch, aber Abweichung vom Inbox-First-Ideal (siehe Abweichungen unten).
- Assumption: ADR-Ablageort für architect liegt unter `docs/` — bei Umsetzung B-7-1 exakt festlegen.
- Assumption: Subagent-`write`/`edit` kann prinzipiell außerhalb Workspace-Root schreiben (knowledge/onboarding/update betreffend) — unverifiziert, Einzelprüfung Welle 3.

## Open Questions

- an Mensch: Entscheid adopt/adapt/reject. Bei adapt: Gelten B-7-1 bis B-7-7 als angenommen?
- an Umsetzung (nach Freigabe): Soll `database` trotz B-7-4-Absicherung in Welle 2 bleiben oder wegen produktiver DB-Nähe nach Welle 3 verschoben werden? (Empfehlung: in Welle 2 belassen — im Quell-Framework primär DDL-/Schema-Dateien, kein Live-DB-Zugriff.)

## Risks

- **exec-Unscopbarkeit Welle 2** (mittel): Subagent könnte trotz Profil-Verbot Git-Schreibaktionen/Secrets via exec ausführen — Mitigation B-7-4 (explizite Verbotsliste je Profil) + QS-Pflicht Orchestrator; Restrisiko bewusst akzeptiert wie in Policy „allowed-tools = Durchsetzungsebene, Pfad-Disziplin = Verhaltenspflicht".
- **Out-of-Repo-Write Welle 3** (unklar): Falls Devin-`write` außerhalb Workspace nicht greift, sind knowledge/onboarding/update-Profile funktionslos → Mitigation: technische Vorab-Verifikation in Welle-3-Einzelprüfung, sonst dokumentierter Multi-Chat-Fallback.
- **Prozessabweichung**: ReviewRequest 20261025-233000-* wurde nicht in `agent-system/agents/governance/inbox/` zugestellt (Timestamp liegt zudem nach Erstellzeitpunkt 19:53). Review erfolgte auf Basis des GCR-Dokuments + Auftragsprompt. Für Audit-Konsistenz empfohlen: Orchestrator stellt die ReviewRequest nachträglich zu oder vermerkt direkte Prompt-Aktivierung im session-status.

## Recommended Next Step

1. Mensch: Entscheid über GCR-007 (Empfehlung: **Accepted adapt** mit B-7-1 bis B-7-7).
2. Bei Freigabe: Bedingungen in GCR-Sektion „Human Decision" eintragen; Umsetzung Follow-Up-Actions 1–5 mit B-7-x-Anpassungen (Schreib-Scope-Spalte, Template-Platzhalter, exec-Scoping, Policy-Satz).
3. Orchestrator: ReviewRequest-Zustellung nachholen oder Prompt-Aktivierung im Spawn-Log/session-status vermerken.
