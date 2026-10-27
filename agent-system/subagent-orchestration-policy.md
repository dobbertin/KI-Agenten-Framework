# Subagent-Orchestrierung Policy

## Zweck

Diese Policy definiert den Subagent-First-Modus für die Aktivierung von Agenten über Devin Custom Subagents (`run_subagent`) — mit dem Multi-Chat-Workflow als dokumentiertem, plattformneutralem Fallback.

Rechtsgrundlage: GCR-2026-10-25-003 (Accepted adapt, Bedingungen A-1 bis A-6, verifiziert durch PoC T-POC-001, K1–K8), GCR-2026-10-25-004 (Verifikations-Spawn-Ausnahme, B-4-1 bis B-4-3), GCR-2026-10-25-005 (Subagent-First + Mailbox-Parität, B-5-1 bis B-5-6 + Migrationsmodell Teil C). GCR-2026-10-25-001 (befristete Ausnahme) ist durch diese Policy abgelöst.

## Grundregel: Subagent-First (Devin), Multi-Chat als Fallback

Der Orchestrator aktiviert Agenten auf zwei Wegen:

1. **Subagent-Spawn** (Default in Devin): Passt ein registriertes `kiaf-`-Profil auf den Task, aktiviert der Orchestrator per `run_subagent` — ohne zusätzliches Chat-Fenster.
2. **Multi-Chat-Handoff** (Fallback, plattformneutral): Handoff-Prompt → User öffnet neues Chat-Fenster.

**Fallback-Katalog** — Multi-Chat greift, wenn:

- kein registriertes `kiaf-`-Profil für die Rolle existiert
- die Plattform nicht Devin ist (Windsurf/Cascade)
- der Task Mensch-Dialog erfordert (Subagenten haben kein `ask_user_question`)
- der Mensch explizit Multi-Chat wählt
- der Task Tools/Rechte außerhalb des Profils benötigt (`allowed-tools`-Lücke)

## Inbox-First-Ablauf (Mailbox-Parität)

Subagent-Tasks laufen mailbox-gleich wie Chat-Agent-Tasks — die Mailbox ist die Single Source, der Spawn-Prompt nur ein Verweis:

1. **TaskAssignment schreiben** (vor dem Spawn): Source-Kopie `agent-system/agents/orchestrator/outbox/` + Zustellkopie `agent-system/agents/<ziel>/inbox/` — gleiche Message ID, Format `agent-system/message-template.md`, Delivery-Check per Datei-Listing.
2. **Minimaler Spawn-Prompt**: „Du bist <profil> im Projekt `<repo-absoluter-pfad>`, Task T-NNN — lies deine Inbox `agent-system/agents/<ziel>/inbox/` und bearbeite die TaskAssignment." Der Projekt-Root im Prompt verankert alle relativen Pfade (Mehr-Projekt-IDE, GCR-2026-10-27-008). Kein duplizierter Aufgabentext — **Ausnahme R6 (GCR-2026-10-27-008):** eine 1-Satz-Task-Summary + Task-ID ist zulässig (Mindest-Redundanz als Absicherung gegen beidseitigen Assignment-Verlust); die volle Aufgabe bleibt ausschließlich in der Inbox-TaskAssignment.
3. **Subagent verarbeitet** die Inbox-Nachricht wie ein Chat-Agent (lesen → arbeiten). Nach erfolgreichem Zwei-Kopien-TaskResult-Versand verschiebt er sein verarbeitetes TaskAssignment selbst in die eigene `archive/` (Status done) — **nur** das eigene Assignment, nie andere Inbox-Nachrichten (Selbst-Archivierung, GCR-2026-10-27-008).
4. **Abschluss**: TaskResult als Zwei-Kopien (eigene `outbox/` + `orchestrator/inbox/`).
5. **Archivierungs-Gegenprobe** (verbindlich): Der Orchestrator prüft bei TaskResult-Eingang, ob die Ziel-Inbox-TaskAssignment vom Agenten selbst archiviert wurde; falls nicht, holt er die Archivierung nach. Vermerk im Spawn-Log: „archiviert durch Agent" bzw. „nachgeholt".

### TaskResult-Verarbeitung (session-entkoppelt)

Ergebnisverarbeitung ist inbox-getrieben, nicht sessions-gebunden — der auswertende Orchestrator muss nicht die Spawn-Session sein. Bei Subagent-Completion-Notification gilt (GCR-2026-10-27-008):

