# IMPL-SPEC T-IMPL-002 — GCR-008 Paket A atomar (B-8-1) + B4/B5-reste

## Kontext

GCR-2026-10-27-008 Accepted adapt. T-IMPL-001 hat bereits geliefert: `agent-workflow-chains.md`, `git-delegation-policy.md` (dormant), `improvement-backlog.md`, Budget-Regeln, chain-role-Registry, Task-Klasse+Git-Freigabe in message-template, Bug-Fixes. **Du baust darauf auf.**

Quell-Repo (SCHREIBEN): `D:\Arbeit\KI-Agenten-Framework`. OWS-Referenz (NUR LESEN): `D:\Arbeit\Open Workspace Stack`.

## Substitutions-Register (B-8-10 — wie IMPL-001)

`.devin/`→`.windsurf/` | `d:\Arbeit\Open Workspace Stack`→`D:\Arbeit\KI-Agenten-Framework` | OWS-GCR-Nrn→`GCR-2026-10-27-008` | `Open Workspace Stack`→`KI-Agenten-Framework` | OWS-Wiki-Pfad→`D:\Dokumente\Obsidian\KI-Agenten-Framework` | Parallel-Limit 5→3 | NUC/Dell/jml/midPoint/authentik/deploy-status-registry/runbooks→generisch | `server-operations-policy.md`→`-template`/konditional.

## ATOMAR in einer Edit-Welle (B-8-1) — alle Dateien zusammen, keine Teillandung

### 1. `.windsurf/skills/agent-message-routing/` (3 Dateien)

OWS-Pendants `D:\Arbeit\Open Workspace Stack\.devin\skills\agent-message-routing\` lesen und **ersetzen/generisch übernehmen**:

- `delivery-model.md`: R1 Edit-Freeze, R2 Recovery+Hash, R2b Fehlerfall, Absenz-Protokoll, Ziel-Adress-Check, Stale-Original-Regel (Verschieben nicht Kopieren), Selbst-Archivierung, R4 Live-Ops-Bann, R5 Profil-Sichtbarkeit, R6 Mindest-Redundanz — OWS ist echte Obermenge, Pfad-Subst `.devin`→`.windsurf`
- `message-id-rules.md`: Infix-Naming `...-<msgtype>-<short-topic>`, Typ-Tokens inkl. `addendum`
- `message-routing-checklist.md`: OWS-Version 1:1 substituiert (enthält Delivery-Check, Absenz-Prüfung, Selbstcheck)
- `backfill-outbox-procedure.md` + `SKILL.md`: diffen — OWS-Erweiterungen (R-Regeln-Verweise) übernehmen

### 2. `agent-system/agent-communication-policy.md`

- §Message File Naming: Infix-Schema + Typ-Tokens (incl. `addendum`) + Suffix-Legacy-Regel
- **Message-Types-Liste: `Addendum` aufnehmen** (OQ-2 = ja): „`Addendum` (Nachtrag/Korrektur zu bestehender Nachricht — trägt Related Message ID)"
- **§Versionierung-Amendment** (B-8-4, OQ-1 = ja): Zeile ergänzen — „Handlungspflichtige Typen (taskassignment, taskresult, reviewrequest, addendum) mit Typ-Token werden committed (`.gitignore`-Negationsmuster); Info-Notizen bleiben unversioniert."
- §Subagent-Tasks: Selbst-Archivierung + Orchestrator-Gegenprobe („archiviert durch Agent / nachgeholt") — OWS Z.~268 als Vorlage
- 1-Zeilen-Pointer zu delivery-model §Absenz/Ziel-Adress/Stale-Original
- Forbidden-Behavior/R4 falls in OWS-Version

### 3. `agent-system/message-template.md` (restliche Felder, B-8-6 beachtet)

IMPL-001 hat Task-Klasse + Git-Freigabe schon eingefügt. Du ergänzt aus OWS-Version:
- File-Naming-Header (Z.~9: `YYYYMMDD-HHMMSS-from-...-<msgtype>-<short-topic>.md`)
- `Erwartetes TaskResult-Namensmuster:`-Pflichtfeld bei TaskAssignments (Muster statt exaktem Namen)
- `## Mensch-Action-Items`-Sektion (Pflicht-Format für Mensch-Ausführungs-Items)
- Pfadkonvention/Zwei-Kopien-Präzisierung falls vorhanden

