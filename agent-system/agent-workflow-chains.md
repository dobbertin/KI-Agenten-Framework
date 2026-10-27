# Agent Workflow Chains — Verbindliche Ketten-Matrix je Task-Klasse

## Zweck

Diese Datei definiert verbindliche Agent-Workflow-Ketten je `Task-Klasse:` im TaskAssignment (Single Source: `agent-system/message-template.md`). Die Matrix ist das **verbindliche Minimum** je Klasse — Agenten-QS-Empfehlungen und ad-hoc-Zusatzschritte des Orchestrators bleiben diskretionär. Ketten sind Planungs- und Prüfartefakte: Aktivierungsform und Freigabe-Regeln bleiben unverändert. `[Mensch]`-Punkte bleiben echte Freigabe-Punkte — `[Mensch: Commit]`-Glieder gelten nur unter einem aktiven Git-Delegations-Regime (Opt-in, siehe `agent-system/git-delegation-policy.md`) als automatisiert.

Rechtsgrundlage: GCR-2026-10-27-008 (Accepted adapt 2026-10-27; adaptiert aus OWS-Live-Betrieb, dort GCR-2026-10-26-023). Budget: ≤200 Zeilen (Policy-Limit, `agent-system/instruction-budget-policy.md`). **Änderungen an dieser Datei sind GCR-pflichtig** (Mini-GCR genügt).

## Task-Klassen

| Klasse | Einordnung |
|---|---|
| `live-ops-deploy` | Deploy-/Betriebs-Änderungen auf Live-Systemen — **nur in Projekten mit Ops-Klassen-Regime / instanziierter `server-operations-policy`** |
| `adr-design` | Architektur-Entscheidungen, ADRs, Design-Dokumente |
| `policy-change` | Regel-/Governance-Änderungen auf GCR-Strecke |
| `repo-artifact` | Repo-Artefakte ohne Feature-Charakter (Doku, Config, Skripte) — Default-Klasse |
| `feature-implementation` | Code-Implementierung (Features, Fixes mit Code-Delta) |
| `security-incident` | Sicherheitsvorfälle (Containment, Forensik, Härtung) |
| `diagnose` | Plattform-/Tooling-Diagnosen und Anomalie-Untersuchungen |
| `framework-sync` | Sync Projekt ↔ Quell-Framework (Governance-owned) |
| `wiki-ingest` | Wiki-Ingest ins kanonische Obsidian-Wiki — **Keine-Kette** |
| `mailbox-only` | Reine Mailbox-/Koordinations-Nachrichten — **Keine-Kette** |

`dsgvo-vvt` ist **kein** eigener Typ: DSGVO-Bedarf wird als bedingtes Glied `(qs-dsgvo)` in den übrigen Ketten abgebildet — messbares Kriterium in §Ketten-Matrix.

## Rollen (chain-role-Namensraum)

Ketten definieren Glieder über `chain-role:`-Slots statt Agentennamen. Besetzung: `agent-registry.md` — Pflichtfeld `chain-role:` je Agent, **Liste erlaubt** (Multi-Role). Singleton-Rollen (Orchestrator, Governance) dürfen in Ketten direkt benannt werden.

| chain-role | Bedeutung | Standard-Agent(en) |
|---|---|---|
| `koordinator` | Koordination, Routing, Status (Singleton) | Orchestrator |
| `governance` | Regel-Gatekeeping, GCR-Review/-IMPL, Sync-Owner (Singleton) | KI-Governance |
| `designer` | Architektur, ADRs, Design | Architect |
| `implementer` | schreibende Facharbeit (Code, Config, Artefakte) | Backend, Frontend, Database, DevOps, Update, Onboarding |
| `qs-plan-reviewer` | Plan-/Vier-Augen-Review | Reviewer |
| `qs-code-reviewer` | Code-/Diff-Review | Code Reviewer |
| `qs-security` | Security-Review, Angriffsfläche, Secrets | Security |
| `qs-dsgvo` | Privacy-/DSGVO-Review, personenbezogene Daten | DSGVO |
| `qs-license` | Lizenz-Compliance, Attribution, Copyleft | License |
| `tester` | Teststrategie, Tests, Regression | Test |
| `doku` | Dokumentation (docs/, Runbooks, Incident-Docs) | Documentation |
| `wissen` | Wissenssicherung, Wiki-Ingest | Knowledge |
| `operator` | Live-Ops, Deploy, Betrieb | DevOps (primär), GitHub (Repo-Ops) |

## Ketten-Matrix

