# PoC-Design: Subagent-Orchestrierung (T-POC-001, Follow-Up 1)

Umsetzung von GCR-2026-10-25-001 (Status: Accepted adapt, Mensch-Entscheid 2026-10-25).
Bindende Auflagen: M-1 bis M-5 aus dem Governance Review. Optionale Hinweise E-1 bis E-3 unten entschieden.

## Geltungsbereich (M-1)

Dieser PoC ist eine **befristete, dokumentierte Ausnahme vom Aktivierungsmodell** für exakt den unten definierten Scope. Es findet **kein Regelwechsel** statt. Nach PoC-Abschluss folgt ein Ergebnisbericht an die Orchestrator-Inbox und ein separater Mensch-Entscheid (adopt / adapt / reject). Erst dann werden ggf. Regeldateien angepasst.

## Governance-Oberfläche (M-2)

| Entscheidung | Wert | Begründung |
|---|---|---|
| Ablageort | `.agents/agents/` (nicht `.devin/agents/`) | E-3: Devin unterstützt beide Pfade gleichwertig; `.agents/` ist die plattformneutralere Konvention und reduziert `.devin/`-Bindung. Laufzeit-Aufnahme ist selbst PoC-Testpunkt — Fallback: Datei nach `.devin/agents/` verschieben. |
| Profile im Scope | genau 1: `kiaf-explore` (read-only) | M-2: jedes weitere Profil / jede Änderung an `allowed-tools`, `model`, `max-nesting` oder System-Prompt erfordert eigenen GCR. |
| Namenskonvention | `kiaf-`-Präfix | E-1: unterscheidbar von Built-ins (`subagent_explore`, `subagent_general`) und Projekt-Profilen; kein Namenskonflikt möglich. |

## Profil-Spezifikation

Datei: `.agents/agents/kiaf-explore.md`

| Feld | Wert | Bedingung |
|---|---|---|
| `name` | `kiaf-explore` | E-1 |
| `model` | `swe-1-6-fast` (Pin) | M-4c: belastbare Kostenmessung; dokumentierter Devin-Default, günstige Research-Klasse |
| `allowed-tools` | `read`, `grep`, `glob` | read-only-Start (GCR-Scope); bewusst ohne `exec`/`web_search` — minimale Fläche |
| `max-nesting` | nicht gesetzt | M-3: keine Subagent-Nests |
| System-Prompt | Identifikation `[kiaf-explore]`, Deutsch, read-only-Grenzen, TaskResult-Entwurf-Format, Open-Questions-Pflicht | M-4e: Framework-Konventionen eingebettet |

## Modell-Whitelist-Regime (Mensch-Anweisung 2026-10-25)

Neue Governance-Datei: `agent-system/model-whitelist.md`.

- Agenten starten immer mit dem **Default-Modell** — `model:`-Pins im Profil sind erst nach Whitelist-Freigabe erlaubt (Pin im Profil vorerst entfernt).
- Orchestrator schlägt Modelle **mit Begründung** vor → Mensch entscheidet → Orchestrator trägt freigegebene Modelle in die Whitelist ein und darf sie nutzen.
- Auswahlprinzip: **Kosteneffizenz** immer beachten (Mensch-Anweisung).
- **Default = SWE-2 High** (Mensch-Entscheid 2026-10-25: aktuell kostenlos, Hauptmodell). Erster Orchestrator-Vorschlag `swe-1-6-fast` rejected — Whitelist bleibt leer; Profile laufen ohne Pin.

**Modell-Verifikation Phase 1:** `subagent_explore` lief auf dem router-gewählten Default-Subagent-Modell — Devin zeigt das konkrete Modell nicht an (dokumentierte Limitation; Begründung für M-4c-Pin).

Jeder `run_subagent`-Spawn zählt als Agent zum Parallel-Limit (Default: 3). Der Orchestrator protokolliert aktive Subagenten im session-status.md unter "Aktive Agenten".

## Transparenz-Protokoll (M-4a)

Ersatz für das entfallende Fenster-Öffnen-Gate. Vor jedem Spawn:

1. **Chat-Ankündigung**: `[Orchestrator] Spawn: Profil <name>, Task <id>, Modus <fg/bg>, allowed-tools <liste>`
2. **Spawn-Log**: Eintrag im session-status.md (Profil, Task, Modus, Zeitpunkt, Ergebnis-Zusammenfassung nach Abschluss)
3. Der Subagent meldet zurück über seine Rückgabe an den Parent; Ablage-relevante Inhalte liefert er als **TaskResult-Entwurf**, den der Orchestrator nach Prüfung ablegt (M-5).

## Test-Phasen

### Phase 1 — Recherche + orchestrierte Mailbox-Ablage (read-only, foreground)

**Testaufgabe** (abgeleitet von `handoff-prompt-template.md`, M-4d — Branch/Workflows/Freigabe-Sektionen entfallen, da read-only ohne Git-Scope):