### 4. `.gitignore`

OWS-`.gitignore` lesen → Negationsmuster übernehmen (committed-Typen mit Token):
`!agent-system/agents/*/inbox/*taskassignment*`, `*-taskresult*`, `*-reviewrequest*`, `*-addendum*` (inbox+outbox) + Suffix-Form-Negationen (IB-003-Fix: `*-taskresult.md` o.ä. aus OWS-Datei). Mensch-Entscheid OQ-1: committen = ja.

### 5. `agent-system/completion-checklist.md`

OWS-Deltas §11/§13: Verschieben-nicht-Kopieren-Schärfung, Mailbox-Verifikations-Punkte (OWS-Version als Vorlage; Ketten-Check hat IMPL-001 schon gesetzt — nicht doppeln).

### 6. `agent-system/subagent-orchestration-policy.md` (B4 mitnehmen)

OWS-Deltas:
- Schritt 3+5 Inbox-First-Ablauf: Subagent archiviert eigenes Assignment selbst + Orchestrator-Gegenprobe
- **Session-entkoppelte TaskResult-Verarbeitung** (OWS-GCR-019): Verarbeitung nicht an Session-Wechsel gekoppelt; Exklusiv-Übergabe-Regel — OWS-Text substituieren
- **exec-Verwendungs-Whitelist** (OWS-GCR-028): normative Whitelist + harmonisierte Grenzzeile für Profile
- Migrations-Status: NICHT kopieren (B-8-13) — Quell-Stand formulieren: „Welle 1: 8 Profile registriert, Produktiv-Verifikation ausstehend; Welle 2/3: nicht existent (ausgeklammert)"
- Spawn-Log: „archiviert durch Agent / nachgeholt"-Vermerk

### 7. `agent-system/subagent-profil-template.md` + 8 Profil-Paare + `agents/kiaf-explore/AGENTS.md`

- Template: Infix-Naming im Abschluss-Beispiel, exec-Grenzzeile (aus OWS-Profilen), Selbst-Archivierung statt „Orchestrator archiviert"
- **Alle 8 Profil-Paare** (`.agents/agents/*.md` + `.devin/agents/*.md`, paarweise identisch halten — B-8-12): harmonisierte exec-Grenzzeile + Selbst-Archivierungs-Klausel + Infix-Naming einbauen (OWS-Profile als Vorlage, `.devin`-Pfade substituieren)
- `agents/kiaf-explore/AGENTS.md` Z.~13: Altregel „markierst/verschiebst du nicht — Orchestrator archiviert" → Selbst-Archivierung-Regel (B-8-2/B-8-5)

### 8. `agent-system/agents/orchestrator/AGENTS.md` — UMBAU (B-8-8, ~125 Z. Ziel)

OWS-Version (`D:\Arbeit\Open Workspace Stack\agent-system\agents\orchestrator\AGENTS.md`, 125 Z.) als Struktur-Vorlage:
- QS-Trigger-Tabelle + Workflow-Chains-Beispiele + Task-Queue-Blöcke → Chains-Pointer (`agent-workflow-chains.md`) + Pflichtlektüre-Modell
- Session-Start-Ablauf kompakt (GCR-016): Inbox-Ablauf durchnummeriert + „niemals lesen ohne archivieren"
- Inbox-Verarbeitung: + Gegenprobe Selbst-Archivierung Subagenten
- Ask-First: Begriffstrennung Git-Op vs GitHub-Aktion + Verweis `git-delegation-policy.md` **konditional** (dormant: „aktiv nur nach Opt-in")
- Mensch-Action-Items-Pointer (message-template §Mensch-Action-Items)
- Entscheidungs-Briefing + Selbstcheck-Pflicht behalten
- Parallel-Limit **3** (nicht OWS-5), Quell-Pfade, kein Live-Ops-Regime-Bezug
- Ziel: ≤125 Zeilen, alle Pflicht-Abschnitte erhalten

## Abschluss-Pflichten

- Verifizierungs-Grep (OWS-Reste) + `powershell -ExecutionPolicy Bypass -File "D:\Arbeit\KI-Agenten-Framework\scripts\validate-framework.ps1"` + **Drift-Check** `fc` je Profil-Paar `.agents/`↔`.devin/` (B-8-12)
- KEINE commits. Geänderte-Dateien-Liste + Ergebnis als Chat-Antwort an Parent (M-5a).
