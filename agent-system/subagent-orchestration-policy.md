# Subagent-Orchestrierung Policy

## Zweck

Diese Policy definiert den Subagent-First-Modus für die Aktivierung von Agenten über Custom Subagents (`run_subagent` in Devin / `Agent`+`SendMessage` in ZCode — gleichrangige Plattformen, `docs/platform-compatibility.md`) — mit dem Multi-Chat-Workflow als dokumentiertem, plattformneutralem Fallback.

Rechtsgrundlage: GCR-2026-10-25-003 (Accepted adapt, Bedingungen A-1 bis A-6, verifiziert durch PoC T-POC-001, K1–K8), GCR-2026-10-25-004 (Verifikations-Spawn-Ausnahme, B-4-1 bis B-4-3), GCR-2026-10-25-005 (Subagent-First + Mailbox-Parität, B-5-1 bis B-5-6 + Migrationsmodell Teil C). GCR-2026-10-25-001 (befristete Ausnahme) ist durch diese Policy abgelöst. Zeiger-Ergänzung: GCR-2026-10-30-039 (Scope-Hoheit). Live-Ops-Öffnung: GCR-2026-10-30-040 (bounded, Ops-Klasse S für `kiaf-devops`). Saturation-Regime: GCR-2026-10-31-031 (Parallel-Saturation-Modus, Limit bis 10). Session-Grenzen-Regime: GCR-2026-11-05-042 (B1 Spawn-Freeze, B4-Schwelle ~70 %). DelegationRequest-/Parent-Attribution-Regime: GCR-2026-11-16-044 (`agent-system/delegation-request-policy.md`, inkl. OQ-9-Gleichbehandlung Self-Spawn). Operativ-Default: GCR-2026-11-23-053 (Parallelität-by-default + Freeze-Override-Anbiete-Pflicht).

## Grundregel: Subagent-First (Devin), Multi-Chat als Fallback

Der Orchestrator aktiviert Agenten auf zwei Wegen:

1. **Subagent-Spawn** (Default bei Profil-Match): Passt ein registriertes `kiaf-`-Profil auf den Task, aktiviert der Orchestrator per `run_subagent` (Devin) bzw. `Agent`/`SendMessage` (ZCode) — ohne zusätzliches Chat-Fenster.
2. **Multi-Chat-Handoff** (Fallback, plattformneutral): Handoff-Prompt → User öffnet neues Chat-Fenster.

**Fallback-Katalog** — Multi-Chat greift, wenn:

- kein registriertes `kiaf-`-Profil für die Rolle existiert
- die Plattform kein Subagent-Spawnen unterstützt (z. B. Windsurf/Cascade)
- der Task Mensch-Dialog erfordert (Subagenten haben kein `ask_user_question` — in ZCode per `disallowedTools` gesperrt)
- der Mensch explizit Multi-Chat wählt
- der Task Tools/Rechte außerhalb des Profils benötigt (`allowed-tools`-/`tools`-Lücke)

## Inbox-First-Ablauf (Mailbox-Parität)

Subagent-Tasks laufen mailbox-gleich wie Chat-Agent-Tasks — die Mailbox ist die Single Source, der Spawn-Prompt nur ein Verweis:

1. **TaskAssignment schreiben** (vor dem Spawn): Source-Kopie `agent-system/agents/orchestrator/outbox/` + Zustellkopie `agent-system/agents/<ziel>/inbox/` — gleiche Message ID, Format `agent-system/message-template.md`, Delivery-Check per Datei-Listing.
2. **Minimaler Spawn-Prompt**: „Du bist <profil> im Projekt `<repo-absoluter-pfad>`, Task T-NNN — lies deine Inbox `agent-system/agents/<ziel>/inbox/` und bearbeite die TaskAssignment." Der Projekt-Root im Prompt verankert alle relativen Pfade (Mehr-Projekt-IDE, GCR-2026-10-26-020). Kein duplizierter Aufgabentext — **Ausnahme R6 (GCR-2026-10-25-017):** eine 1-Satz-Task-Summary + Task-ID ist zulässig (Mindest-Redundanz als Absicherung gegen beidseitigen Assignment-Verlust); die volle Aufgabe bleibt ausschließlich in der Inbox-TaskAssignment.
3. **Subagent verarbeitet** die Inbox-Nachricht wie ein Chat-Agent (lesen → arbeiten). Nach erfolgreichem Zwei-Kopien-TaskResult-Versand verschiebt er sein verarbeitetes TaskAssignment selbst in die eigene `archive/` (Status done) — **nur** das eigene Assignment, nie andere Inbox-Nachrichten (Selbst-Archivierung, GCR-2026-10-25-017).
4. **Abschluss**: TaskResult als Zwei-Kopien (eigene `outbox/` + `orchestrator/inbox/`).
5. **Archivierungs-Gegenprobe** (verbindlich): Der Orchestrator prüft bei TaskResult-Eingang, ob die Ziel-Inbox-TaskAssignment vom Agenten selbst archiviert wurde; falls nicht, holt er die Archivierung nach. Vermerk im Spawn-Log: „archiviert durch Agent" bzw. „nachgeholt".

