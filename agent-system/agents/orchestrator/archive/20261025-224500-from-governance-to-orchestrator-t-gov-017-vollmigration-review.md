# Agent Message: TaskResult — Regel-Check „Vollmigration aller Agenten als Subagenten"

## Metadata

- Message ID: 20261025-224500-from-governance-to-orchestrator-t-gov-017-vollmigration-review
- Conversation ID:
- Task ID: T-GOV-017
- Message Type: TaskResult
- Source Agent: KI-Governance Agent
- Target Agent: Orchestrator Agent
- Created: 2026-10-25 22:45
- Priority: medium
- Status: new
- Human Approval Required: yes (Vorgehens-Entscheid Welle 2/3 liegt beim Menschen)
- Source Outbox Path: agent-system/agents/governance/outbox/
- Target Inbox Path: agent-system/agents/orchestrator/inbox/
- Related Message ID: 20261025-230000 (referenziert, nicht zugestellt — siehe Prozess-Abweichung); 20261025-233000-from-orchestrator-to-governance-gcr007-batch-migration-review

## Context

Regel-Check „Vollmigration aller Agenten als Subagenten": Policy-Konformität, Tool-Mapping je fehlender Rolle (Welle 2+3), Live-Ops-Subagent-Frage, Empfehlung zum Vorgehen (Batch-GCR Welle 2/3 vs. Einzel-GCRs vs. Nicht-Migration).

**Prozess-Abweichung (Pflicht-Meldung):** Die referenzierte GovernanceReviewRequest-Message `20261025-230000` wurde nicht in die Governance-Inbox zugestellt — Inbox leer, repo-weite Suche ohne Treffer; der Timestamp 23:00 liegt zudem in der Zukunft (Systemzeit 22:43). Aktivierung erfolgte per Direkt-Prompt (gleiche Abweichung wie dokumentiert bei T-GOV-007). Empfehlung an Orchestrator: Inbox-First-Pflicht (Zwei-Kopien + Delivery-Check) auch für Governance-Requests einhalten.

## Ergebnis / Findings

### 1. Policy-Konformität — Vollmigration ist bereits beschlossener Rechtsrahmen

- **GCR-2026-10-25-005 Teil C (Mensch-Amendment, Accepted adapt)**: Migrationsmodell verbindlich — kanonische Rollen-AGENTS.md + dünner Profil-Adapter + Mailbox-Wiederverwendung + Wellenplan per Batch-Migrations-GCR.
- **GCR-2026-10-25-007 (Accepted adapt, B-7-1 bis B-7-7)**: autorisiert die gebündelte Migration aller 17 Chat-Agenten in 3 Wellen inkl. Tool-Mapping-Tabelle und Verfahrensregeln. Der Batch-GCR ist bereits das freigegebene Instrument — er muss nicht erneut beschlossen werden.
- **`subagent-orchestration-policy.md` § Profil-Governance (b)**: Batch-Migrations-Profile nach Standard-Template erfüllen die Einzel-GCR-Pflicht; Abweichungen von Template/Tool-Mapping brauchen eigene GCRs.
- **Strukturell nicht migrierbar**: `orchestrator` (er ist der Spawner, kein Spawn-Ziel — in GCR-007 bereits festgelegt). `kiaf-explore` existiert produktiv.
- **Schutzregeln aktiv**: Übergangs-Parallelbetrieb + Produktiv-Verifikation je Rolle vor Wegfall des Multi-Chat-Wegs (Teil C-6, GCR-007 §4); Fallback-Katalog (B-5-6) greift für profil-fremde Tools/Rechte.

**Urteil Punkt 1**: Vollmigration ist policy-konform, solange sie innerhalb des GCR-007-Rahmens erfolgt. Kein Regelkonflikt gefunden.

### 2. Tool-Mapping je fehlender Rolle (GCR-007-Tabelle, 10 offene Rollen)

**Welle 2 — Implementierung (backend, frontend, test, database, devops):**

- Mapping `read, grep, glob, write, edit, exec` + exec-Scope B-7-4 (erlaubt Build/Test/Lint/lokal; verboten Git-Schreib, produktive Deployments, Secrets/`.env`, destruktiv) ist **konsistent mit den Rollen-AGENTS.md**: devops „Ask First: Deployment-/Produktionsänderungen" deckt sich mit dem exec-Verbot produktiver Deployments; database-Zusatzklausel (keine produktiven DB-Verbindungen) passt zum DDL-/Schema-Fokus (Mensch-Zusatz-Entscheid: database bleibt W2).
- **Konkretisierungs-Lücke**: „Projekt-Artefakt-Pfade (bei W2-Start konkretisiert)" — im Quell-Framework existiert kein Produkt-Code; der W2-Schreib-Scope ist hier effektiv mailbox + `docs/`/`agent-system`-Artefakte. Die eigentliche Projekt-Pfad-Konkretisierung ist pro Onboarding-Ziel zu leisten — Hinweis für B-7-7-artige Dokumentation auch in Welle 2 (Pfad-Whitelist je Profil vor Anlage festlegen).
- **Unverifiziert**: `edit`/`exec` in `allowed-tools` ist für `kiaf-`-Profile noch nicht produktiv verifiziert (PoC/W1 = read/grep/glob/write). W2-Profil-Anlage sollte mit einem Tool-Set-Verifikations-Spawn beginnen, sonst greift der B-5-6-Tool-Gap-Fallback laufend.