- **Übergabe (Default):** Die Spawn-Session vermerkt „Verarbeitung an Folge-Session übergeben" im Spawn-Log/session-status und liefert dem Menschen den Orchestrator-Session-Handoff-Prompt (`agent-system/orchestrator-session-handoff-template.md`) mit explizitem Verweis auf die Message ID(s) der wartenden Inbox-Nachricht(en). Mit Aushändigung des Handoff-Prompts geht die Verarbeitungshoheit **exklusiv** an die Folge-Session — die Spawn-Session verarbeitet/archiviert die Nachricht nicht mehr selbst.
- **Sofort-Verarbeitung (Ausnahme):** Reicht die verbleibende Kontext-Kapazität der Spawn-Session für die vollständige Verarbeitung (Verifikation + Archivierung + Briefing), darf sofort verarbeitet werden — dann wird **kein** Handoff-Prompt geliefert. Entscheid + Kurzbegründung (Kapazitäts-Selbsteinschätzung) im Spawn-Log festhalten.
- Beide Pfade schließen sich aus. Jede Orchestrator-Session prüft vor Verarbeitung eines TaskResult, ob es bereits verarbeitet wurde (Spawn-Log-/Archive-Gegenprobe).
- Der Handoff-Prompt darf bei Eingang der Completion-Notification sofort geliefert werden — keine zusätzliche Mensch-Freigabe. Bei mehreren wartenden Completions: 1 gemeinsamer Handoff-Prompt.
- Verifikations-Spawns erzeugen kein TaskResult — Entkopplung entfällt dort.

## Profil-Ablage: Kanonik und Mirror

- **Kanonisch**: `.agents/agents/<name>.md` (plattformneutraler Ablageort).
- **Gespiegelte Kopie**: `.devin/agents/<name>.md` (Devin-Discovery).
- **Identitäts-Pflicht**: beide Dateien müssen jederzeit inhaltsgleich sein.
- **Drift-Check**: bei jeder Profil-Änderung verifiziert der bearbeitende Agent die Identität beider Kopien (diff). Der Orchestrator prüft die Identität zusätzlich bei Profil-Registrierungen und -Änderungen im GCR-Prozess.

## Profil-Governance

- Jedes Subagent-Profil braucht einen eigenen GCR — Anlage wie Änderung an `allowed-tools`, `model`, `max-nesting` oder System-Prompt. **Ausnahmen**: (a) `model:`-Pin-Wechsel auf ein bereits whitelisted Modell — der Freigabeweg ist das Whitelist-Regime (`agent-system/model-whitelist.md`), nicht der GCR; (b) Profile, die im Rahmen eines freigegebenen Batch-Migrations-GCR nach dem Standard-Template angelegt werden, erfüllen die Einzel-GCR-Pflicht — Abweichungen vom Template/Tool-Mapping brauchen weiterhin eigene GCRs.
- Jedes Profil erhält: Registry-Eintrag in `agent-system/agent-registry.md`, Mailbox `agent-system/agents/<name>/` (inbox/outbox/archive) und eine agent-eigene `AGENTS.md` (Framework-Einordnung).
- Namenskonvention: `kiaf-`-Präfix.
- Profil-Aufnahme erfolgt bei Session-Start — neue/geänderte Profile brauchen eine neue Devin-Session; in-session Spawns nutzen den Session-Start-Snapshot.
- exec-Grenzzeile (harmonisierte Standardzeile gemäß §Grenzen der Subagenten — exec-Verwendungs-Whitelist) ist Pflicht-Prüfpunkt bei Profil-Edits und Onboarding (GCR-2026-10-27-008).
- **Acceptance-Kriterium Profil-Sichtbarkeit (R5, GCR-2026-10-27-008):** Ein Subagent-Profil gilt erst als aktiv, wenn es in der Runtime-Profil-Liste erscheint (Session-Start-Effekt beachten). Persistente Sichtbarkeits-Diskrepanzen werden als Befund gemeldet.
- **Muster-Klausel Verifikations-Ausnahme** (B-4-3 — jedes neue `kiaf-`-Profil enthält sie bei Erstellung; der Profil-GCR prüft sie mit): „Kennzeichnet der Auftrag — Spawn-Prompt bzw. die referenzierte Inbox-TaskAssignment — den Task ausdrücklich als *Verifikations-Spawn*, entfällt die TaskResult-Pflicht; kurze Chat-Rückmeldung an den Parent genügt."

## Migrationsmodell bestehender Agenten

Bestehende Chat-Agenten werden nicht ersetzt, sondern migriert:

1. **Rolle bleibt kanonisch**: `agent-system/agents/<name>/AGENTS.md` bleibt die Rollen-Definition. Das Subagent-Profil ist ein dünner Laufzeit-Adapter: verweist auf die Rollen-AGENTS.md, deklariert `allowed-tools`, trägt Mailbox- + Identifikations-Disziplin.
2. **Mailbox-Wiederverwendung**: Migrations-Profile nutzen die bestehende Mailbox `agent-system/agents/<name>/` — Historie und Routing bleiben erhalten, keine neue `kiaf-<name>`-Mailbox für migrierte Rollen.
3. **Namenskonvention**: Profil `kiaf-<name>` zeigt auf Mailbox/Rolle `<name>` (z.B. `kiaf-code-reviewer`).
4. **Kernarbeit = Tool-Mapping je Rolle**: `allowed-tools` muss zur Rolle passen. Read-only-Rollen migrieren zuerst; Rollen mit `exec`-/Git-/MCP-Bedarf folgen später — bis dahin greift der Fallback „Task benötigt Tools/Rechte außerhalb des Profils".
5. **Wellenplan statt Einzel-GCRs**: Migration erfolgt in Wellen per einem Batch-Migrations-GCR (Standard-Profil-Template + Wellendefinition + Tool-Mapping-Tabelle je Rolle). Welle 1 = Read-only-Advisory, Welle 2 = Implementierung, Welle 3 = MCP/externe Systeme.
6. **Übergangs-Parallelbetrieb**: nicht-migrierte Rollen laufen weiter über Multi-Chat (Fallback-Katalog). Keine Rolle wird abgeschaltet, bevor ihr Profil produktiv verifiziert ist.

**Migrations-Status (Stand 2026-10-27):** Welle 1: 8 Profile registriert, Produktiv-Verifikation ausstehend; Welle 2/3: nicht existent (ausgeklammert — bedarfsgetriebene Migration nach W1-Verifikation, GCR-2026-10-27-008).

## Spawn-Regeln

- **Transparenz-Protokoll** (bindend, vor jedem Spawn): Chat-Ankündigung `[Orchestrator] Spawn: <profil> — <task-id> — <fg|bg>` + Eintrag ins Spawn-Log im `session-status.md`.
- **Parallel-Limit**: Subagent-Spawns zählen zum allgemeinen Parallel-Agenten-Limit (Default 3, projekt-anpassbar). Kein separates Subagent-Deckel.
- **`max-nesting` bleibt ungesetzt** — keine verschachtelten Subagent-Spawns.
- **Spawn-Prompt minimal**: verweist auf die Inbox-TaskAssignment (siehe Inbox-First-Ablauf) — abgeleitet aus `agent-system/handoff-prompt-template.md`, ohne Chat-Fenster-Anweisungen. Mindest-Redundanz (R6): eine 1-Satz-Task-Summary + Task-ID ist zulässig.
- **Form-Auswahl-Regel** (Drift-Prävention, GCR-2026-10-27-008): Multi-Chat-Handoffs folgen dem `handoff-prompt-template.md` (Voll-/Kurzform); die Minimalform gilt ausschließlich für `run_subagent`-Spawns — keine dritte Form.
- **Verifikations-Spawns** (reine Laufzeit-Verifikation ohne Arbeitsergebnis): erhalten eine Inbox-TaskAssignment mit explizitem Verifikations-Flag und brauchen kein Mailbox-TaskResult — kurze Chat-Rückmeldung genügt. Kennzeichnung im Spawn-Log.
- **Orchestrator-Session-Handoff entfällt beim Spawn** — die Parent-Session läuft weiter; er kann jedoch bei **TaskResult-Completion** greifen (session-entkoppelte Verarbeitung, §TaskResult-Verarbeitung). Bei Multi-Chat-Handoffs gilt der Session-Handoff unverändert.

## Mailbox-Pflicht (Zwei-Kopien-Modell)

Subagenten mit `write`-Zugriff schreiben ihr TaskResult selbst:

1. Source-Kopie: `agent-system/agents/<name>/outbox/`
2. Zustellkopie: `agent-system/agents/orchestrator/inbox/`
3. Gleiche Message ID, Format nach `agent-system/message-template.md`.

**Fallback (M-5a)**: Kann der Subagent nicht schreiben (Tool-Gap, Devin-Version < Mindestversion), liefert er den TaskResult-Entwurf an den Parent. Der Orchestrator legt orchestriert ab (Zwei-Kopien, Hash-Verifikation) und dokumentiert den Fallback im Spawn-Log.

**Mindestversion**: `write`-Grant via `allowed-tools` erfordert Devin ≥ v3000.11.1. Darunter gilt der M-5a-Fallback.

## Spawn-Log im session-status

Der Orchestrator dokumentiert jeden Spawn im `session-status.md` (vgl. `agent-system/session-continuity-policy.md`, Audit-Log):

