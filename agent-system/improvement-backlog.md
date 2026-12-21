# Improvement Backlog

## Zweck

Zentraler Zähl-Ort für wiederkehrende Reibungen im Framework-Betrieb (Erkenntnis-Typ `RepeatedMistake`, `agent-system/insight-evaluation-policy.md`).

Träger der ≥2-Belege-Eskalations-Schwelle und des Turnus-Reviews. Regelwerk: `agent-system/self-improvement-policy.md` §Wiederkehrende Reibung und Umgebungsfakten.

Rechtsgrundlage: GCR-2026-10-27-008 (Accepted adapt 2026-10-27; adaptiert aus OWS-Live-Betrieb).

## Archivierung (GCR-2026-12-21-010, adaptiert aus OWS GCR-2026-11-28-077)

Gelöste/entschiedene Einträge wandern bei der nächsten Pflege-Rotation ins Monats-Archiv `improvement-backlog.archive-<YYYY-MM>.md` (neue Datei je Monat, chronologisch, getrackt + durchsuchbar; IB-ID-Referenzen bleiben über die Archiv-Datei auflösbar). Status-Fortschreibungen bis zum Abschluss bleiben in der aktiven Datei. **Die ≥2-Belege-Schwelle zählt über die Archiv-Grenze hinweg** (Belege in Archiv und aktiver Datei werden gemeinsam gezählt). Das Review-Log wird bei Rotation auf die letzten ~3 Einträge gekappt; der Vollbestand wandert mit ins Archiv.

## Wer schreibt

**Alle Agenten dürfen Einträge anlegen und Belege ergänzen** — die Datei ist nicht Orchestrator-owned.

- Der dokumentierende Agent markiert beim 2. Beleg in ≥2 Sessions "Schwelle erreicht: ja".
- Der Orchestrator verifiziert Schwellen-Marker beim Turnus-Review (Vier-Augen-Prinzip).
- Kritische/Security-Befunde warten **nicht** auf die Schwelle — sofortige Eskalation nach `agent-system/research-and-escalation-policy.md` (Severity-Carve-out).

## Eintragsformat

Pro Eintrag eine Tabelle mit den Pflichtfeldern:

| Feld | Inhalt |
|---|---|
| ID | `IB-NNN` (fortlaufend) |
| Thema | kurzer Titel der Reibung |
| Severity | low / medium / high / critical |
| Beleg-Zähler | Anzahl dokumentierter Vorkommnisse (mit Quellen-Verweis) |
| Session-Liste | Sessions mit Belegen |
| Status | open / schwelle-erreicht / eskaliert / in-diagnose / gelöst / deferred |
| Owner | zuständiger Agent/Rolle oder `offen` |
| Schwelle erreicht | ja / nein (≥2 Belege in ≥2 Sessions) |
| Nächster Schritt | Fix-Ticket / GCR / Diagnose / Verweis |

**Session-Definition**: eine Session zählt als "Stand \<datum\>"-Block bzw. „neue Orchestrator-Session"-Marker im `agent-system/agents/orchestrator/session-status.md`. Bei Unsicherheit konservativ mit Datum zählen. Subagent-Spawn-Tasks zählen je eigener Task-ID als ein Session-Kontext **im Sinne der Beleg-Schwelle** (`self-improvement-policy.md` §Beleg-Schwelle); Eintrag-Format in der Session-Liste: `Spawn <task-id> (<datum>)`. Multi-Chat-Agenten-Fenster zählen analog. **Der Turnus-Trigger (≥5 Sessions) zählt unverändert ausschließlich Orc-Session-Marker.**

**Turnus-Review (Orchestrator, ereignisbasiert)**: (a) bei jedem Meilenstein-Gate UND (b) bei Session-Start, sobald der älteste Eintrag ≥5 Sessions ohne Review ist. Ergebnis im Review-Log unten + session-status vermerken.

## Einträge

### IB-001

| Feld | Wert |
|---|---|
| ID | IB-001 |
| Thema | Policy-Budget-Überschreitung: `agent-communication-policy.md` (273 Z.) + `self-improvement-policy.md` (230 Z.) über 200-Zeilen-Limit — Auslagerungs-Kandidaten |
| Severity | low |
| Beleg-Zähler | 1 (Quelle: Repo-Audit IMPL T-IMPL-001, GCR-2026-10-27-008, 2026-10-27) |
| Session-Liste | 2026-10-27 |
| Status | gelöst (2026-12-21: Zeichen-Budget-Umstellung GCR-2026-12-21-010 — beide Dateien 12.174 B / 10.453 B, unter neuer harter Grenze 12.500 B) |
| Owner | offen (Governance-Disposition) |
| Schwelle erreicht | nein |
| Nächster Schritt | kein weiterer (gelöst durch Budget-Mess-Einheiten-Umstellung; ggf. Kürzung beim nächsten Policy-Touch unter Netto ≤ 0) |

## Review-Log

| Datum | Anlass | Reviewer | Ergebnis |
|---|---|---|---|
| 2026-10-27 | Erst-Anlage via T-IMPL-001 (GCR-2026-10-27-008 Accepted adapt) | Impl-Subagent | Leeres Register mit Erst-Eintrag IB-001 (Budget-Überschreitung) |