**Welle 3 — Meta/externe Systeme (github, knowledge, onboarding, update, governance):**

- **github**: `read, grep, glob, write + MCP github` passt zur Rollen-AGENTS.md (lesende MCP-Nutzung Always; Schreibaktionen Ask First — für Subagenten ohne `ask_user_question` strukturell nur Read-only-MCP sinnvoll; ggf. + `exec` für read-only `git -C` je Einzelprüfung). **Offen/unverifiziert**: ob Devin Custom Subagents MCP-Tools überhaupt nutzen können → verbindlicher Vorab-Test in der B-7-7-Einzelprüfung, exakte MCP-Tool-Namen dokumentieren.
- **knowledge**: Schreib-Scope liegt **außerhalb des Repos** (Obsidian `D:\Dokumente\Obsidian\KI-Agenten-Framework`) — dokumentierte Pfad-Ausnahme + `raw/`-Verbot muss ins Profil. Out-of-Repo-write für Subagenten unverifiziert → Vorab-Test Pflicht.
- **onboarding**: Cross-Repo-Schreiben in Zielprojekte + mehrere interaktive Mensch-Entscheidungspunkte (Opt-in-Abfragen, Projekt-Parameter). Die `ask_user_question`-Lücke wird hier häufig greifen → Fallback „Task erfordert Mensch-Dialog" bleibt für interaktive Teile der Normalweg; Profil sinnvoll für nicht-interaktive Teilaufgaben (Vorbereitung, Datei-Scaffolding). Einzelprüfung.
- **update**: Cross-Repo bidirektional (Quell-Paket lesen + Zielprojekt schreiben, breit). Die AGENTS.md trennt Dry-Run (keine Schreibzugriffe) vs. Normal — Profil-Mapping sollte Dry-Run-fähig mit minimalem Scope starten; Normal-Modus braucht die breiteste Pfad-Disziplin aller Profile → strengste B-7-7-Einzelprüfung. Zusatz: `kiaf-update` lebt logisch im Zielprojekt (dort liegt seine Mailbox) — Profil-Ablage im Projekt-`agent-system`, nicht im Quell-Framework.
- **governance**: bereits entschieden (GCR-007-Tabelle): mailbox-only Review-Betrieb; Umsetzungs-Tasks bleiben Chat-Agent. Konform und praxisbestätigt — Review-Tasks (wie dieser) sind subagent-tauglich, Umsetzungs-Edits nicht.

### 3. Live-Ops-Subagent-Frage

- Im Quell-Framework existiert **keine** instanziierte `server-operations-policy.md` — nur das Template (`agent-system/server-operations-policy-template.md`). Live-Ops-Delegation ist per Design eine **Projekt-Eigenschaft** (Onboarding-Instanziierung + Ops-Klassen-Whitelist).
- **B-7-4 verbietet produktive Deployments via exec** → ein Standard-`kiaf-devops` kann definitionsgemäß kein Live-Ops. Das ist policy-konform: eine Live-Ops-Öffnung wäre eine Abweichung vom Standard-Tool-Mapping → **eigener GCR im jeweiligen Projekt**.
- Konzeptionell kompatibel: das `Live-Ops-Freigabe`-Ticketfeld (message-template/handoff-prompt-template) passt zum Inbox-First-Modell — die Mensch-Freigabe liegt der TaskAssignment bei, kein Runtime-Dialog nötig (`ask_user_question`-Gap also kein Blocker). Audit-Pflicht (jedes Remote-Kommando + Output im TaskResult) ist mailbox-kompatibel.
- **Urteil Punkt 3**: Live-Ops gehört **nicht** in die Framework-Batch-Migration. Standard-`kiaf-devops` (W2, B-7-4-Scope: Repo modelliert, kein Live-exec) ist migrierbar; Live-Ops-Fähigkeit = projektspezifischer Einzel-GCR mit Ops-Klassen-Policy — kein Migrations-Blocker.

### 4. Empfehlung Vorgehen

**Optionen-Bewertung:**

| Option | Bewertung |
|---|---|
| Neuer Batch-GCR Welle 2/3 | **Nicht nötig** — GCR-007 ist das autorisierte Instrument (B-7-6); ein zweiter Batch-GCR wäre redundante Governance ohne neuen Regelgehalt. |
| Einzel-GCRs je Rolle | Nur bei **Abweichung** vom Template/Tool-Mapping (z.B. Live-Ops-exec-Öffnung, MCP-Schreibtools github, nicht-standard Scopes). W3-Einzelprüfung läuft als Notiz an GCR-007 oder Mini-GCR (B-7-7). |
| Nicht-Migration | Nur `orchestrator` strukturell ausgeschlossen (bereits beschlossen). Kein Policy-Bedarf für weitere Ausschlüsse — bedarfsgetriebene Priorisierung ist erlaubt. |

