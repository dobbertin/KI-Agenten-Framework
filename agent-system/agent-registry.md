# Agent Registry

Budget: ≤200 Zeilen (nicht-leer, `Measure-Object -Line`); Ist nach Kompaktierung: 64 — Format/Budget/Disposition: GCR-2026-11-16-048

## Purpose

This file lists all known agents and their responsibilities. Every agent must know that other specialist agents exist. Before acting outside its own responsibility, an agent must check this registry and involve the appropriate agent.

## Agents

Jeder Eintrag trägt `chain-role` — Rollen-Slot der Ketten-Matrix (Definitionen + Besetzungsregeln: `agent-system/agent-workflow-chains.md` §Rollen; Liste = Multi-Role). Singletons (Orchestrator, Governance) sind in Ketten direkt benennbar. Mailbox-Konvention: `agent-system/agents/<Mailbox>/inbox/` — die Spalte nennt nur das Verzeichnis (verifiziert T-GOV-069, 2026-11-16).

| Agent | chain-role | Mailbox | Kern-Rolle | Use when (Stichworte) |
|---|---|---|---|---|
| Orchestrator | `koordinator` | `orchestrator` | Koordination, Status, Routing, nächster Agent, Eskalation an den Menschen | task ownership unclear · multiple agents involved · status summary · next step selection |
| Architect | `designer` | `architect` | Architektur, technische Optionen, Architekturentscheide, ADR-Vorbereitung, System-Folgen | architecture impact · technical direction unclear · data model / component boundaries unclear |
| KI-Governance | `governance` | `governance` | Gatekeeper Regelqualität: GCRs, AGENTS.md-/Workflow-Konsistenz, kontrollierte Agentenverbesserung, Erkenntnis-Triage, Skill-Governance | rules conflict · workflow / AGENTS.md change · agent improvement needs review · insight triage · root-relevant knowledge evaluation |
| Knowledge | `wissen` | `knowledge` | Obsidian LLM-Wiki: ingest, query, lint, index.md-/log.md-Pflege | durable knowledge discovered · wiki update · knowledge routing unclear · source ingest |
| Frontend | `implementer` | `frontend` | UI, UX, Frontend-Architektur und -Implementierung | UI-/UX-Arbeit · Frontend-Code |
| Backend | `implementer` | `backend` | APIs, Backend-Logik, Services, Integrationen | API-/Service-Arbeit · Integrationen |
| Database | `implementer` | `database` | Datenmodell, Migrationen, Indizes, Datenintegrität | Schema-/Migrations-Arbeit · Datenintegrität |
| Reviewer | `qs-plan-reviewer` | `reviewer` | Plan-Review, 4-Augen-Review vor Implementierung | Plan-/Konzept-Review · pre-implementation review |
| Code Reviewer | `qs-code-reviewer` | `code-reviewer` | Code-Review: Maintainability, Correctness, Coding-Standards | Code-Review · Diff-Prüfung |
| Security | `qs-security` | `security` | Security-Review, Authentication, Authorization, Angriffsflächen, Secure Defaults | security impact · auth · attack surface |
| DSGVO | `qs-dsgvo` | `dsgvo` | Privacy-Review: personenbezogene Daten, Zweckbindung, Retention-/Lösch-Fragen | personal data / personenbezogene Daten · purpose limitation · retention / deletion |
| Documentation | `doku` | `documentation` | Dokumentation (user-facing + technisch) | docs · README / Runbooks |
| Test | `tester` | `test` | Teststrategie, unit/integration/e2e, Regression, Abnahmekriterien | tests · acceptance criteria · regression checks |
| DevOps | `operator`, `implementer` | `devops` | Build, Deployment, CI/CD, Umgebungen, Secrets-Handling, Monitoring | deploy · CI/CD · environments · monitoring |
| GitHub | `operator` (Repo-Ops) | `github` | Git-Hygiene, Repo-Governance, Issues, PRs, Releases, Branch-Protection/Rulesets | git hygiene · issues / PRs / releases · branch protection |
| Onboarding | `implementer` | `onboarding` | Framework-Onboarding (Greenfield/Brownfield), Projekt-Anpassungen, `.framework-source.md`, `99_FrameworkVerbesserungen/` | new project onboarding · existing project integration · framework sync setup |
| Update | `implementer` | `update` | Versionierte Framework-Updates (Quelle→Projekt), Update-Pakete `framework-updates/update-vX.Y.md`, Vier-Klassen-Manifest, sync-log | versioned framework update · update package / trigger prompt |
| License | `qs-license` | `license` | Lizenz-Compliance/-Audit: Copyleft (AGPLv3/GPLv3/LGPL), Attribution/License-Notices, Paket-Modell, Lizenz-Matrix | license check · commercial distribution / packaging · copyleft risk · license compatibility · attribution obligations · package model compliance |
| kiaf-explore (Subagent) | `—` (kein Ketten-Slot) | `explore` + `kiaf-explore` (s. Sondervermerke) | Read-only Recherche-Worker, vom Orchestrator per `run_subagent` delegiert, eigene Mailbox | risikoarme Recherche-/Konsistenzprüfungs-Tasks an Subagent · nur Orchestrator-spawnbar |
| PM / kiaf-pm (Subagent) | `—` (kein Ketten-Slot) | `pm` | Read-only-/Report-only Status-/Lese-Assistent des Orc: PM-Status-Report (Bird-View, fixe Taxonomie + Beleg-Pflicht, `docs/projekt-status.md`) + generischer Lese-Offload — beschreibt, steuert nicht | status report „wo stehen wir" · lese-offload / dicke akten verdichten · nur Orchestrator-spawnbar |
| Persona | `qs-persona` (bedingtes Schutz-Glied bei UI-Artefakten, GCR-038) | `persona` | UX-Simulations-Worker: Persona-Prüfung von UI-Artefakten, Friction-Reports, Screenshot-Sichtprüfung (Auftragsmodus GCR-041) | UX-Simulation / Persona-Prüfung von UI-/Design-Artefakten · Screenshot-Sichtprüfung e2e-PNGs |
| Marketing | `implementer` (Marketing-Artefakte) | `marketing` | Marketing-/Kommunikations-Spezialist: Konzept, Texte, Recherche, Abnahme-Pakete — R0 Zielauftrag statt Mikromanagement, Ehrlichkeits-Disziplin, Publish = Mensch (GCR-2026-12-14-092, adaptiert) | marketing assets · text/konzept · kampagnen-recherche · abnahme-paket |