Notation: `→` sequenziell, `+` parallel (getrennte Aktivierungen, Parallel-/Dateikonflikt-Regeln gelten), `(rolle bei kriterium)` bedingtes Glied, `[Mensch]` = Freigabe-Punkt (kein Glied, nicht überspringbar). `x/y` = Alternativbesetzung. `[Mensch: Commit]`-Glieder bleiben echte Freigabe-Punkte — nur unter aktivem Git-Delegations-Regime (Opt-in, `agent-system/git-delegation-policy.md`) gelten sie als automatisiert; die Markierung bleibt als Audit-Anker erhalten, nicht gestrichen.

### live-ops-deploy

Gilt nur in Projekten mit Ops-Klassen-Regime / instanziierter `server-operations-policy` — ohne Ops-Regime entfällt die Klasse (Deployments laufen dann über `repo-artifact`/`feature-implementation`).

`operator` (Implement + Deploy) → `qs-security` (Delta-Review, **Schutz-Glied**) → `(qs-code-reviewer bei großem Delta — messbar: >3 geänderte Dateien oder >150 geänderte Zeilen in Deploy-Artefakten)` → `operator` (Deploy-Status-Nachpflege: Betriebs-Doku, Status-Registry bzw. Runbook des Projekts und projektspezifische Betriebs-Abschluss-Checkliste — Pflicht je Ticket, Träger projektspezifisch; nicht-einschlägige Items per Vermerk im TaskResult) → `wissen` (**Schutz-Glied**)

### adr-design

`designer` (Entwurf) → `qs-plan-reviewer` + `qs-security` + `(qs-dsgvo)` + `(qs-license)` parallel → `designer` (Revision) → `(Stichproben-Recheck betroffener QS-Rollen — messbar: Entscheidung, Scope oder Datenfluss substanziell geändert)` → `[Mensch: Freigabe]` → `wissen`

Bedingte Kriterien: `(qs-dsgvo)` bei personenbezogenen Daten — messbar: Datenmodell/Flows mit Personenbezug, Auth-/Identitätsdaten oder VVT-relevante Artefakte im Scope. `(qs-license)` bei Drittkomponenten — messbar: neue Abhängigkeit, Container-Image, Bibliothek oder Lizenztext im Scope.

### policy-change (GCR-Strecke)

`koordinator` (GCR-Aufnahme/-Entwurf) → `governance` (Review) → `[Mensch: Entscheid]` → `governance` (IMPL) → `[Mensch: Commit — unter aktivem Git-Delegations-Regime automatisiert]` → `(wissen bei Wiki-relevantem Muster)`

### repo-artifact (Default-Klasse)

`implementer` → `qs-plan-reviewer` (Diff-/Vier-Augen-Review; `qs-code-reviewer` bei Code-/Skript-Anteil — messbar: ausführbarer Code in Affected Files) → `[Mensch: Commit — unter aktivem Git-Delegations-Regime automatisiert]` → `(wissen bei durablem Wissen)`

Bedingte Glieder: `(qs-dsgvo)` + `(qs-license)` mit denselben messbaren Kriterien wie `adr-design`.

### feature-implementation

`(designer bei Architektur-Bedarf — messbar: neue Komponente, Schnittstelle oder Datenmodell-Änderung)` → `implementer` (parallel möglich, z.B. Backend + Frontend) → `qs-code-reviewer` + `qs-security` parallel (`qs-security` **Schutz-Glied**, obligatorisch bei Auth-/Security-Code — messbar: AuthN/AuthZ, Secrets, Session-Handling, Krypto, External-Input-Verarbeitung) → `tester` → `doku` → `wissen`

### security-incident

`[Containment sofort — Freigabe-Regeln unverändert]` → `qs-security` (Forensik/Befund, **Schutz-Glied**) + `operator` (Containment-/Stop-Maßnahmen) → `implementer`/`operator` (Härtung) → `doku` (Incident-Doc `docs/incident-*.md`, Pflicht) → `wissen`

### diagnose

Fach-Rolle (z.B. `implementer`/`operator`/`designer`) → Befund → `koordinator` (Disposition: Folge-Ticket, GCR oder kein weiterer Schritt) → `wissen`

### framework-sync

`governance` (Triage `99_FrameworkVerbesserungen/`, Entscheidungs-Briefing) → `[Mensch: Freigabe]` → `governance` (Anwendung; `implementer`/Update Agent optional) → `koordinator` (Informations-Notiz + Sync-Doku) → `wissen`

### wiki-ingest / mailbox-only

Keine Kette — direkte Verarbeitung durch `wissen` bzw. den Empfänger-Agenten.

## Escape-Hatch (zweistufig)