**Empfohlenes Vorgehen (verbindlich nur nach Mensch-Entscheid):**

1. **Zuerst Welle-1-Produktiv-Verifikation** — alle 7 W1-Profile sind „ausstehend" (Registry); GCR-007 Follow-Up #4 setzt W2 explizit „nach Welle-1-Verifikation". Das ist der **aktuelle Blocker** für jede Fortsetzung.
2. **Welle 2 bedarfsgetrieben** nach W1-Verifikation: Profil-Anlage unter GCR-007-Deckung mit konkretisiertem exec-Scope je Profil (B-7-4) + Pfad-Whitelist-Dokumentation + Tool-Set-Verifikations-Spawn (`edit`/`exec` unverifiziert!).
3. **Welle 3 nur bei konkretem Bedarf** + B-7-7-Einzelprüfung je Rolle (MCP-Fähigkeit, Out-of-Repo-write, Cross-Repo-Scope vorab testen; `kiaf-update`-Profil gehört ins Zielprojekt).
4. **Live-Ops**: nicht Framework-Gegenstand — Projekt-Einzel-GCR bei Ops-Klassen-Instanziierung.

**Zusatz-Beobachtung (Sachlage, keine Regel):** Im Quell-Framework haben die W2-Rollen faktisch kein Arbeitsvolumen (kein Produkt-Code) — Vollmigration hier ist Governance-Vollständigkeit, der Produktivitätsgewinn entsteht in onboardeten Projekten (nach Opt-in/Sync). Reihenfolge/Priorisierung ist Mensch-Entscheid.

## Related Files

- agent-system/governance-change-requests/GCR-2026-10-25-007-batch-migration-subagent-profile.md
- agent-system/governance-change-requests/GCR-2026-10-25-005-subagent-first-mailbox-paritaet.md (Teil C)
- agent-system/subagent-orchestration-policy.md
- agent-system/subagent-profil-template.md
- agent-system/agent-registry.md (Subagent-Profile-Tabelle)
- agent-system/server-operations-policy-template.md
- agent-system/message-template.md (Live-Ops-Freigabe-Feld)
- agent-system/agents/{devops,github,knowledge,update,governance}/AGENTS.md

## Affected Files

- Keine Dateiänderungen — reiner Regel-Check (Vorbereitung, keine Umsetzung).

## Knowledge Routing

- agent-system

## Source / Evidence

- GCR-007-Tool-Mapping-Tabelle + B-7-1..B-7-7 (eingearbeiteter Accepted-Stand)
- Rollen-AGENTS.md der W2/W3-Agenten (Boundaries/Ask-First-Abgleich)
- Registry: 7× „Welle 1 (GCR-007) — Produktiv-Verifikation ausstehend"
- `.agents/agents/` + `.devin/agents/`: 8 Profile vorhanden (W1 + kiaf-explore)
- Session-Status: W1-Umsetzung committed `bda99a7`, OWS-Paket v1.0 ohne W1-Delta

## Assumptions

- Keine — alle Aussagen durch gelesene Dateien belegt. „Unverifiziert"-Vermerke sind explizit als solche markiert.

## Open Questions

- **OQ-1 (Mensch-Entscheid)**: Welle-2/3-Profile vorgrätig anlegen oder bedarfsgetrieben (beim ersten passenden Task)? Governance empfiehlt: W2 bedarfsgetrieben nach W1-Verifikation; W3 nur bei Bedarf + Einzelprüfung.
- **OQ-2**: OWS-Opt-in ist entschieden, aber Paket v1.0 enthält das W1-Delta (`bda99a7`) nicht — Folge-Paket erst nach W1-Produktiv-Verifikation im Quell-Framework, oder jetzt mit „ausstehend"-Vermerk?
- **OQ-3**: Soll die wiederholte Inbox-Zustell-Lücke für Governance-Requests (T-GOV-007, T-GOV-017) als Framework-Beobachtung registriert werden?

## Risks

- **Tool-Gap `edit`/`exec`**: unverifiziert für `kiaf-`-Profile — W2-Anlage ohne Tool-Set-Vorab-Spawn erzeugt laufende B-5-6-Fallbacks.
- **Out-of-Repo/MCP-Fähigkeiten ungeprüft**: W3-Profile könnten an Plattform-Grenzen scheitern — Einzelprüfung mit Funktions-Test vor Profil-Anlage.
- **Fehlende Inbox-Zustellung bei Governance-Requests**: wiederholter Prozessverstoß — Handlungsaufträge können verloren gehen.

## Recommended Next Step

1. Mensch-Entscheid OQ-1 (Vorgehen Welle 2/3: bedarfsgetrieben vs. vorgrätig) als Entscheidungs-Briefing.
2. Welle-1-Produktiv-Verifikation je Profil einplanen (Verifikations- oder echte Spawns, Spawn-Log) — Blocker für Welle 2.
3. Kein neuer GCR nötig — Fortsetzung innerhalb GCR-007 (Follow-Ups #3–#5); Abweichungen per Einzel-GCR.