## Sondervermerke

- **License Agent — Status:** vorbereitet, wartet auf menschliche Freigabe — Details: GCR-2026-08-22-002.
- **explore / kiaf-explore** (Befund F-048-2, geklärt T-GOV-069): **eine Entität** — das Subagent-Profil `kiaf-explore` (`.agents/agents/kiaf-explore.md`); ein separater `explore`-Chat-Agent existiert nicht (kein Profil, keine AGENTS.md, kein outbox). Zwei Mailbox-Verzeichnisse: kanonisch `agents/kiaf-explore/` (Profil + AGENTS.md, inbox/outbox/archive); de facto nutzt der Orchestrator seit T-EXP-003 `agents/explore/` als Zustell-Inbox (nur inbox/archive). TaskResults laufen kanonisch über `kiaf-explore/outbox` → `orchestrator/inbox`. Konsolidierung offen — bis dahin: Zustellung `explore/inbox/`, Antwortweg `kiaf-explore/outbox`.
- **pm / kiaf-pm** (Neu-Rolle, GCR-2026-11-23-052 Option A): kein Migrations-Fall — kein bestehender Chat-Agent; Mailbox `agents/pm/` (OQ-4, Rollenname ohne `kiaf-`-Präfix; `kiaf-explore`-Sonderfall bleibt dokumentierte Ausnahme). Profil-Sichtbarkeit greift erst bei Session-Start (R5); erster produktiver Spawn = Pilot-Vermerk im Spawn-Log (Beobachtung Grenz-Disziplin).
- **knowledge / kiaf-knowledge** (Migrations-Fall Welle 3, GCR-2026-11-23-058 **Option A**, Mensch-Entscheid 2026-11-26): das Subagent-Profil ist der **Laufzeit-Adapter derselben Rolle knowledge** — `agent-system/obsidian-write-policy.md` („nur der Knowledge Agent darf Obsidian direkt ändern") greift unverändert, **keine Fremd-Agenten-Ausnahme nötig**. Mailbox `agents/knowledge/` wiederverwendet (Migrationsmodell Regel 2); `chain-role` bleibt `wissen`. Erster Out-of-Repo-Schreib-Scope (Vault nicht git-versioniert — Pfad-Disziplin ist Verhaltenspflicht im Profil); bounded Write-Scope-PoC (`wiki/_poc-write-test.md`), Profil-Sichtbarkeit (R5) und Produktiv-Verifikation ausstehend — PoC-Fehlschlag = Option-B-Fallback (Prep-/Lese-Profil).
- **Adoptions-/Wellen-Historie (Verweis-Form):** kiaf-explore regulärer Subagent — Details: GCR-2026-10-25-003 (PoC T-POC-001 / GCR-001, Design `docs/poc-subagent-orchestrierung-design.md`); kiaf-persona Adoption — Details: GCR-2026-10-29-038 (Pilot-Beleg T-021i); Migrations-Wellen 1/2 — Details: GCR-2026-10-25-007 / GCR-2026-10-25-018 (GCR-Dateien = Historie-SSOT).
- **Nicht migrierbar** (GCR-018, M-5): `orchestrator` (Parent-Rolle — `run_subagent`/`read_subagent` in Subagents disabled), `onboarding` (`ask_user_question`-Pflicht). **Welle 3** (nicht migriert): `github`, `update` — Details: `agent-system/subagent-orchestration-policy.md` §Migrationsmodell; `knowledge` migriert (GCR-2026-11-23-058 Option A, s. Sondervermerk oben).
- **marketing / kiaf-marketing** (Neu-Rolle, GCR-2026-12-21-010, adaptiert aus OWS GCR-2026-12-14-092): kein Migrations-Fall — neuer Fachagent mit Zielauftrag-Autonomie (R0), eigener Mailbox `agents/marketing/`, Rollen-AGENTS.md + 3-Wege-Profilen. Grenzen: kein Produkt-/Code-Touch außerhalb deklarierten Marketing-Scope, keine Git-/GitHub-/Live-Ops-Rechte, nicht self-spawnable, Publish = Mensch. Erster produktiver Spawn = Pilot-Vermerk im Spawn-Log (R5).

## Subagent-Profile (`kiaf-*`)



**Spawn-Autorität-SSOT:** die Subagent-Profil-Tabelle unten ist die deklarierte SSOT dafür, welche Rolle spawnfähig ist, ob sie `self-spawnable` ist und ob Live-Ops bounded delegiert ist. Rollen-AGENTS.md und Profil-Adapter tragen nur Status-Token; Regime-Details bleiben in `agent-system/subagent-orchestration-policy.md`. Abweichungen sind Drift-Befunde.
Subagent-Profile (Devin Custom Subagents / ZCode-Profile) erhalten einen Registry-Eintrag und eine eigene Mailbox wie Fachagenten. Ablage: 3-Wege-Spiegel `.agents/agents/` (kanonisch) + `.devin/agents/` (byte-identischer Mirror) + `.zcode/agents/` (fachlich synchron mit ZCode-Frontmatter + Einheits-Pin). Aktivierung nur durch den Orchestrator via `run_subagent` (Devin) bzw. `Agent`/`SendMessage` (ZCode). Regeln: `agent-system/subagent-orchestration-policy.md`. Profil-Template: `agent-system/subagent-profil-template.md` — kanonische Rollen-Definition bleibt `agent-system/agents/<rolle>/AGENTS.md`.

|| Profil | Rolle (Mailbox) | Schreib-Scope | Migration |
|---|---|---|---|---|
|| kiaf-explore | kiaf-explore | mailbox-only | produktiv (GCR-003) |
|| kiaf-code-reviewer | code-reviewer | mailbox-only | Welle 1 (GCR-007) — Produktiv-Verifikation ausstehend |
|| kiaf-reviewer | reviewer | mailbox-only | Welle 1 (GCR-007) — Produktiv-Verifikation ausstehend |
|| kiaf-documentation | documentation | mailbox + `docs/**`, README, CHANGELOG | Welle 1 (GCR-007) — Produktiv-Verifikation ausstehend |
|| kiaf-dsgvo | dsgvo | mailbox-only | Welle 1 (GCR-007) — Produktiv-Verifikation ausstehend |
|| kiaf-security | security | mailbox-only | Welle 1 (GCR-007) — Produktiv-Verifikation ausstehend |
|| kiaf-architect | architect | mailbox + `docs/**` (ADR-Ablage) | Welle 1 (GCR-007) — Produktiv-Verifikation ausstehend |
|| kiaf-license | license | mailbox-only | Welle 1 (GCR-007) — Produktiv-Verifikation ausstehend |
|| kiaf-backend (self-spawnable) | backend | mailbox + eigene Inbox (`DelegationAssignment`) + Produkt-Code (Affected Files) | Welle 2 (GCR-018) — Produktiv-Verifikation + Runtime-Sichtbarkeit ausstehend |
|| kiaf-frontend (self-spawnable) | frontend | mailbox + eigene Inbox (`DelegationAssignment`) + UI-Code (Affected Files) | Welle 2 (GCR-018) — Produktiv-Verifikation + Runtime-Sichtbarkeit ausstehend |
|| kiaf-database | database | mailbox + Schema/Migrationen (Affected Files) | Welle 2 (GCR-018) — Produktiv-Verifikation + Runtime-Sichtbarkeit ausstehend |
|| kiaf-test | test | mailbox + Tests (Affected Files), `exec` nur lokal | Welle 2 (GCR-018) — Produktiv-Verifikation + Runtime-Sichtbarkeit ausstehend |
|| kiaf-devops (self-spawnable) | devops | mailbox + eigene Inbox (`DelegationAssignment`) + Deploy-Artefakte/`docs/` (Affected Files), `Live-Ops: bounded` (Klasse S, GCR-2026-10-30-040) | Welle 2 (GCR-018) — Produktiv-Verifikation + Runtime-Sichtbarkeit ausstehend |
|| kiaf-governance | governance | mailbox + `agent-system/governance-change-requests/`, nur Vorbereitung | Welle 2 (GCR-018) — Produktiv-Verifikation + Runtime-Sichtbarkeit ausstehend |
|| kiaf-persona | persona | mailbox-only | Adoption GCR-038 |
|| kiaf-pm | pm | mailbox + `docs/projekt-status.md` (scoped-write, GCR-052 OQ-1a) | Neu-Anlage GCR-2026-11-23-052 — Produktiv-Verifikation + Profil-Sichtbarkeit (R5) ausstehend |
|| kiaf-knowledge | knowledge | mailbox + Obsidian-Vault `D:\Dokumente\Obsidian\KI-Agenten-Framework\wiki\**` + `wiki\index.md` + `wiki\log.md` + `raw\inbox\` (nur neue Dateien) — Option A, Mensch-Entscheid 2026-11-26 | Welle 3 (GCR-2026-11-23-058) — Produktiv-Verifikation + Profil-Sichtbarkeit (R5) + Write-Scope-PoC (`wiki/_poc-write-test.md`) ausstehend |
|| kiaf-marketing | marketing | mailbox + deklarierte Marketing-Artefakt-Ordner (Affected Files im TaskAssignment) | Neu-Anlage GCR-2026-12-21-010 (adaptiert aus OWS GCR-2026-12-14-092) — Produktiv-Verifikation + Profil-Sichtbarkeit (R5) ausstehend |

**Self-Spawn-Regime** (GCR-2026-10-27-034, Profil-Erweiterung GCR-2026-10-29-036): `self-spawnable`-Profile (`kiaf-backend`, `kiaf-devops`, `kiaf-frontend` — 3 Profile) dürfen Kinder des eigenen Profils spawnen — Regelwerk `agent-system/subagent-orchestration-policy.md` §Delegierte Spawns / Self-Spawn-Regime; `DelegationAssignment` liegt im Schreib-Scope der eigenen Rollen-Inbox. **Pilot-Vermerk:** der erste produktive `kiaf-frontend`-Self-Spawn gilt als Pilot-Einsatz (session-status-Vermerk beim ersten Auftreten; E-5-Vorbedingung für frontend per Mensch-Entscheid 2026-10-29 aufgehoben).

## Auslagerungs-Disposition (GCR-048 B3 — deklariert, nicht aktiv)

Gilt nur bei erneuter Budget-Überschreitung (>200 nicht-leer nach dieser Kompaktierung). Reihenfolge: (1) Subagent-Profil-Tabelle → eigene Datei (z. B. `agent-system/agent-registry-subagents.md`) oder `subagent-orchestration-policy.md`-Anhang; (2) historische Vermerke → Verweis-Form bzw. GCR-Archiv (GCR-Dateien = Historie-SSOT); (3) Split Kern-Registry (Rollen + Mailbox + chain-role) vs. erweiterte Metadaten.

## Rule

If another agent is better suited for a task, create a message for that agent.

Use:

`agent-system/message-template.md`