### TaskResult-Verarbeitung (session-entkoppelt)

Ergebnisverarbeitung ist inbox-getrieben, nicht sessions-gebunden — der auswertende Orchestrator muss nicht die Spawn-Session sein. Bei Subagent-Completion-Notification gilt (GCR-2026-10-25-019):

- **Übergabe (Default):** Die Spawn-Session vermerkt „Verarbeitung an Folge-Session übergeben" im Spawn-Log/session-status und liefert dem Menschen den Orchestrator-Session-Handoff-Prompt (`agent-system/orchestrator-session-handoff-template.md`) mit explizitem Verweis auf die Message ID(s) der wartenden Inbox-Nachricht(en). Mit Aushändigung des Handoff-Prompts geht die Verarbeitungshoheit **exklusiv** an die Folge-Session — die Spawn-Session verarbeitet/archiviert die Nachricht nicht mehr selbst.
- **Sofort-Verarbeitung (Ausnahme):** Reicht die verbleibende Kontext-Kapazität der Spawn-Session für die vollständige Verarbeitung (Verifikation + Archivierung + Briefing), darf sofort verarbeitet werden — dann wird **kein** Handoff-Prompt geliefert. Entscheid + Kurzbegründung (Kapazitäts-Selbsteinschätzung) im Spawn-Log festhalten.
- Beide Pfade schließen sich aus. Jede Orchestrator-Session prüft vor Verarbeitung eines TaskResult, ob es bereits verarbeitet wurde (Spawn-Log-/Archive-Gegenprobe).
- Der Handoff-Prompt wird **frühestens bei 0 laufenden Subagent-Spawns** ausgehändigt (B1/B4, `session-continuity-policy.md` §Kontext-Budget-Regel — Richtwert ~70 %); bis dahin Übergabe-Vermerk im Spawn-Log — keine zusätzliche Mensch-Freigabe. Bei mehreren wartenden Completions: 1 gemeinsamer Handoff-Prompt.
- Verifikations-Spawns erzeugen kein TaskResult — Entkopplung entfällt dort.

## Profil-Ablage: Kanonik und 3-Wege-Mirror (GCR-2026-12-21-010, adaptiert aus OWS GCR-2026-12-02-082)

- **Kanonisch**: `.agents/agents/<name>.md` (plattformneutraler Ablageort).
- **Devin-Mirror**: `.devin/agents/<name>.md` (Devin-Discovery) — **byte-identisch** zur kanonischen Kopie.
- **ZCode-Variante**: `.zcode/agents/<name>.md` — **fachlich synchron, nicht byte-identisch**: ZCode-spezifisches Frontmatter (`name`, `description`, `model` + `thoughtLevel` Einheits-Pin gemäß `agent-system/model-whitelist.md` §ZCode-Harness, `tools`/`disallowedTools`, `injectAgentsMd: true`) + Tool-Mapping-Kopfzeile im Body (`agent-system/subagent-orchestration-policy.md` §Tool-Mapping ZCode); Satz-Gleichheit ist Pflicht (alle 17 Profile in allen drei Ablagen).
- **Drift-Check**: bei jeder Profil-Änderung verifiziert der bearbeitende Agent `scripts/agent-system/sync-profiles.sh --check` (bzw. diff/cmp: `.agents`↔`.devin` byte-identisch, `.zcode` Satz + Einheits-Pin). Der Orchestrator prüft zusätzlich bei Profil-Registrierungen und -Änderungen im GCR-Prozess. **Dokumentierte Harness-Abweichungen** (z. B. Harness-exklusive Tool-Freigaben mit GCR-Vermerk) sind whitelisted — Abweichung ohne GCR-Vermerk = Befund.
- **Tool-Mapping ZCode** (Norm-Mapping für Profil-Übersetzung): `read`/`write`/`edit` → `Read`/`Write`/`Edit`, `exec` → `Bash`, `grep`/`glob` → `Grep`/`Glob`, `web_search`/`webfetch` → `WebSearch`/`WebFetch`, `run_subagent` → `Agent` (nur `self-spawnable`-Profile), `ask_user_question` → `AskUserQuestion` (immer gesperrt via `disallowedTools`).
- **Hot-Reload (ZCode):** Profil-/Skill-/Command-Änderungen sind in ZCode ohne Session-Neustart wirksam; Devin-Profile werden bei Session-Start gecacht (neue/geänderte Profile brauchen dort eine neue Session). Der Acceptance-Kurs gilt je Harness.

## Profil-Governance

