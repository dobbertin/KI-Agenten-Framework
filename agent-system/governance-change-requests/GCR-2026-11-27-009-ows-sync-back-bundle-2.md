# GCR-2026-11-27-009 — OWS Sync-back Bundle 2 (volles Delta seit 2026-10-27)

## Metadaten

- **GCR-ID**: GCR-2026-11-27-009
- **Datum**: 2026-11-27
- **Status**: Accepted/Implemented/Verified — Umsetzung im selben Kontrolllauf; read-only Coverage-Verifikation T-EXP-003 und Validator 0/0
- **Proposed By**: Orchestrator Agent (Sync-back-Triage aus OWS)
- **Ursprung**: Mensch-Auftrag 2026-11-27: neueste OWS-Änderungen prüfen und übernehmen; Governance-Weg einhalten. Präzisierte Mensch-Entscheide im selben Chat: volles Delta seit 2026-10-27, autonomie-/sicherheitsrelevante Neuerungen **voll aktiv**, GCR-072–074 **sofort** übernehmen.
- **Priorität**: high
- **Human Approval Required**: Yes — Governance-Regeln, AGENTS.md, Subagent-Profile, Autonomie- und Schreib-Scope-Änderungen
- **Betroffene Dateien**: siehe §Umsetzungsumfang; projektspezifische OWS-Betriebsdetails werden nicht aktiv übernommen, sondern nur als generische/opt-in-Muster überführt.

## Problem / Befund

Das Quell-Framework hatte den Sync-Stand `GCR-2026-10-27-008`. In OWS wurden danach weitere Governance-Verbesserungen produktiv entwickelt und größtenteils menschlich freigegeben/umgesetzt. Ohne Sync-back verliert das Quell-Framework die erprobten Verbesserungen und zukünftige Projekte erben den älteren, weniger robusten Stand.

Besonders relevant: OWS `99_FrameworkVerbesserungen/` wurde nach 2026-10-27 nicht mehr vollständig nachgeführt; die aktuelle Wahrheit liegt primär in `agent-system/governance-change-requests/` und den Governance-TaskResults (`agents/governance/outbox`/`archive`).

## Inventar und Disposition

Legende: **adopt** = inhaltlich übernehmen; **adapt** = generalisiert/plattformneutral übernehmen; **exclude** = nicht übernehmen; **defer** = nicht in diesem Lauf.