- Profil, Task ID, Zeitstempel, fg/bg, Modus (einzeln/parallel)
- Message ID der Inbox-TaskAssignment (Inbox-First)
- SHA256-Hash der Target-Inbox-Zustellkopie (Delivery-Check — R2b, GCR-2026-10-27-008)
- Ergebnis (done/blocked/failed), Message ID des TaskResult oder Fallback-/Verifikations-Vermerk
- Archivierungs-Vermerk: „archiviert durch Agent" (Selbst-Archivierung bestätigt) oder „nachgeholt" (Orchestrator-Gegenprobe)
- Modell (Pin oder „router-default")

## QS-Pflicht des Orchestrators

Der Orchestrator verifiziert jedes Subagent-TaskResult auf Plausibilität und Fakten vor Weiterverarbeitung (Beleg: e2-Faktenfehler im PoC). Kein blindes Übernehmen von Subagent-Aussagen — Stichproben-Verifikation faktischer Behauptungen über den Repo-Zustand ist Pflicht.

## Grenzen der Subagenten

- Zustandslos: kein Session-Gedächtnis — gesamter Kontext geht über den Spawn-Prompt und die Inbox-TaskAssignment.
- Kein `ask_user_question`: Eskalation läuft über den Parent (Open Questions im TaskResult).
- Keine Git-Schreibaktionen: die delegierte Commit-/Push-Autonomie (`agent-system/git-delegation-policy.md`, GCR-2026-10-27-008) gilt **nicht** für Subagenten — zustandslose Worker; Git-Schreib bleibt zentral beim Orchestrator/Parent. Ebenso keine Secrets, keine Löschungen — sofern nicht per GCR anders festgelegt.
- **Live-Ops via Subagent verboten bis eigenem GCR** (R4, GCR-2026-10-27-008): Voraussetzungen eines künftigen Live-Ops-Subagent-GCR sind Foreground-Pflicht, Kommando-Mirror-Pflicht, Übernahme der Bestands-Schutz/Negativlisten (`agent-system/server-operations-policy-template.md` bzw. der instanziierten Projekt-Policy) und Dokumentation des bg-auto-deny-Verhaltens.
- `allowed-tools` ist die Durchsetzungsebene; Pfad-Disziplin (z.B. nur Mailbox-Pfade) ist Verhaltenspflicht im Profil/AGENTS.md.
- **exec-Verwendungs-Whitelist** (normativ, GCR-2026-10-27-008): `exec` ist erlaubt **nur lokal** für (a) `Move-Item`-Archivierung eigener Assignments, (b) lokale read-only Checks (Listings, `git status`/`diff` lesend, `rev-parse`, Hash-Checks), (c) im TaskAssignment explizit deklarierte lokale Kommandos — die Deklaration hebt die Negativliste nie auf, (d) lokale Build-/Test-/Lint-Läufe im Task-Scope (Rollen mit Build-/Test-Auftrag). **Verboten:** `git` schreibend (commit/push/checkout/-b — Git-Schreib bleibt zentral Orchestrator/Parent, GCR-2026-10-27-008), `ssh`/Remote-Zugriff jeglicher Art (Live-Ops = Multi-Chat, R4), `.env`/Secrets-Zugriff, Löschungen außerhalb der eigenen `archive/`-Verschiebung, Package-Installationen außerhalb Task-Scopes, destruktive Kommandos. Jedes kiaf-Profil trägt die harmonisierte exec-Grenzzeile — Pflicht-Prüfpunkt bei Profil-Edits/Onboarding (§Profil-Governance).

## Menschliche Hoheit unverändert

- Commits, Pushes, Deployments, Governance-Entscheide, AGENTS.md-Änderungen bleiben Mensch-Sache — Subagent-Aktivierung ändert daran nichts.
- Modell-Auswahl folgt dem Whitelist-Regime: `agent-system/model-whitelist.md` (Default-Start, Kosteneffizienz-Prinzip, Mensch-Entscheid).

## Projekt-Modus

- **Bestehende Projekte** (laufende Onboarding-Kopien): Subagent-Modus ist **Opt-in** — Übernahme nur per Sync + explizite menschliche Freigabe im Projekt. Projekt-AGENTS.md, die „Multi-Chat-Workflow verpflichtend" deklarieren, bleiben bis zur Opt-in-Freigabe maßgeblich. Nach Opt-in gilt dort Subagent-First als Default.
- **Neue Onboardings**: Subagent-Modus ist Teil der Kopie — **Opt-out dokumentierbar** (Projekt kann ihn deaktivieren; Abfrage im Onboarding, siehe `docs/onboarding-greenfield.md` / `docs/onboarding-brownfield.md`).
- Multi-Chat bleibt überall der dokumentierte Fallback.

## Retry/Recovery

Subagent-Fehlschläge folgen dem allgemeinen Retry-Verfahren (`agent-system/agent-communication-policy.md`): max. 1 Retry mit Fehlerhinweis, danach `blocked` + Mensch informieren. Retry-Spawns werden im Spawn-Log mit Versuchs-Nummer dokumentiert.

## Abschlussregel

Subagenten sind orchestrator-delegierte Worker — kein zweiter Kommunikationspfad. Orchestrator-as-Hub gilt unverändert: Subagenten kommunizieren nur mit dem Orchestrator (Mailbox), nie direkt mit anderen Agenten.