- Jedes Subagent-Profil braucht einen eigenen GCR — Anlage wie Änderung an `allowed-tools`, `model`, `max-nesting` oder System-Prompt. **Ausnahmen**: (a) `model:`-Pin-Wechsel auf ein bereits whitelisted Modell — der Freigabeweg ist das Whitelist-Regime (`agent-system/model-whitelist.md`), nicht der GCR; (b) Profile, die im Rahmen eines freigegebenen Batch-Migrations-GCR nach dem Standard-Template angelegt werden, erfüllen die Einzel-GCR-Pflicht — Abweichungen vom Template/Tool-Mapping brauchen weiterhin eigene GCRs.
- Jedes Profil erhält: Registry-Eintrag in `agent-system/agent-registry.md`, Mailbox `agent-system/agents/<name>/` (inbox/outbox/archive) und eine agent-eigene `AGENTS.md` (Framework-Einordnung).
- Pflicht-Prüfpunkt bei Profil-Anlage/-Änderung: Profil und Rollen-AGENTS.md tragen die Spawn-Autoritäts-Token (`spawnfähig`, `self-spawnable`, ggf. `Live-Ops`) konsistent zur Registry-SSOT.
- Namenskonvention: `kiaf-`-Präfix.
- Profil-Aufnahme: Devin bei Session-Start (neue/geänderte Profile brauchen eine neue Devin-Session; in-session Spawns nutzen den Session-Start-Snapshot); ZCode per Hot-Reload sofort.
- exec-Grenzzeile (harmonisierte Standardzeile gemäß §Grenzen der Subagenten — exec-Verwendungs-Whitelist) ist Pflicht-Prüfpunkt bei Profil-Edits und Onboarding (GCR-2026-10-27-028).
- **Acceptance-Kriterium Profil-Sichtbarkeit (R5, GCR-2026-10-25-017):** Ein Subagent-Profil gilt erst als aktiv, wenn es in der Runtime-Profil-Liste erscheint (Session-Start-Effekt beachten). Persistente Sichtbarkeits-Diskrepanzen werden als Befund gemeldet — Referenzfall `kiaf-explore` (T-GOV-017 M-7).
- **Muster-Klausel Verifikations-Ausnahme** (B-4-3 — jedes neue `kiaf-`-Profil enthält sie bei Erstellung; der Profil-GCR prüft sie mit): „Kennzeichnet der Auftrag — Spawn-Prompt bzw. die referenzierte Inbox-TaskAssignment — den Task ausdrücklich als *Verifikations-Spawn*, entfällt die TaskResult-Pflicht; kurze Chat-Rückmeldung an den Parent genügt."

## Migrationsmodell bestehender Agenten

Bestehende Chat-Agenten werden nicht ersetzt, sondern migriert:

1. **Rolle bleibt kanonisch**: `agent-system/agents/<name>/AGENTS.md` bleibt die Rollen-Definition. Das Subagent-Profil ist ein dünner Laufzeit-Adapter: verweist auf die Rollen-AGENTS.md, deklariert `allowed-tools`, trägt Mailbox- + Identifikations-Disziplin.
2. **Mailbox-Wiederverwendung**: Migrations-Profile nutzen die bestehende Mailbox `agent-system/agents/<name>/` — Historie und Routing bleiben erhalten, keine neue `kiaf-<name>`-Mailbox für migrierte Rollen.
3. **Namenskonvention**: Profil `kiaf-<name>` zeigt auf Mailbox/Rolle `<name>` (z.B. `kiaf-code-reviewer`).
4. **Kernarbeit = Tool-Mapping je Rolle**: `allowed-tools` muss zur Rolle passen. Read-only-Rollen migrieren zuerst; Rollen mit `exec`-/Git-/MCP-Bedarf folgen später — bis dahin greift der Fallback „Task benötigt Tools/Rechte außerhalb des Profils".
5. **Wellenplan statt Einzel-GCRs**: Migration erfolgt in Wellen per einem Batch-Migrations-GCR (Standard-Profil-Template + Wellendefinition + Tool-Mapping-Tabelle je Rolle). Welle 1 = Read-only-Advisory, Welle 2 = Implementierung, Welle 3 = MCP/externe Systeme.
6. **Übergangs-Parallelbetrieb**: nicht-migrierte Rollen laufen weiter über Multi-Chat (Fallback-Katalog). Keine Rolle wird abgeschaltet, bevor ihr Profil produktiv verifiziert ist.

**Migrations-Status (Stand 2026-11-26):** Welle 1 umgesetzt (GCR-2026-10-25-007: architect, code-reviewer, documentation, dsgvo, license, reviewer, security — Produktiv-Verifikation ausstehend). Welle 2 umgesetzt (GCR-2026-10-25-018: backend, frontend, database, test, devops `Live-Ops: bounded` (seit GCR-2026-10-30-040, Ops-Klasse S — zuvor `none`), governance — Produktiv-Verifikation + Runtime-Sichtbarkeit ausstehend). Welle 3: knowledge migriert (GCR-2026-11-23-058 **Option A**, Mensch-Entscheid 2026-11-26 — Profil `kiaf-knowledge` mit Obsidian-Write-Scope außerhalb Repo-Root; bounded Write-Scope-PoC `wiki/_poc-write-test.md` + Produktiv-Verifikation pending); ausstehend: github (PoC MCP-Toolnamen), update (optional dauerhaft Multi-Chat). Nicht migrierbar: orchestrator (Parent-Rolle), onboarding (`ask_user_question`-Pflicht).

## Spawn-Regeln