| OWS-Quelle | Kurzbeschreibung | Status in OWS | Disposition im Quell-Framework |
|---|---|---|---|
| GCR-2026-10-31-031 | Parallel-Saturation-Modus, bis 10 unabhängige Aktivierungen, Spawn-Titel, Bundle-/Entscheid-Batch-Disziplin | Accepted/Implemented | **adopt** |
| GCR-2026-10-27-033 | verbindliche `coding-policy.md` für code-schreibende Agenten | Accepted/Implemented | **adopt** |
| GCR-2026-10-27-034 | Self-Spawn-/Delegations-Regime für Implementer-Profile | Accepted/Implemented | **adopt** |
| GCR-2026-10-28-035 | Entscheidungsklassen D-LOW/D-MED/D-HIGH, Decision Log | Accepted/Implemented | **adopt** |
| GCR-2026-10-29-036 | `kiaf-frontend` self-spawnable | Accepted/Implemented | **adopt** |
| GCR-2026-10-29-037 | Entscheidungs-Briefings in Alltagssprache | Accepted/Implemented | **adopt** |
| GCR-2026-10-29-038 | neue Rolle `persona` + Subagent-Profil | Accepted/Implemented | **adopt** |
| GCR-2026-10-30-039 | Feature-Hoheit Mensch + Security-/CVE-Prüfpflicht bei Code | Accepted/Implemented | **adopt** |
| GCR-2026-10-30-040 | bounded Live-Ops für `kiaf-devops` (Klasse S) | Accepted/Implemented | **adapt** — nur als generisches, projekt-aktivierbares Ops-Regime; keine OWS-Host-/SSH-Freigaben im Quell-Framework |
| GCR-2026-10-30-041 | UI-Testregime: e2e-Gate + persona-Screenshot-Sichtprüfung | Accepted/Implemented | **adapt** — projektneutral-konditional formuliert |
| GCR-2026-11-05-042 | Session-Grenzen, Spawn-Freeze, Session-Plan, Status-Rotation, Kontext-Budget | Accepted/Implemented | **adopt** |
| GCR-2026-11-16-043 | eingeschränkte MED-Autonomie in Subdomains mit Melde-/Veto-Regime | Accepted/Implemented | **adopt** |
| GCR-2026-11-16-044 | DelegationRequest-Protokoll für Fachagenten an Orchestrator | Accepted/Implemented | **adopt** |
| GCR-2026-11-16-045 | tmp-Helper-Regime für Host-Artefakte | Accepted/Implemented | **adapt** — nur im optionalen Server-/Live-Ops-Kontext, keine aktive Host-Regel im Quell-Framework |
| GCR-2026-11-16-046 | Pflicht-Budget-Check in GCR-Entwurf/Review | Accepted/Implemented | **adopt** |
| GCR-2026-11-16-047 | operator-Nachpflege-Glied lockerer einordnen | **Rejected** | **exclude** |
| GCR-2026-11-16-048 | Agent-Registry-Kompaktierung und Budget-Disposition | Accepted/Implemented | **adopt** |
| GCR-2026-11-16-049 | verbindliche Dev-Chain je Feature/Stack | Accepted/Implemented | **adapt** — generische Delivery-/Betriebs-Nachweiskette ohne OWS-Admin-UI-Annahmen |
| GCR-2026-11-16-050 | Update-Festigkeit als Reviewer-Prüfpunkt | Accepted/Implemented | **adapt** — artefakt-/upstream-basiert, ohne OWS-Runbook-Pfade |
| GCR-2026-11-23-051 | Skill-Regime: Kandidatenweg, Skill-Index, Assignment-Referenz, Bau-Regeln | Accepted/Implemented | **adopt** |
| GCR-2026-11-23-052 | neue Rolle `pm` + Subagent-Profil `kiaf-pm` | Accepted/Implemented | **adopt** |
| GCR-2026-11-23-053 | Parallelität-by-default als Orc-Prinzip | Accepted/Implemented | **adopt** |
| GCR-2026-11-23-054 | GCR-Template an De-facto-Format angleichen | Accepted/Implemented | **adopt** |
| GCR-2026-11-23-055 | Session-Handoff-Ökonomie | **Draft, nicht freigegeben** | **exclude/defer** |
| GCR-2026-11-23-056 | Auslagerung `agent-communication-policy` in `message-catalog`/`message-routing-policy` | Accepted/Implemented | **adopt** |
| GCR-2026-11-23-057 | mechanische Alltagssprache-Gegenprobe | Accepted/Implemented | **adopt** |
| GCR-2026-11-23-058 | Subagent-Profil `kiaf-knowledge` mit bounded Obsidian-Write-Scope | Accepted/Implemented | **adopt** — Vault-Pfad auf KI-Agenten-Framework substituiert |
| GCR-2026-11-23-059 | Session-Start-Inventur geparkter Assignments/Entscheide | Accepted/Implemented | **adopt** |
| GCR-2026-11-26-060 | Ziel-/Weg-Entscheid-Trennung inkl. Berichts-/Veto-Regime | Accepted/Implemented | **adopt** |
| GCR-2026-11-26-061 | session-status-Umbau: Index-Kopf, Durable-Sweep, Rotation | Accepted/Implemented | **adopt** |
| GCR-2026-11-26-062 | Wiki-Lese-Regime explizit | Accepted/Implemented | **adopt** |
| GCR-2026-11-26-063 | Knowledge-Agent Append-Semantik für `log.md`/`index.md` | Accepted/Implemented | **adopt** |
| GCR-2026-11-26-064 | Referenz-Anker-Stichprobe als Turnus-Punkt | Accepted/Implemented | **adopt** |
| GCR-2026-11-26-065 | Endwellen-Sequenz beim Orc-Handoff | Accepted/Implemented | **adopt** |
| GCR-2026-11-26-066 | Wiki-Lese-Standardklausel in Rollen-AGENTS.md | Accepted/Implemented | **adopt** |
| GCR-2026-11-27-067 | Op-Tag-Katalog für `wiki/log.md` inkl. `note`-Serie | Accepted/Implemented | **adopt** |
| GCR-2026-11-27-068 | Wiki-Lese-Standardklausel in kiaf-Profilen | Accepted/Implemented | **adopt** |
| GCR-2026-11-27-069 | Split der OWS-`server-operations-policy` | Accepted/Implemented | **exclude active** — OWS-spezifische Betriebs-Policies; allenfalls später als Template-Einzelbewertung |
| GCR-2026-11-27-070 | Wiki-Snapshot-Seite im Ingest-Turnus | Accepted/Implemented | **adopt** — projektneutral als Snapshot-Konvention |
| GCR-2026-11-27-071 | Append-Mechanik für nicht-versionierte Vault-Logs | Accepted/Implemented | **adopt** — Vault-Pfad substituiert |
| GCR-2026-11-27-072 | Begriff „Sessions" bei Beleg-Schwelle präzisieren | Approved, OWS-IMPL ausstehend | **adopt now** (ausdrückliche Mensch-Freigabe im Sync-Auftrag) |
| GCR-2026-11-27-073 | Self-Spawn-Regime kanonisch klären; Registry als Whitelist-SSOT | Approved, OWS-IMPL ausstehend | **adopt now** |
| GCR-2026-11-27-074 | Spawn-Autorität Rollen-vs-Adapter, Option C Hybrid | Approved, OWS-IMPL ausstehend | **adopt now** |

## Regel-Vorschlag / Umsetzungsumfang

