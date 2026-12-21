# IMPL-SPEC T-IMPL-001 — GCR-008 Grundlagen (B1, B2, B5, B6)

## Kontext

GCR-2026-10-27-008 Accepted adapt (B-8-1..B-8-14). Du implementierst die Grundlagen-Dateien. Quell-Repo (SCHREIBEN): `D:\Arbeit\KI-Agenten-Framework`. OWS-Referenz (NUR LESEN): `D:\Arbeit\Open Workspace Stack` (Branch chore/framework-update-v1.0).

## Substitutions-Register (B-8-10 — Pflicht vor jedem Edit)

Beim Übernehmen von OWS-Texten IMMER ersetzen:
- `.devin/` → `.windsurf/` (bei Skill-/Workflow-Pfaden im Quell-Repo)
- `d:\Arbeit\Open Workspace Stack` / `D:\Arbeit\Open Workspace Stack` → `D:\Arbeit\KI-Agenten-Framework`
- OWS-GCR-Nummern (GCR-2026-XX-XX-0NN) → `GCR-2026-10-27-008` (bzw. Rechtsgrundlage-Verweis „aus OWS-Live-Betrieb übernommen")
- `Open Workspace Stack` (als Projektname) → `KI-Agenten-Framework`
- `Open-Workspace-Stack` (Wiki-Pfad) → `KI-Agenten-Framework` (Wiki: `D:\Dokumente\Obsidian\KI-Agenten-Framework`)
- Parallel-Limit `5` → `3` (Quell-Default)
- NUC/Dell-Hosts, jml-test, midPoint, Authentik, deploy-status-registry, runbooks → GENERISCH streichen oder als Projekt-Beispiel kennzeichnen
- `server-operations-policy.md` → `server-operations-policy-template.md` bzw. konditional formulieren („nur in Projekten mit instanziierter Ops-Policy")
- `docs/onboarding-greenfield.md`/`framework-sync.md`-Referenzen: so lassen (werden mitkopiert)

Abschluss-Pflicht: `Select-String`-Grep auf `Open Workspace Stack`, `NUC`, `Dell`, `jml`, `midpoint`, `authentik`, `GCR-2026-08`, `GCR-2026-10-1`, `GCR-2026-10-19`, `GCR-2026-10-2[0-6]`, `\.devin/` in allen geänderten Dateien — Reste fixen oder als bewusste Referenz kommentieren.

## Baustein B1 — agent-workflow-chains.md (NEU, B-8-9)

Quelle: `D:\Arbeit\Open Workspace Stack\agent-system\agent-workflow-chains.md` (~131 Z.). Nach:
`agent-system/agent-workflow-chains.md` — generisch übernehmen mit:
- `live-ops-deploy`-Task-Klasse → konditional: „nur in Projekten mit Ops-Klassen-Regime / instanziierter server-operations-policy"
- `[Mensch: Commit]`-Glieder bleiben echte Freigabe-Punkte + Vermerk „unter aktivem Git-Delegations-Regime (Opt-in, siehe `git-delegation-policy.md`) automatisiert" — NICHT einfach „automatisiert"
- `operator`-Nachpflege-Glied ohne OWS-Pfade formulieren
- Rechtsgrundlage-Zeile: `GCR-2026-10-27-008` + Hinweis „adaptiert aus OWS GCR-2026-10-26-023"

Danach:
- `agent-system/agent-registry.md`: `chain-role:`-Pflichtfeld in **allen** Agenten-Einträgen nachziehen (in einem Edit — kein Teilstand). OWS-Registry als Referenz für Slot-Namen (`qs-review`, `qs-license`, `chain:...`-Belegung).
- `agent-system/message-template.md`: `Task-Klasse:`-Feld in Metadata einfügen (OWS-Version als Vorlage, Z.~27: „Pflicht nur bei TaskAssignments…" — B-8-6: erst jetzt, mit B1)
- `agent-system/completion-checklist.md`: Ketten-Check-Punkt übernehmen (OWS-Version §16 o.ä. — „verschoben nicht kopiert"-Schärfung mitnehmen)

## Baustein B2 — instruction-budget-policy.md (B-8-10)

OWS-Version lesen → 4 Regel-Bausteine in Quell-Datei übernehmen:
1. Pflicht-Audit-Checkliste ab 150 Zeilen (Auslagerungs-Kandidatenliste: Tabellen >5 Z., Prozeduren >5 Schritte, Code-/Beispiel-Blöcke, Detail-Duplikate)
2. 170er-Auslagerungs-Sperre (keine neuen Inline-Inhalte ab 170 Z.; Ausnahme Boundaries/Identität; Ergänzung nur mit Netto-0-Auslagerung)
3. Pointer-Fähigkeits-Regel (Was-gilt inline / Wie-genau hinter Verweis; Boundaries nie nur hinter Pointer; keine driftbaren Parameter in Kurzformen)
4. `Pflichtlektüre:`-Marker (Kriterium: Ablauf-/Verfahrens-Referenzen; `Details:` bleibt Default)

Zusatz (aus Repo-Audit, B-8-2-Ableitung): Vermerk dass `agent-communication-policy.md` (273 Z.) + `self-improvement-policy.md` (203 Z.) >200 → Auslagerungs-Kandidaten, Registrierung in der neuen improvement-backlog (B7 unten) statt Sofort-Umbau.

## Baustein B3 — git-delegation-policy.md (NEU, dormant, B-8-11)

OWS `agent-system/git-delegation-policy.md` (52 Z.) → `agent-system/git-delegation-policy.md` mit:
- **Dormant-Header** am Anfang: `> **Geltung: Opt-in — im Quell-Framework NICHT aktiv.** Aktivierung pro Projekt per GCR/Mensch-Entscheid oder pro TaskAssignment via \`Git-Freigabe:\`-Feld. Bis dahin gelten alle Git-Schreibaktionen als freigabepflichtig.`
- Inhalt generisch übernehmen (Begriffstrennung Git-Op vs GitHub-Aktion, Negativliste main/Secrets/Rewrite/Tags/Merge, `Git-Freigabe:`-Feld)
- Subagent-Ausschluss-Regel darf aktiv formuliert bleiben (Restriktion)
- `message-template.md`: `Git-Freigabe:`-Feld einfügen (B-8-6: erst jetzt mit B3)

## Baustein B4 — improvement-backlog.md (NEU, B-8-7)

OWS `agent-system/improvement-backlog.md` lesen → `agent-system/improvement-backlog.md` als **LEERES** Register anlegen: Zweck, Wer-schreibt, Eintragsformat, ≥2-Belege-in-≥2-Sessions-Schwelle, Turnus-Review-Definition, leerer `## Einträge`-Bereich + leerer Review-Log. KEINE IB-001..009-Inhalte.
Ein Erst-Eintrag darf sein: IB-001 „Budget-Überschreitung comm-policy (273 Z.) + self-improvement-policy (203 Z.) — Auslagerungs-Kandidaten" mit Beleg dieses Audits.
- `agent-system/self-improvement-policy.md`: Sektion „Wiederkehrende Reibung und Umgebungsfakten" aus OWS-Version übernehmen (Umgebungsfakten-Routing: runtime-context als Pflichtlektüre-Ort — generisch)
- `agent-system/runtime-context.md`: 1-Zeilen-Turnus-Notiz unter „Required Preflight" (OWS-Referenz)

## Baustein B5 — research-and-escalation-policy.md

OWS-Version: Fehlversuch-Recherche-Gate übernehmen (nach 3 Fehlversuchen Pflicht-Web-Recherche vor weiterem Trial-and-Error; Abgrenzung zum Retry-Regime mitnehmen falls im OWS-Text).

## Baustein B6 — Bug-Fixes

- `agent-system/agents/onboarding/AGENTS.md`: Abfrage-Liste Punkt 16 ergänzen: `16. Subagent-Modus (Devin Custom Subagents): aktivieren oder Opt-out dokumentieren? (Details: agent-system/subagent-orchestration-policy.md — neue Onboardings: Opt-out dokumentierbar; Multi-Chat bleibt Fallback)`
- `agent-system/handoff-prompt-template.md` ~Z.170: „Windsurf aktiviert dort die AGENTS.md automatisch" → plattformneutral: „die Plattform aktiviert dort die AGENTS.md automatisch (Windsurf/Cascade, Devin)"

## Regeln

- NUR Quell-Repo schreiben, OWS nur lesen. KEINE git commits/pushes.
- Keine AGENTS.md-Umbauten außer onboarding (Punkt 16) — orchestrator/AGENTS.md gehört zu T-IMPL-002.
- Kompakte, policy-konforme Änderungen; keine Kommentar-Flut.
- Abschluss: Verifizierungs-Grep (s.o.) + `powershell -File scripts\validate-framework.ps1` ausführen + kurze Liste aller geänderten Dateien als Chat-Antwort an Parent zurückgeben (M-5a-Fallback).
