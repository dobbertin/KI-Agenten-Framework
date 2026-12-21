# GCR-2026-12-21-010 — OWS Sync-back Bundle 3 (volles Delta seit 2026-11-27)

## Metadaten

- **GCR-ID**: GCR-2026-12-21-010
- **Datum**: 2026-12-21
- **Status**: Accepted/Implemented — Mensch-Entscheid im Chat 2026-12-21 („Übernimm die Verbesserungen"); Umsetzung im selben Kontrolllauf
- **Proposed By**: Orchestrator Agent (Sync-back-Triage aus OWS via 3 read-only Explore-Spawns)
- **Ursprung**: Mensch-Auftrag 2026-12-21: OWS-Neuerungen prüfen und übernehmen. Präzisierung des Umfangs wie GCR-008/009: generisches Delta voll aktiv übernehmen; OWS-projektspezifische Details (midPoint/Authentik/NUC/admin-ui/website/marketing-Aktivdetails/Live-Ops-Host-Zugriffe) nicht wörtlich übernommen, nur als generische/opt-in-Muster überführt.
- **Priorität**: high
- **Human Approval Required**: Yes — Governance-Regeln, Root-AGENTS.md, Subagent-Profile, Plattform-/Budget-Änderungen
- **Betroffene Dateien**: siehe §Umsetzungsumfang

## Problem / Befund

Letzter Sync-back war GCR-2026-11-27-009 (deckte OWS-GCR-031–074). In OWS entstanden danach 23 neue GCRs (075–097) plus strukturelle Neuerungen: ZCode als dritte gleichrangige Plattform (GCR-082/083), Zeichen-basierte Budgets + Skript-Baukasten + Decision-Log-Monatsdateien + Mailbox-Audit-Flip + Tool-Härtung + Frontier-Mensch-Relay (GCR-097 a–f), Skill-Lebenszyklus (093), QS-Spawn-Only (094), Trivial-Änderungs-Regime (096), PM-Checkpoint-Katalog (075), raw/inbox-Provenienz-Semantik (078), Git-Freigabe-Klärung (080), Drei-Versuche-Präzisierung (084), Scanner-Gate-Fehlalarm-Regime (085), Marketing-Rolle (092), Decision-Kalibrierungs-Lern-Log, Backlog-Archiv-Konvention (077). Ohne Sync-back bleibt das Quell-Framework hinter dem erprobten OWS-Stand zurück.

## Inventar und Disposition

Legende: **adopt** = inhaltlich übernehmen; **adapt** = generalisiert/plattformneutral übernehmen; **exclude** = nicht übernehmen.

| OWS-Quelle | Kurzbeschreibung | Status in OWS | Disposition |
|---|---|---|---|
| GCR-075 | PM-Checkpoint-Trigger-Katalog Orc-seitig + Bündelungs-Deckel | Implemented | **adapt** — Katalog als SSOT in `agents/pm/AGENTS.md` (Framework hat nur eine Liste, kein Drift-Risiko) |
| GCR-076 | GF-UI-Kuratierung | Implemented | **exclude** (projektspezifisch, admin-ui) |
| GCR-077 | Improvement-Backlog-Split-Konvention (Monats-Archiv, ≥2-Belege über Archiv-Grenze) | Accepted/Implemented | **adopt** — Regeltext übernommen, kein Sofort-Split (Backlog klein); IB-001 als durch Byte-Umstellung gelöst vermerkt |
| GCR-078 | raw/inbox-Provenienz-Semantik (Neuanlage ≠ Verarbeitungsstatus, SHA256-Match-Quote, Immutabilität + Neuanlage-Ausnahme) | Accepted/Implemented | **adopt** — `knowledge-preservation-policy.md` §Raw-Source-Snapshot + `obsidian-write-policy.md` |
| GCR-079 | Testobjekt-Autonomie + maschinenprüfbare Live-Ops-Freigabe-Token | Accepted/Implemented | **adapt** — Token-Format `key: allowed(<scope>)` generisch in `message-template.md` + `server-operations-policy-template.md`; midPoint-Aktivdetails ausgeschlossen |
| GCR-080 | `Git-Freigabe:` delegiert nur Multi-Chat-Fachagenten; Subagent-Assignments nur Standardform `none (Orc-Zentralcommit)`, ungültiger Wert = Assignment-Fehler → blocked | Accepted/Implemented | **adopt** — `git-delegation-policy.md` + `message-template.md` |
| GCR-081 | Output-Artefakt Live-Playwright | Implemented | **exclude** (projektspezifisch); Kern in GCR-090 mitübernommen |
| GCR-082 | ZCode-Harness-Kodifizierung: 3-Wege-Profil-Spiegel, Einheitsmodell-Pin + thoughtLevel high, Hot-Reload, Tool-Mapping, Plattform-Gleichrangigkeit, `injectAgentsMd` | Accepted/Implemented | **adopt/adapt** — `docs/platform-compatibility.md`, `subagent-orchestration-policy.md` (3-Wege-Mirror + Tool-Mapping), `model-whitelist.md` (ZCode-Einheitsmodell-Regime, Devin-Pins Devin-spezifisch), `preflight-checklist.md` (3-Wege-Drift-Check), Root-AGENTS.md, `.zcode/`-Mirror (17→18 Profile), `install-framework.ps1 -Platform zcode` |
| GCR-083 | B1 Live-Ops-Kanal-Vorprüfung vor Spawn (generisch) + B2 DevOps-SSH-ZCode (projektspezifisch) | Accepted/Implemented | **adapt** — B1 als Spawn-Regel + Preflight-Absatz; B2 ausgeschlossen (Host-/SSH-Details) |
| GCR-084 | Drei-Versuche-Recherche-Regel: abgewandelte Ansätze zählen voll, Pflicht-Stopp, Gate-Reihenfolge Wiki First → externe Recherche | Accepted/Implemented | **adopt** — `research-and-escalation-policy.md` + `coding-policy.md` (Echo) |
| GCR-085 | Scanner-Gate-Fehlalarm-Regime: Pflicht-Triage B1, scan-fixture-Marker 90 Tage B2, Commit-Blockade-Eskalation/Mensch-Gate bei Suppression B3, Neustart-Nachwelle mit frischem Secret-Scan B4 | Accepted/Implemented | **adopt** — `coding-policy.md` (B1–B2), `git-delegation-policy.md` (B3), `session-continuity-policy.md` (B4); Mimosa-/NUC-Beispiele neutralisiert |
| GCR-086 | `-CheckOnly`-Evidenz-Rekonstruktions-Modus (read-only Re-Run) | Implemented | **exclude als Regeltext** (projektspezifisch laut eigener Klassifizierung); Muster als KIR-Kandidat registriert (sync-log) |
| GCR-087 | AK-Shell-Vollformen Klasse A+ | Deferred | **exclude** (authentik/NUC) |
| GCR-088 | Blueprint-Kopplungs-Paritäts-Gate (Host↔HEAD-Hash-Parität vor Applies) | Accepted/Implemented | **adapt** — generischer Paritäts-Satz in `server-operations-policy-template.md`; Blueprint-Mechanik ausgeschlossen |
| GCR-089 | Blueprint-Transport-Pflichtfolge Worker-Restart | Accepted/Implemented | **exclude** (authentik-Mechanik) |
| GCR-090 | Evidenz nie in Runner-eigenen Output-Verzeichnissen (`test-results/` wird je Lauf geleert) | Implemented | **adopt** — `message-template.md` §Source/Evidence + `server-operations-policy-template.md` |
| GCR-091 | Temporäre Gate-Mitgliedschaft als deklarierte Ausschnittsform (geringst-privilegiert, purpose, Rückbau im Ticket) | Implemented | **adapt** — Prinzip in `message-template.md` (Token-Format) + `server-operations-policy-template.md`; midPoint-Bezug ausgeschlossen |
| GCR-092 | Neue Rolle marketing (+ Profil, Mailbox, Registry) | Implemented | **adopt** — Rolle + Profil + Mailbox + Registry-Eintrag; Inhalte framework-adaptiert (DobberStack/local-ai-Aktivdetails ausgeschlossen) |
| GCR-093 | Skill-Lebenszyklus: retired-Status, ereignisgetriebene Pflege-Trigger A1–A4, 3-Fragen-Review, Retirement-Weg mit Referenz-Rückbau + Anti-Kandidaten-Vermerk, Kandidaten-Stau-Prüfung | Implemented | **adopt** — `skill-policy.md` + `skill-index.md` + `agents/orchestrator/AGENTS.md` |
| GCR-094 | QS-Spawn-Only-Konvention für Kurzformat-Glieder (4 Bedingungen + Vermerk) | Accepted/Implemented | **adopt** — `subagent-orchestration-policy.md` §Spawn-Regeln |
| GCR-095 | Budget-Prognose-Validierung zeichenbasiert | Implemented | **obsolet** — durch Zeichen-Budget-Umstellung (GCR-097a) hinfällig; direkt messbar, keine Schätzung nötig |
| GCR-096 | Trivial-Änderungs-Regime (≤5 Zeilen/Datei, ≤3 Dateien, Ausschlussliste, Tests grün; QS-Kette entfällt, Deklaration + Stichproben-Option) | Draft/Proposed (OWS-Mensch-Entscheid offen) | **adopt** — mit FW-eigener Freigabe durch Übernahme-Entscheid 2026-12-21; `agent-workflow-chains.md` §Trivial-Änderungs-Regime |
| GCR-097a | Zeichen-Budgets (Bytes statt Zeilen: 6.000/7.500 AGENTS+SKILL, 10.000/12.500 Policies+Registry, 12.000/15.000 Commands, Zeilenlänge 200/250) + Bestands-Toleranz (Netto ≤ 0 je Touch) + session-status Hot-State (Ziel ≤ 12.000 B, Rotation ab 15.000 B) | Accepted/Implemented | **adopt** — `instruction-budget-policy.md` + `session-continuity-policy.md` |
| GCR-097b | Skript-Baukasten `scripts/agent-system/` (new-message-id, append-decision, rotate-session-status, lint-agent-system, sync-profiles + README) | Accepted/Implemented | **adopt** — portiert, Framework-Werte (Typenliste, Byte-Budgets, 3-Wege-Sync) |
| GCR-097c | Rollen-Weiche in Root-AGENTS.md + Branch-Regel-Korrektur (runtime-context) + Build-Commands + Plattform-Sprach-Sweep in Rollen-AGENTS | Accepted/Implemented | **adopt/adapt** — Rollen-Weiche + Branch-Regel übernommen; Build-Commands = FW-Verify-Kette (validator/lint/sync-profiles); Sprach-Sweep plattformneutral (Devin+ZCode gleichrangig statt ZCode-primär) |
| GCR-097d | Decision-Log-Monatsdateien + append-decision.sh + Mailbox-gitignore-Flip (alle Nachrichten getrackt) mit Secret-Scan-Kompensation | Accepted/Implemented | **adopt** — Framework-Log war leer → Konvention ohne Migration eingeführt (`decision-log/<YYYY-MM>.md`, Pointer-Datei); Flip in `.gitignore` + comm-policy/message-routing-Wortlaut; Secret-Scan-Pflicht verankert (preflight + git-delegation) |
| GCR-097e | Tool-Härtung: kiaf-reviewer + kiaf-explore ohne Bash/exec (Nutzungs-Historie-Begründung in OWS) | Accepted/Implemented | **adopt** — in `.agents/` + `.devin/` (+ `.zcode/`); `kiaf-security`/`kiaf-code-reviewer` behalten Bash bewusst (wie OWS) |
| GCR-097f | Frontier-Tiefenprüfung per Mensch-Relay (inline Kontext, kein Agent/Profil/Spawn, Ergebnis = Referenz ohne Autorität) | Accepted/Implemented | **adopt** — `agent-communication-policy.md` §Frontier-Tiefenprüfung |
| decision-calibration.md (OWS-Datei) | Lern-Log menschlicher Klassifizierung (Eval-Datenbasis für MED-Autonomie) | produktiv | **adapt** — leere Vorlage + Konvention im Framework angelegt; OWS-Eintragsdaten (projektbezogene Entscheide) nicht übernommen; Verweis aus `decision-classification-policy.md` |
| Backlog-Archiv-Konvention | siehe GCR-077 | — | **adopt** (Regeltext) |
| OWS-GCRs 087–091 Aktivdetails, ows-*-Skills, marketing-local-ai, marketing-workflow-Skill, e2e-playwright-ows, dsgvo-register-pflege | projekt-domänenspezifisch | — | **exclude** — als KIR-/Pattern-Kandidaten nur vermerkt |
| qs-delta-review (Skill) | Delta-/Diff-Review-Disziplin (Scope-Treue, Finding-Klassifizierung, Verdicts) | produktiv | **adopt** — in alle 3 Skill-Ablagen portiert, OWS-Referenzen neutralisiert |

## Regel-Vorschlag / Umsetzungsumfang

1. **Plattform-Regime**: ZCode als gleichrangige Plattform (Doku, Policy, Install, Validator-fähige 3-Wege-Profil-Spiegel, Einheitsmodell-Pin-Regime, Hot-Reload-Klausel, Tool-Mapping).
2. **Budget-Regime**: Bytes statt Zeilen inkl. Bestands-Toleranz + Lint-Anbindung; session-status Hot-State + Rotation via Skript.
3. **Mechanik-Baukasten**: `scripts/agent-system/` (Message-ID, Decision-Log-Append, Status-Rotation, Lint, Profil-Sync) + Verankerung in comm-policy/preflight/runtime-context.
4. **Audit-Regime**: Mailbox-Nachrichten + session-status vollständig getrackt (gitignore-Flip) mit Secret-Scan-Pflicht vor jedem Commit; Decision-Log-Monatsdateien.
5. **Qualitäts-/Ketten-Regime**: Trivial-Änderungs-Regime, QS-Spawn-Only, Scanner-Gate-Fehlalarm, Drei-Versuche-Präzisierung, Evidenz-Prinzip, Freigabe-Token-Muster.
6. **Skill-Lebenszyklus**: retired + Pflege-Trigger + Retirement-Weg.
7. **Neue Rolle**: marketing (AGENTS.md + Mailbox + 3-Wege-Profile + Registry).
8. **Wissen/Kalibrierung**: raw/inbox-Provenienz-Semantik, decision-calibration.md (leere Vorlage), Backlog-Archiv-Regel, PM-Checkpoint-Katalog.
9. **Projektneutralisierung**: OWS-Pfade/Hosts/Fachdomänen-Aktivdetails werden nicht übernommen; Harness-Abweichungen nur als dokumentierte Whitelist-Fälle.

## Risiken bei Änderung

- Große kohärente Edit-Welle (~35+ Dateien + neue Verzeichnisse). Mitigation: Lint-Skript + Validator + Mirror-Checks + Projektbegriff-Scan nach IMPL.
- **Mailbox-Audit-Flip**: alle Nachrichten (inkl. Altbestand) landen in Git — Kompensation: Secret-Scan-Pflicht vor jedem Commit + einmaliger Altbestand-Vorscan vor Commit; Risiko dokumentiert bewusst akzeptiert (OWS-Präzedenz mit gleicher Kompensation).
- **Zeichen-Budgets**: mehrere Bestandsdateien sind über den Ziel-/Hart-Werten (Root-AGENTS, orchestrator-AGENTS, subagent-policy) — Bestands-Toleranz greift (kein Sofort-Kürzungsdruck); Aufhol-Kürzung als spätere Welle.
- **GCR-096 in OWS noch nicht freigegeben**: Übernahme mit FW-eigener Freigabe (dieser GCR); OWS-Entscheid folgt dort unabhängig.

## Risiken bei Nicht-Änderung

- Quelle bleibt dauerhaft hinter dem erprobten OWS-Stand (Plattform-Unterstützung, Audit-Persistenz, Budget-Messung, Mechanik-Skripte).
- ZCode-Einsatz im Quell-Framework bliebe unkodifiziert (Profile/Docs/Install ohne Regime).
- Sync-Lücke wächst mit jeder OWS-Runde weiter.

## Human Decision

- [x] **Freigabe der Übernahme („Übernimm die Verbesserungen")** — Mensch-Entscheid im Chat 2026-12-21; Umfang wie GCR-008/009: generisches Delta voll, projektspezifische Aktivdetails ausgeschlossen.

## Follow-Up Actions

1. Validator + Lint + sync-profiles-Check + Projektbegriff-Scan + Altbestand-Secret-Vorscan (Verifikations-Block).
2. Pilot-Verifikation: erster produktiver ZCode-Subagent-Spawn (`Spawn-Log`-Vermerk), erster `kiaf-marketing`-Spawn.
3. Aufhol-Kürzung der Overlimit-Bestände als separate Welle (Ziel-Termin offen, Governance-Disposition).
4. `sync-log.md`, `docs/current-framework-status.md`, session-status aktualisieren.
5. Commit nach Verifikation; Push-Freigabe separat einholen.