1. **Autonomie-/Entscheidungsregime**: `decision-classification-policy.md`, `decision-log.md`, D-Tags im Message-Template, MED-/WEG-Melde- und Veto-Mechanik, Root-/Orchestrator-Verweise.
2. **Subagent-Regime**: Wave-2/3-Profilbestand (`backend`, `database`, `devops`, `frontend`, `governance`, `test`, `persona`, `pm`, `knowledge`), Self-Spawn, DelegationRequest, Spawn-Autoritäts-Klarstellung, Parallel-Saturation/Parallelität-by-default.
3. **Kommunikations-Split**: `agent-communication-policy.md` verschlanken; `message-catalog.md` und `message-routing-policy.md` neu.
4. **Session-Kontinuität**: Kontext-Budget, Session-Plan, Status-Rotation, geparkte Assignments, Referenz-Anker-Stichprobe, Endwellen-Sequenz.
5. **Wissen/Wiki**: Wiki-Lese-Regime, Wiki-Klauseln in Rollen/Profilen, KA-Append-Semantik, Op-Tags, Wiki-Snapshot, append-only Vault-Log-Schreibmechanik.
6. **Engineering-/Governance-Qualität**: Coding Policy, Security-/CVE-Prüfung, UI-Test-Regime konditional, Update-Festigkeit, Budget-Check, GCR-Template, Skill-Regime inkl. `skill-index.md`.
7. ** neue Rollen**: `persona` und `pm` inkl. Mailbox-Struktur, Rollen-AGENTS.md, Registry und Subagent-Profilen.
8. **Projektneutralisierung**: OWS-Pfade werden durch KI-Agenten-Framework-Pfade oder projektneutrale Platzhalter ersetzt; OWS-Live-Ops-/midPoint-/NUC-/Dell-/admin-ui-Details werden nicht aktiv übernommen.

## Risiken bei Änderung

- Große, kohärente Edit-Welle über viele Governance-Dateien; Risiko inkonsistenter Referenzen. Mitigation: mechanische Referenz-/Drift-Checks, Skill-Mirror-Checks, Projektbegriff-Scan.
- Autonomie-Erweiterungen (MED/WEG, Self-Spawn, Knowledge-Write-Scope) erhöhen Handlungsfähigkeit der Agenten. Mitigation: harte Subdomain-Liste, Decision Log, Veto/`revoked`, Child-Log, keine Git-Schreibrechte für Subagents, bounded Vault-Scope.
- Wave-2/3-Profile werden aktiv, obwohl Produktiv-Verifikation im Quell-Framework noch aussteht. Mitigation: Profile sind tool-/scope-begrenzt; erste Nutzung als Pilot im Spawn-Log vermerken.

## Risiken bei Nicht-Änderung

- Quelle bleibt dauerhaft hinter dem erprobten OWS-Stand zurück.
- Erprobte Schutzmechanismen (Mailbox, Session-Budget, Skill-Governance, Wiki-Regime, Decision Log) fehlen in zukünftigen Projekten.
- Die Sync-Lücke wird mit jeder weiteren OWS-Governance-Runde schwerer rückholbar.

## Human Decision

- [x] **Freigabe volles Delta seit 2026-10-27** — Mensch-Entscheid im Chat 2026-11-27.
- [x] **Autonomie-/sicherheitsrelevante Neuerungen voll aktiv übernehmen** — Mensch-Entscheid im Chat 2026-11-27.
- [x] **GCR-072 bis 074 sofort übernehmen** — Mensch-Entscheid im Chat 2026-11-27.

Einschränkung der Freigabe: OWS-projektspezifische Host-, Pfad- und Fachdomänen-Details werden nicht wörtlich aktiv übernommen; sie werden nur überführt, soweit sie framework-generalisiert werden können.

## Follow-Up Actions

1. Umsetzung der oben genannten Dateien und Profile.
2. Mirror-Drift-Check `.agents/agents/` ↔ `.devin/agents/` und `.agents/skills/` ↔ `.windsurf/skills/`.
3. Repo-weiter Scan auf OWS-spezifische Reste in aktiv übernommenen Regeldateien.
4. Sync-Log und `docs/current-framework-status.md` aktualisieren.
5. Session-Status und Knowledge-/Self-Improvement-Prüfung abschließen.

## Verifikation (T-EXP-003)

Read-only Verifikations-Spawn 2026-11-27 (`agent-system/agents/explore/inbox/20261127-154014-from-orchestrator-to-explore-taskassignment-texp003-ows-sync-verification.md`). Ergebnis: Coverage-Matrix über OWS-GCR-031 und 033–074 vollständig; Kernregime framework-generisch korrekt; kein aktives Projekt-Leakage; Mirror-Parität ok.

Nachzug-Befunde und Behandlung:

- **A1 tmp-Helper-Regime (OWS-GCR-045)**: generisches `<tmp>/<task-id>-*`-Muster wurde in `agent-system/server-operations-policy-template.md` ergänzt.
- **A2 README-Status-Drift**: Agenten-/Profilzahlen aktualisiert.
- **A3 Framework-Status-Drift**: Parallelitäts-Regime und offene Punkte aktualisiert.
- **A4 Leakage-Scan**: sauber; Treffer nur in historischen/journalistischen Artefakten.
- **A5 Mirror-Parität**: `.agents/agents/` ↔ `.devin/agents/` 17/17; Skills synchron.