- **Transparenz-Protokoll** (bindend, vor jedem Spawn): Chat-Ankündigung `[Orchestrator] Spawn: <profil> — <task-id> — <fg|bg>` + Eintrag ins Spawn-Log im `session-status.md`.
- **Parallel-Limit**: **reguläre Orc-Aktivierungen** (Subagent-Spawn via Orc-Routing + Multi-Chat) zählen zum allgemeinen Parallel-Agenten-Limit (bis 10, Mensch-Entscheid 2026-10-31, GCR-2026-10-31-031 — ersetzt „Default 3, projekt-anpassbar"). Kein separates Subagent-Deckel; Auslastungs-Regeln: §Parallel-Saturation-Modus. **Differenzierung (GCR-2026-11-16-044, inkl. OQ-9):** delegierte Kinder — DelegationRequest-Kinder (`agent-system/delegation-request-policy.md` §B2.2) und Self-Spawn-Kinder (§Delegierte Spawns Regel 6) — sind **parent-attribuiert** und zählen nicht auf das Limit; Mengen-Bremsen = die jeweiligen Quota-Regime + Saturation-Overflow-Befund.
- **`max-nesting` bleibt ungesetzt** — keine verschachtelten Subagent-Spawns; **Ausnahme: Self-Spawn-Tiefe 1** für freigegebene Implementer-Profile (§Delegierte Spawns / Self-Spawn-Regime, GCR-2026-10-27-034).
- **Spawn-Prompt minimal**: verweist auf die Inbox-TaskAssignment (siehe Inbox-First-Ablauf) — abgeleitet aus `agent-system/handoff-prompt-template.md`, ohne Chat-Fenster-Anweisungen. Mindest-Redundanz (R6): eine 1-Satz-Task-Summary + Task-ID ist zulässig.
- **Form-Auswahl-Regel** (Drift-Prävention, GCR-2026-10-26-021): Multi-Chat-Handoffs folgen dem `handoff-prompt-template.md` (Voll-/Kurzform); die Minimalform gilt ausschließlich für Subagent-Spawns — keine dritte Form.
- **Kanal-Vorprüfung bei Live-Ops-Bezug** (GCR-2026-12-02-083 B1, adaptiert): vor jedem Spawn mit Live-Ops-Bezug prüft der Orchestrator Profil-Befugnis (Ops-Klasse), Harness-Kompatibilität des Kanals und Foreground-Pflicht (nächster Punkt) — Details `agent-system/preflight-checklist.md` §Live-Ops Preflight.
- **QS-Kurzformat-Spawn-Only-Ausnahme** (GCR-2026-12-15-094, adaptiert): Kurzformat-QS-Glieder (Stichproben-/Delta-/Verifikations-Checks) dürfen **ohne eigenes Inbox-TaskAssignment** als Spawn laufen, wenn (a) die Kette live im selben Batch läuft, (b) der Spawn-Prompt Task-ID, Scope und erwarteten Verdict trägt sowie das Freigabe-Äquivalent nennt, (c) die TaskResult-Pflicht unverändert bleibt, (d) der Spawn-Log-Eintrag `Spawn-Only (GCR-094-Adaption)` trägt. Vollformat bleibt für Konflikt-/Freigabe-relevante QS-Glieder Pflicht; Missbrauch (echte Arbeit ohne Assignment deklarieren) = Befund.
- **Verifikations-Spawns** (reine Laufzeit-Verifikation ohne Arbeitsergebnis): erhalten eine Inbox-TaskAssignment mit explizitem Verifikations-Flag und brauchen kein Mailbox-TaskResult — kurze Chat-Rückmeldung genügt. Kennzeichnung im Spawn-Log.
- **Orchestrator-Session-Handoff entfällt beim Spawn** — die Parent-Session läuft weiter; er kann jedoch bei **TaskResult-Completion** greifen (session-entkoppelte Verarbeitung, §TaskResult-Verarbeitung). Bei Multi-Chat-Handoffs gilt der Session-Handoff unverändert.
- **Foreground-Pflicht bei Live-Ops** (GCR-2026-10-30-040): Spawns, deren TaskAssignment eine `Live-Ops-Freigabe` trägt, werden ausschließlich im Vordergrund (`fg`) ausgeführt — kein bg-Spawn mit Live-Ops (bg-auto-deny: Hintergrund-Kommandos können ohne sichtbaren Fehler abgebrochen werden; das Verhalten ist beim Piloten im Spawn-Log zu beobachten/zu vermerken).
- **Spawn-Freeze bei Session-Grenze** (B1, GCR-2026-11-05-042): Ab Aushändigung eines Orchestrator-Session-Handoff-Prompts **oder** ab Überschreiten der Kontext-Schwelle (B4, Richtwert ~70 % — `session-continuity-policy.md` §Kontext-Budget-Regel) startet die Session **keine neuen Subagent-Spawns und keine neuen Multi-Chat-Routings** mehr. Bereits laufende Spawns/Assignments laufen zu Ende; eingehende TaskResults werden bei ausreichender Rest-Kapazität weiterhin verarbeitet und archiviert (Bestandsregel bleibt) — das Verbot betrifft nur **neue** Aktivierungen. **Vorrang (E-1):** der Freeze geht dem Auslastungs-Ziel des §Parallel-Saturation-Modus vor. **Self-Spawn-Scope (E-2):** ein laufender `self-spawnable`-Parent darf sein deklariertes Paket-Regime (≤2 Kinder, §Delegierte Spawns) zu Ende führen — das Kind ist Glied des laufenden Tasks, keine neue Aktivierung; Freeze ≠ Umgehung via Self-Spawn für *neue* Pakete. **Lift-Condition (E-3):** Freeze endet mit Session-Ende/Handoff-Vollzug; einzige In-Session-Aufhebung = dokumentierter Mensch-Override (Vermerk im session-status). Verstoß = Befund im session-status + RepeatedMistake-Kandidat (`improvement-backlog.md`).
- **Freeze-Override als Routine-Option** (GCR-2026-11-23-053): Trifft der Spawn-Freeze (B1/B4) ein, während neue Aktivierungen anstehen, legt der Orchestrator dem Menschen proaktiv eine Briefing-Zeile vor: „Freeze aktiv seit <Trigger> — <n> wartende Aktivierungen. Optionen: (a) Freeze halten (Standard), (b) Override für <Auswahl>." Der Lift-Mechanismus selbst bleibt unverändert (einzige In-Session-Aufhebung = dokumentierter Mensch-Override, E-3) — neu ist nur die **Anbiete-Pflicht**, damit Parken eine bewusste Mensch-Option statt eines stillen Systemzustands ist. Kein Override-Angebot bei ~70 %-Schwelle mit nahendem Handoff-Punkt ohne neue Auftragslage (dann ist Parken der Design-Zweck).
- **DelegationRequest-Spawns** (GCR-2026-11-16-044): der Orc aktiviert Kinder auf Basis eines `DelegationRequest` eines Fachagenten — Eingangs-Prüfkette, TaskAssignment-Ableitung, Quota und Grenzen: `agent-system/delegation-request-policy.md`. Spawn-Log-Markierung zusätzlich zu den Standard-Feldern: „delegiert von `<agent>` (DelegationRequest `<msg-id>`)". Der Spawn-Freeze (B1/B4) gilt auch für delegierte Spawns — eingehende Requests werden `geparkt` und der Folge-Session übergeben, nicht abgelehnt.

## Parallel-Saturation-Modus

Verankert per GCR-2026-10-31-031 (Mensch-Entscheid 2026-10-31: „alle 10 Parallel-Agenten auslasten sofern möglich und sinnvoll"; „alle Hebel sinnvoll, alles auf Subagenten auslagern"). Gilt für **alle Aktivierungsformen** — Subagent-Spawn bevorzugt, Multi-Chat nach Fallback-Katalog (OQ-Beschluss im Human-Decision-Block).

**Parallelität-by-default (verbindliches Operativ-Prinzip, IB-019, GCR-2026-11-23-053):** Unabhängige Aktivierungen (d. h. ohne deklarierte Abhängigkeit, keine sequenziellen Ketten-Glieder) werden grundsätzlich parallel gestartet — Subagent-Spawn bevorzugt im Hintergrund (`bg`), Multi-Chat nach Fallback-Katalog. Sequentiell wird nur bei belegtem Konflikt aus dem 4er-Katalog gearbeitet: (a) gleiches Live-Ziel (Host/Service), (b) Datei-Overlap der deklarierten Affected-Files-Scopes, (c) Git-Index-/Branch-Kollision, (d) geteilte mutable Ressourcen außerhalb der deklarierten Affected-Files-Scopes. Eine sequentielle Wahl ohne Katalog-Treffer ist im session-status mit 1-Zeilen-Begründung zu vermerken.

`fg` bleibt Pflicht wo bereits geregelt (Ops-Klasse S, §Spawn-Regeln Foreground-Pflicht) und dort zulässig, wo die sofortige Rückgabe des Spawns für den nächsten Orc-Schritt benötigt wird — Begründung im Spawn-Log.

1. **Ziel-Regel:** Der Orchestrator lastet unabhängige Tickets bzw. Task-Klassen-Ketten-Glieder parallel bis **10 Agenten-Aktivierungen** aus. Voraussetzungen: disjunkte Affected-Files-Scopes, keine Abhängigkeiten, vereinbare Risikoklasse. Nicht geeignet: sequenzielle Ketten-Glieder, Mensch-Gates, Live-Ops-Klassen außerhalb des Subagent-Profils; **Ops-Klasse S bleibt fg-sequenziell** und ist vom Saturation-Ziel ausgenommen (E-2). Die Disjunktheits-/Abhängigkeits-Guardrails der §Task-Queue-Disziplin (`orchestrator/AGENTS.md`) bleiben unverändert — unabhängige Tickets werden parallelisiert statt geblockt (E-5).
2. **Spawn-Titel-Konvention:** `T-NNN <rolle>: <thema>` — die Anzeige zeigt die Agenten-Rolle (Mensch-Vorgabe).
3. **Bundle-Ticket-Regel:** Mehrere unabhängige Kleinfindings/Queue-Items dürfen als **ein** TaskAssignment gebündelt werden, wenn (a) gleicher Ziel-Agent + gleicher Ordner-Scope, (b) jedes Item einzeln im TaskResult dokumentiert wird, (c) kein Item implizit einen Mensch-Entscheid braucht, (d) alle Items die gleiche `Task-Klasse:` tragen (E-3).
4. **Entscheid-Batch-Disziplin:** OQs/offene Entscheide werden gesammelt und als **ein** Briefing-Block vorgelegt (kein Item-Drip) — sofern nicht blockierend; jedes Item im Batch trägt sein eigenes `D-Klasse:`-Tag + 1-Zeilen-Begründung (E-1, `decision-classification-policy.md` Pflicht 1).
5. **Delegations-Klarstellung (keine Neueung):** Subagenten = Repo-Arbeit + QS; Commits/Pushes bleiben zentral beim Orchestrator/Parent — **Subagenten haben keine Git-Schreibrechte** (M-1-Korrektur; §Grenzen der Subagenten, `git-delegation-policy.md` §Scope). Bleibt beim Menschen: ≥D-MED-Entscheide (Architektur, Feature-Scope, Security/DSGVO, Governance, AGENTS.md-Änderungen, GitHub-Schreibaktionen). Bleibt Multi-Chat: Live-Ops A+/B+ (Multi-Chat-Klasse — T-021ar-Präzedenz).
6. **Vorrang Spawn-Freeze (E-1, GCR-2026-11-05-042):** Das Saturation-Auslastungs-Ziel gilt nur bis zur B1-/B4-Schwelle — ab Handoff-Aushändigung oder ~70 % Kontext greift der Spawn-Freeze (§Spawn-Regeln); keine neuen Aktivierungen trotz freier Slots.

## Delegierte Spawns / Self-Spawn-Regime

**Geltung + SSOT:** die `self-spawnable`-Kennzeichnung in `agent-system/agent-registry.md` ist die Whitelist-SSOT. Die Erlaubnis gilt **rollenweit** — für das `kiaf-`-Profil und den Multi-Chat-Parent derselben Rolle. Nicht-gekennzeichnete Profile/Rollen dürfen keine Self-/Kind-Spawns; Erweiterung nur per Mini-GCR. Freigegebene Implementer-Profile dürfen `run_subagent` zur Selbst-Delegation nutzen: Der Parent spawnt Kinder des eigenen Profils, die partitionierte Arbeitspakete mit frischem Kontext bearbeiten. Zweck ist Kontext-Drift-Regulierung bei großen Implementierungs-Tasks — die Delegation ist internes `implementer`-Glied, keine eigenen Ketten-Glieder, keine eigene `Task-Klasse`. **Abgrenzung DelegationRequest:** Cross-Role-Pakete, nicht-spawnfähige Profile und Pakete jenseits der Self-Spawn-Quota laufen über `DelegationRequest` an den Orc (`agent-system/delegation-request-policy.md`, GCR-2026-11-16-044) — Doppelnutzung eines identischen oder überlappenden Pakets über beide Wege = Prozessverstoß.

0. **Schwelle/Gate (richtungsweisend):** Self-Spawn nur, wenn der Task groß genug für Einzelkontext-Drift ist UND in ≥2 disjunkte parallelisierbare Arbeitspakete zerlegbar ist. Heuristik: Umfang jenseits ~30–40 Min Einzelkontext oder mehrere unabhängige Deliverables. Kleine/mittlere Tasks werden direkt bearbeitet — Ziel ist Drift-Verhinderung, nicht Delegation um der Delegation willen; kein dokumentierter Paketplan = kein Spawn.
1. **Nur eigenes Profil** — `kiaf-backend` spawnt `kiaf-backend`, `kiaf-devops` spawnt `kiaf-devops`, `kiaf-frontend` spawnt `kiaf-frontend`; Cross-Role-Spawns bleiben Orchestrator-Sache.
2. **Tiefe hart 1** — nur der Parent darf spawnen, Kinder nie. Durchsetzung dreistufig: Flag `delegated-child: true` im `DelegationAssignment` + konditionaler Profil-Absatz + Prompt-Constraint („kein `run_subagent`") im Kind-Prompt. Restrisiko: kein Telemetrie-Nachweis gegen illegale Enkel-Spawns → dokumentierte Assumption, Pilot-Beobachtung.
3. **Paket-Schnürung + Torpedo-Regel:** Der Parent zerlegt den Task vor dem Spawn in disjunkte Pakete (je Paket Ziel, Affected Files ⊆ Parent-Affected-Files, Akzeptanzkriterien/DoD). Überlappende Scopes sind verboten — Disjunktheit gilt auch für geteilte mutable Ressourcen (Lockfiles, Build-/Test-Artefakte, Migrations-Sequenzen, Shared-State). Je-Kind-Affected-Files werden im TaskResult-Spawn-Log deklariert (Prüf-Anker für Orchestrator-QS). Der Parent startet die Kinder, konsolidiert ihre Antworten, löst Konflikte und bleibt für das Gesamt-Ergebnis verantwortlich (Qualitäts-Check vor dem TaskResult).
4. **Übergabe via `DelegationAssignment`** (Message-Type, `agent-system/message-catalog.md` §Message Types): Der Parent legt das Arbeitspaket als Nachricht in der eigenen Rollen-Inbox ab; das Kind liest es per Inbox-First und archiviert es nach Abschluss selbst (Selbst-Archivierung analog GCR-2026-10-25-017).
5. **Child-Reporting mailbox-neutral:** ausschließlich `run_subagent`-Rückgabewert an den Parent — kein Mailbox-TaskResult, keine Inbox-Nachrichten des Kindes; Ergebnisse erreichen den Hub nur konsolidiert über das Parent-TaskResult.
6. **Budget:** ≤2 gleichzeitige Kinder je Parent. **Parent-Attribution (OQ-9-Mensch-Entscheid, GCR-2026-11-16-044):** Self-Spawn-Kinder zählen **nicht** auf das globale Parallel-Agenten-Limit („es können soviele Agenten gespawnt werden wie benötigt" — kein hartes globales Deckel für Kind-Spawns); die Mengen-Bremsen sind dieses Quota-Regime + der Saturation-Overflow-Befund beim Orc (analog `agent-system/delegation-request-policy.md` §B2.2).
7. **Child-Log (verbindliches Prüfartefakt):** Das Parent-TaskResult enthält pro Kind einen strukturierten Block — (a) Paket-Ziel + DoD, (b) deklarierte Affected Files, (c) Ergebnis-Status, (d) WT-Artefakte-Zuordnung (welche Dateien das Kind tatsächlich geändert/erstellt hat; Deklariert-vs-Tatsächlich-Abgleich), (e) Kollisionen/Abweichungen. Fehlender Child-Log-Block = unvollständiges TaskResult → Nachforderung. **Orchestrator-Nachzug (E-1):** Child-Log-Einträge werden ins `session-status.md`-Spawn-Log übernommen; QS = Stichproben-Check der Disjunktheits-/Subset-Deklaration und des Deklariert-vs-Tatsächlich-Abgleichs.
8. **Unverändert:** Live-Ops-Bann — Kinder erben nie Live-Ops (auch nicht die bounded Klasse-S-Erlaubnis des `kiaf-devops`-Parents, B-8 GCR-2026-10-30-040); devops-Kinder = **Vorbereitung only** (Skripte, Config, Analyse, Runbooks als Repo-Artefakte), die Live-Ausführung bleibt ausschließlich dem Parent vorbehalten (auch wenn der Parent eine `Live-Ops-Freigabe` trägt). Git-Regime — Kinder erben nie Git-Delegation (auch nicht von Multi-Chat-Parents mit `Git-Freigabe:`-Vermerk). Kein Secret-/GitHub-/Wiki-Zugriff über das Profil-Regime hinaus; Schutz-Glieder der Workflow-Chains bleiben Orchestrator-geroutet.
9. **Kind-Retry:** max 1, Parent-Entscheid, im Spawn-Log dokumentiert; wiederholtes Kind-Versagen → Parent meldet `blocked` an den Orchestrator statt Endlos-Delegation.
10. **Geltung beider Handoff-Formen:** Subagent-Spawn UND Multi-Chat — ein Chat-Parent derselben Rolle darf identisch spawnen und dokumentiert Kind-Spawns ebenfalls im TaskResult-Spawn-Log.
11. **Profil-Kontrakt-Dualität:** `DelegationAssignment` trägt Flag `delegated-child: true`; das Profil enthält den konditionalen Self-Spawn-Absatz + Mailbox-Abschluss-Kind-Klausel; alle drei Profil-Ablagen `.agents/` + `.devin/` + `.zcode/` bleiben synchron (3-Wege-Drift-Check-Pflicht, §Profil-Ablage).
12. **Pilot:** erster produktiver Einsatz bewusst klein; Abbruch-/Review-Trigger — Scope-Verletzung eines Kindes, bg-auto-deny-Beobachtung, fehlende Rückgabe, Kollision → Pflicht-Recheck vor Regel-Bestätigung. Erweiterung weiterer Implementer-Profile nur per Mini-GCR nach Pilot-Auswertung (E-5, vorgemerkt in `agent-system/improvement-backlog.md`). **Vermerk (GCR-2026-10-29-036):** die E-5-Vorbedingung wurde für `kiaf-frontend` per Mensch-Entscheid 2026-10-29 aufgehoben — dessen erster produktiver Self-Spawn gilt selbst als Pilot-Einsatz (session-status-Vermerk beim ersten Auftreten).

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
- SHA256-Hash der Target-Inbox-Zustellkopie (Delivery-Check — R2b, GCR-2026-10-25-017)
- Ergebnis (done/blocked/failed), Message ID des TaskResult oder Fallback-/Verifikations-Vermerk
- Archivierungs-Vermerk: „archiviert durch Agent" (Selbst-Archivierung bestätigt) oder „nachgeholt" (Orchestrator-Gegenprobe)
- Modell (Pin oder „router-default")
- bei delegierten Spawns (Self-Spawn): Child-Log-Einträge des Parent-TaskResults (Nachzug-Pflicht, §Delegierte Spawns / Self-Spawn-Regime); bei DelegationRequest-Spawns: Markierung „delegiert von `<agent>` (DelegationRequest `<msg-id>`)" (§Spawn-Regeln)

## QS-Pflicht des Orchestrators

Der Orchestrator verifiziert jedes Subagent-TaskResult auf Plausibilität und Fakten vor Weiterverarbeitung (Beleg: e2-Faktenfehler im PoC). Kein blindes Übernehmen von Subagent-Aussagen — Stichproben-Verifikation faktischer Behauptungen über den Repo-Zustand ist Pflicht. Bei Live-Ops-Tickets zusätzlich: Stichproben-Abgleich des Kommando-Mirrors gegen den vom Skript erzeugten host-seitigen Gegenbeleg — Schutz gegen unterschlagende Selbstberichte.

## Grenzen der Subagenten

- Zustandslos: kein Session-Gedächtnis — gesamter Kontext geht über den Spawn-Prompt und die Inbox-TaskAssignment.
- Kein `ask_user_question`: Eskalation läuft über den Parent (Open Questions im TaskResult).
- Keine Git-Schreibaktionen: die delegierte Commit-/Push-Autonomie (`agent-system/git-delegation-policy.md`, GCR-2026-10-27-027) gilt **nicht** für Subagenten — zustandslose Worker; Git-Schreib bleibt zentral beim Orchestrator/Parent. Ebenso keine Secrets, keine Löschungen — sofern nicht per GCR anders festgelegt.
- **Live-Ops via Subagent** (R4, adaptiert): Live-Ops via Subagent ist ausschließlich dem Profil `kiaf-devops` delegierbar und nur in Projekten mit instanziierter Ops-Klassen-Policy. Pflichten je Live-Ops-Ticket: Foreground-Spawn, Kommando-Mirror ins TaskResult, keine generische Blanko-Freigabe, ein Deploy = ein deklarierter Aufruf, keine Vererbung an `delegated-child`-Kinder, keine `web_search`/`webfetch` im Live-Ops-Ticket, keine direkten `ssh`/`scp`-Argumente, keine Secrets. Ohne projektseitige Instanziierung oder vollständige Ticket-Deklaration → `blocked`.
- `allowed-tools` ist die Durchsetzungsebene; Pfad-Disziplin (z.B. nur Mailbox-Pfade) ist Verhaltenspflicht im Profil/AGENTS.md.
- **exec-Verwendungs-Whitelist** (normativ): `exec` ist erlaubt **nur lokal** für (a) `Move-Item`-Archivierung eigener Assignments, (b) lokale read-only Checks, (c) im TaskAssignment explizit deklarierte lokale Kommandos, (d) lokale Build-/Test-/Lint-Läufe im Task-Scope, (e) bounded Live-Ops nur für `kiaf-devops` und nur bei projektseitig instanziierter Ops-Klassen-Policy plus vollständig deklariertem committed Deploy-Skript. **Verboten:** `git` schreibend, direkter Remote-Zugriff jeglicher Art außerhalb eines deklarierten Skript-Steuerungspfads, `.env`/Secrets-Zugriff, Löschungen außerhalb der eigenen `archive/`-Verschiebung, destruktive Kommandos. Jedes kiaf-Profil trägt die harmonisierte exec-Grenzzeile — Pflicht-Prüfpunkt bei Profil-Edits/Onboarding.

## Menschliche Hoheit unverändert

- Commits, Pushes, Deployments, Governance-Entscheide, AGENTS.md-Änderungen bleiben Mensch-Sache — Subagent-Aktivierung ändert daran nichts.
- Modell-Auswahl folgt dem Whitelist-Regime: `agent-system/model-whitelist.md` (Default-Start, Kosteneffizienz-Prinzip, Mensch-Entscheid).
- Feature-Scope (WAS implementiert wird) bestimmt ausschließlich der Mensch — Regel: `agent-system/coding-policy.md` §Scope-Hoheit; Scope-Erweiterungen laufen als OQ/Empfehlung, nie als Eigen-Implementierung.

## Projekt-Modus

- **Bestehende Projekte** (laufende Onboarding-Kopien): Subagent-Modus ist **Opt-in** — Übernahme nur per Sync + explizite menschliche Freigabe im Projekt. Projekt-AGENTS.md, die „Multi-Chat-Workflow verpflichtend" deklarieren, bleiben bis zur Opt-in-Freigabe maßgeblich. Nach Opt-in gilt dort Subagent-First als Default.
- **Neue Onboardings**: Subagent-Modus ist Teil der Kopie — **Opt-out dokumentierbar** (Projekt kann ihn deaktivieren; Abfrage im Onboarding, siehe `docs/onboarding-greenfield.md` / `docs/onboarding-brownfield.md`).
- Multi-Chat bleibt überall der dokumentierte Fallback.

## Retry/Recovery

Subagent-Fehlschläge folgen dem allgemeinen Retry-Verfahren (`agent-system/message-routing-policy.md` §Retry- und Recovery-Verfahren): max. 1 Retry mit Fehlerhinweis, danach `blocked` + Mensch informieren. Retry-Spawns werden im Spawn-Log mit Versuchs-Nummer dokumentiert.

## Abschlussregel

Subagenten sind orchestrator-delegierte Worker — kein zweiter Kommunikationspfad. Orchestrator-as-Hub gilt unverändert: Subagenten kommunizieren nur mit dem Orchestrator (Mailbox), nie direkt mit anderen Agenten.