> Task ID: T-POC-001a
> Aufgabe: Prüfe die Konsistenz des Mailbox-Systems im Repository. Liste alle Dateien unter `agent-system/` auf, die das Inbox/Outbox-Delivery-Modell definieren (Policies, Templates, Delivery-Modell-Dokumente, Skill-Referenzen). Prüfe anschließend: Referenziert `agent-communication-policy.md` ausschließlich existierende Dateien? Melde fehlende Referenzen als Findings.
> Kontext: Repo `D:\Arbeit\KI-Agenten-Framework`. Delivery-Modell-Ressourcen liegen u.a. unter `.windsurf/skills/agent-message-routing/` und `agent-system/`.
> Akzeptanzkriterien: (1) vollständige Datei-Liste mit Pfaden, (2) Referenz-Prüfung mit Belegen, (3) TaskResult-Entwurf im message-template-Format, (4) Open Questions explizit.
> Abschluss: Ergebnis an den Parent zurückgeben — keine Mailbox-Dateien schreiben (M-5 Phase 1: orchestrierte Ablage durch den Orchestrator).

**Nach dem Spawn**: Orchestrator prüft den Entwurf und legt ihn als TaskResult in der eigenen Outbox + archiviert/ablagefähig — dokumentiert dabei, ob Format-Qualität ausreicht.

### Phase 2 — Denial-/Failure-Reporting (background)

Ein bewusster Negativtest: derselbe `kiaf-explore`-Task (oder Mini-Variante) als **Background-Subagent**. Da `read`/`grep`/`glob` in der Session nicht vorab freigegeben wurden, erwartetes Verhalten laut Devin-Doku: auto-deny der Tool-Calls. Zu dokumentieren: Scheitert der Subagent sauber? Wird der Denial-Grund verständlich gemeldet? Lässt er sich im Foreground resumen?

### Phase 3 — Direkter Mailbox-Schreibtest (per Mensch-Anweisung freigegeben)

**Mensch-Anweisung 2026-10-25:** Subagenten schreiben Mailbox-Nachrichten **selbst** — die orchestrierte Ablage (M-5a) gilt nur für Built-in-Profile ohne Schreibrecht. Jeder gespawnte Framework-Agent bekommt einen eigenen Ordner `agent-system/agents/<name>/` mit `inbox/`, `outbox/`, `archive/` + `AGENTS.md` wie das Framework vorsieht, und hält sich an die Message-Regeln (Zwei-Kopien-Modell, message-template).

Umgesetzte Änderungen:

- `agent-system/agents/kiaf-explore/` angelegt (inbox/outbox/archive/.gitkeep + AGENTS.md)
- Profil `kiaf-explore`: `allowed-tools` um `write` erweitert — **Write-Disziplin pfad-basiert im System-Prompt** (nur `kiaf-explore/outbox` + `orchestrator/inbox`), da `allowed-tools` tool-granular ist (F-7 bekannt)
- Registry-Eintrag als PoC-Subagent (18. Agent)
- TaskAssignment kann künftig optional per Inbox-Nachricht zugestellt werden; Primärauftrag bleibt der Spawn-Prompt

**Governance-Einordnung:** M-5b erforderte „gesondert freigegebenes Profil" — die Mensch-Anweisung ist diese Freigabe. Dokumentiert hier + session-status; im Ergebnisbericht als Mensch-Amendment geführt.

## Erweiterte Testkriterien (M-4, ergänzt GCR-Testkriterien)

| # | Kriterium | Phase |
|---|---|---|
| K1 | Kann der Subagent Inbox/Outbox-Konventionen einhalten? (Phase 1: orchestriert via Entwurf) | 1 |
| K2 | Funktioniert `allowed-tools`-Mapping (read-only erzwungen)? | 1+2 |
| K3 | Qualität vergleichbar mit Chat-Fenster-Agent? | 1 |
| K4 | Kosten-/Laufzeit akzeptabel? (Model-Pin `swe-1-6-fast` macht Messung belastbar) | 1+2 |
| K5 | Transparenz-Protokoll eingehalten (Ankündigung + Spawn-Log)? | 1+2 |
| K6 | Denial-/Failure-Verhalten dokumentiert? | 2 |
| K7 | Wird `.agents/agents/` zur Laufzeit aufgenommen? (E-3-Verifikation; ggf. neue Session nötig) | 1 |
| K8 | Framework-Konventionen im Output sichtbar ([kiaf-explore], Deutsch, Template-Format)? | 1 |

## Risiken / Annahmen

- Custom Subagents sind **experimental** (Devin-Doku) — Format kann sich ändern.
- `.agents/agents/`-Aufnahme in Devin Desktop ist dokumentiert, aber nicht laufzeit-verifiziert → Fallback `.devin/agents/` im gleichen GCR-Scope gedeckt (identisches Profil, nur Pfad anders).
- Neue Session könnte für Profil-Discovery nötig sein — falls `run_subagent` das Profil in der laufenden Session nicht sieht, ist das PoC-Finding K7.

## Ergebnisbericht

Nach Phase 1+2: Ergebnisbericht-Datei (Message an Orchestrator-Inbox, Task T-POC-001) mit K1–K8-Befunden, Kosten-/Laufzeit-Notizen und Empfehlung adopt / adapt / reject → Mensch-Entscheid.