- **Operative Glieder** (`qs-plan-reviewer`, `qs-code-reviewer`, `tester`, `doku`): überspringbar mit begründetem Eintrag im `session-status.md` (Ausnahme + Begründung).
- **Schutz-Glieder** (`qs-security`, `qs-dsgvo`, `qs-license`, `wissen` nach Deploy): nur mit **Mensch-Hinweis** überspringbar — der Orchestrator liefert ein Entscheidungs-Briefing; der Mensch kann Skip-Pauschalen für Niedrig-Risiko-Scopes freigeben.
- Unbegründete Skips = `RepeatedMistake`-Kandidat → `agent-system/improvement-backlog.md`.
- `[Mensch]`-Freigabe-Punkte und bedingte Glieder bei erfülltem Kriterium sind nicht als „operative Glieder" skip-bar — bedingte Glieder entfallen nur, wenn das Kriterium nachweislich nicht erfüllt ist (Vermerk genügt).

## Durchsetzung

- **Agent-Ebene**: Prüfpunkt in `agent-system/completion-checklist.md` — eigenes Ketten-Glied erfüllt + Folge-Glied/Ausnahme im TaskResult vermerkt; `Task-Klasse:`-Echo im TaskResult optional.
- **Orchestrator-Ebene**: Ketten-Vollständigkeits-Prüfung ist Teil der TaskResult-Verarbeitung — fehlende Glieder werden nachgefordert. Ketten-Fortschritt im `session-status.md` im Standardformat: `Kette <klasse>: Glied n/N → next: X / Ausnahme Y (begründet)`.

## Defaults und Regeln

- **Unklare Klasse**: Default `repo-artifact` mit Kennzeichnung `Task-Klasse: repo-artifact (default)` im session-status; bei Security-/Privacy-/Live-Ops-/Geld-Signalen **Mensch-Rückfrage** statt Default.
- **Aktivierungsform**: Profil-Match-Regel gilt unverändert pro Glied — jedes Glied ist eine eigenständige Aktivierung (Subagent-Spawn bei Profil-Match, sonst Multi-Chat); parallele Glieder = getrennte Aktivierungen nach Parallel-Regeln.
- **Klassifikations-Ort**: `Task-Klasse:` nur in TaskAssignment-Metadaten (Single Source); im Multi-Chat-Prompt höchstens als optionale Kontext-Zeile — nicht ins Mindestprofil.
- **Re-Klassifizierung mid-flight**: Orchestrator setzt die neue Klasse; die Kette läuft ab aktuellem Glied weiter; Vermerk im session-status.
- **Matrix-Edits**: GCR-pflichtig (Mini-GCR genügt).

## Fallback-Heuristik (nicht-erfasste Fälle)

Für Konstellationen ohne Matrix-Eintrag dient diese Heuristik als Orientierung — sie ersetzt keine Matrix-Glieder:

| Agent fertig | Mögliche QS-Trigger |
|---|---|
| `implementer` (Code) | `qs-code-reviewer`, `tester`, `qs-security` (bei Auth/Security-Code) |
| `implementer` (DB-Anteil) | `qs-code-reviewer` (Migrationen), `qs-security` (Zugriffskontrolle) |
| `designer` | `qs-plan-reviewer`, `qs-security` (bei Security-Architektur) |
| `operator` | `qs-security` (Secrets-Handling), `qs-code-reviewer` (CI/CD-Skripte) |
| jeder Agent | `wissen` (bei durablem Wissen), `doku` (bei Doku-Bedarf) |
| `governance` | `wissen` (bei Wiki-relevanten Erkenntnissen) |

## Erweiterung

- **Onboarding-Checkpoint** (Pflicht-Prüfpunkt im Agent-Registrierungs-GCR — Anker `agent-system/subagent-orchestration-policy.md` §Profil-Governance): (a) `chain-role:`-Zuordnung des neuen Agenten, (b) neue Task-Klasse nötig?, (c) Matrix-Impact-Statement (bestehende Kette deckt ab vs. Anpassungsbedarf).
- **Neue Klassen-Kandidaten**: Aufnahme in `agent-system/improvement-backlog.md`; Aktivierung per Mini-GCR oder beim nächsten Matrix-Touch.
- Bestehende Agenten werden beim Matrix-Go-Live mit `chain-role:` in `agent-registry.md` nachgezogen.

## Abschlussregel

Die Matrix macht QS-, Doku- und Wissens-Glieder strukturell verbindlich statt einzelfall-diskretionär. Der Mensch behält die Hoheit über Schutz-Glieder, Freigabe-Punkte und Matrix-Änderungen.
