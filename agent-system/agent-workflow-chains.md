# Agent Workflow Chains — Verbindliche Ketten-Matrix je Task-Klasse

## Zweck

Diese Datei definiert verbindliche Agent-Workflow-Ketten je `Task-Klasse:` im TaskAssignment (Single Source: `agent-system/message-template.md`). Die Matrix ist das **verbindliche Minimum** je Klasse — Agenten-QS-Empfehlungen und ad-hoc-Zusatzschritte des Orchestrators bleiben diskretionär (E-2). Ketten sind Planungs- und Prüfartefakte: Aktivierungsform und Live-Ops behalten ihre bisherigen Freigabe-Regeln; Commits/Pushes auf Arbeits-Branches laufen seit GCR-2026-10-27-027 unter dem Delegations-Regime `agent-system/git-delegation-policy.md`.

Rechtsgrundlage: GCR-2026-10-26-023 (Accepted 2026-10-26, mit M-1..M-4, E-1..E-6, OQ-1..7); Änderung GCR-2026-10-30-039 (`qs-security` in `feature-implementation` unbedingt); Änderung GCR-2026-10-30-041 (qs-persona-Sichtprüfungs-Inhalt + tester-e2e-Vermerk); Änderung GCR-2026-11-16-049 (Dev-Chain-Abgrenzungs-Anker). Budget: ≤200 Zeilen (Policy-Limit, `agent-system/instruction-budget-policy.md`). **Änderungen an dieser Datei sind GCR-pflichtig** (OQ-5; Mini-GCR genügt).

## Task-Klassen

| Klasse | Einordnung |
|---|---|
| `live-ops-deploy` | Deploy-/Betriebs-Änderungen auf Live-Systemen (nur in Projekten mit instanziierter Ops-Klassen-Policy) |
| `adr-design` | Architektur-Entscheidungen, ADRs, Design-Dokumente |
| `policy-change` | Regel-/Governance-Änderungen auf GCR-Strecke |
| `repo-artifact` | Repo-Artefakte ohne Feature-Charakter (Doku, Config, Skripte) — Default-Klasse |
| `feature-implementation` | Code-Implementierung (Features, Fixes mit Code-Delta) |
| `security-incident` | Sicherheitsvorfälle (Containment, Forensik, Härtung) |
| `diagnose` | Plattform-/Tooling-Diagnosen und Anomalie-Untersuchungen |
| `framework-sync` | Sync Projekt ↔ Quell-Framework (Governance-owned) |
| `wiki-ingest` | Wiki-Ingest ins kanonische Obsidian-Wiki — **Keine-Kette** |
| `mailbox-only` | Reine Mailbox-/Koordinations-Nachrichten — **Keine-Kette** |

`dsgvo-vvt` ist **kein** eigener Typ (OQ-1): DSGVO-Bedarf wird als bedingtes Glied `(qs-dsgvo)` in den übrigen Ketten abgebildet — messbares Kriterium in §Ketten-Matrix.

## Rollen (chain-role-Namensraum)

Ketten definieren Glieder über `chain-role:`-Slots statt Agentennamen (M-4, OQ-7). Besetzung: `agent-registry.md` — Pflichtfeld `chain-role:` je Agent, **Liste erlaubt** (Multi-Role). Singleton-Rollen (Orchestrator, Governance) dürfen in Ketten direkt benannt werden.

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
| `qs-persona` | UX-Simulation/Persona-Prüfung von UI-/Design-Artefakten | Persona |
| `tester` | Teststrategie, Tests, Regression | Test |
| `doku` | Dokumentation (docs/, Runbooks, Incident-Docs) | Documentation |
| `wissen` | Wissenssicherung, Wiki-Ingest | Knowledge |
| `operator` | Live-Ops, Deploy, Betrieb | DevOps (primär), GitHub (Repo-Ops) |

## Ketten-Matrix

Notation: `→` sequenziell, `+` parallel (getrennte Aktivierungen, Parallel-/Dateikonflikt-Regeln gelten), `(rolle bei kriterium)` bedingtes Glied, `[Mensch]` = Freigabe-Punkt (kein Glied, nicht überspringbar). `x/y` = Alternativbesetzung. `[Mensch: Commit]`-Glieder gelten unter dem Delegations-Regime (GCR-2026-10-27-027, `agent-system/git-delegation-policy.md`) als **automatisiert** — Markierung bleibt als Audit-Anker erhalten, nicht gestrichen (E-3).

### live-ops-deploy

`operator` (Implement + Deploy) → `qs-security` (Delta-Review, **Schutz-Glied**) → `(qs-code-reviewer bei großem Delta — messbar: >3 geänderte Dateien oder >150 geänderte Zeilen in Deploy-Artefakten)` → `operator` (Deploy-Status-Nachpflege: projektseitige Deploy-Registry/Runbooks/Abschluss-Checkliste — Pflicht je Ticket, soweit instanziiert; nicht-einschlägige Items per Vermerk im TaskResult) → `wissen` (**Schutz-Glied**)

### adr-design

`designer` (Entwurf) → `qs-plan-reviewer` + `qs-security` + `(qs-dsgvo)` + `(qs-license)` + `(qs-persona bei UI-/UX-Design-Artefakten — Schutz-Glied)` parallel → `designer` (Revision) → `(Stichproben-Recheck betroffener QS-Rollen — messbar: Entscheidung, Scope oder Datenfluss substanziell geändert)` → `[Mensch: Freigabe]` → `wissen`

Bedingte Kriterien (E-3): `(qs-dsgvo)` bei personenbezogenen Daten — messbar: Datenmodell/Flows mit Personenbezug, Auth-/Identitätsdaten oder VVT-relevante Artefakte im Scope. `(qs-license)` bei Drittkomponenten — messbar: neue Abhängigkeit, Container-Image, Bibliothek oder Lizenztext im Scope. `(qs-persona)` bei UI-Artefakten — messbar: Views, Komponenten, Screens, HTML/CSS, Design-Dummy oder UI-Guidelines in Affected Files (GCR-038). **Liegen zu diesen Artefakten Screenshot-PNGs vor** (z. B. im projektseitigen e2e-Screenshot-Verzeichnis), umfasst das qs-persona-Glied verbindlich die **visuelle Sichtprüfung** aus Persona-Sicht (Friction-Report) — das Eintrittskriterium bleibt „UI-Artefakt", vorliegende PNGs erweitern nur den Glied-Inhalt, keine Schutz-Glied-Schwächung (M-1, GCR-2026-10-30-041).

### policy-change (GCR-Strecke)

`koordinator` (GCR-Aufnahme/-Entwurf) → `governance` (Review) → `[Mensch: Entscheid]` → `governance` (IMPL) → `[Mensch: Commit — automatisiert unter Delegations-Regime]` → `(wissen bei Wiki-relevantem Muster)`

### repo-artifact (Default-Klasse)

`implementer` → `qs-plan-reviewer` (Diff-/Vier-Augen-Review; `qs-code-reviewer` bei Code-/Skript-Anteil — messbar: ausführbarer Code in Affected Files) → `[Mensch: Commit — automatisiert unter Delegations-Regime]` → `(wissen bei durablem Wissen)`

Bedingte Glieder: `(qs-dsgvo)` + `(qs-license)` mit denselben messbaren Kriterien wie `adr-design`.

### feature-implementation

`(designer bei Architektur-Bedarf — messbar: neue Komponente, Schnittstelle oder Datenmodell-Änderung)` → `implementer` (parallel möglich, z.B. Backend + Frontend) → `qs-code-reviewer` + `qs-security` + `(qs-persona bei UI-Artefakten — Schutz-Glied; Kriterium wie adr-design)` parallel (`qs-security` = **Schutz-Glied, unbedingt** — Review-Tiefe diskretionär, Durchlauf Pflicht; Kurzformat-Begründung im TaskResult; vertiefte Prüfung bei Auth-/Security-Code — Tiefen-Kriterium, kein Eintritts-Kriterium: AuthN/AuthZ, Secrets, Session-Handling, Krypto, External-Input-Verarbeitung) → `tester` → `doku` → `wissen`

**tester-Glied-Vermerk (GCR-2026-10-30-041):** bei Tickets mit UI-Delta in Projekten mit deklarierter e2e-Suite umfasst das `tester`-Glied den projektseitigen Suite-Lauf; Baseline-Updates nur mit Begründung — Screenshot-Diffs sind Review-Objekt, kein Auto-Approve. Deploy-Gate: grüner e2e-Lauf ist blockierende Vorbedingung je UI-Deploy mit deklarierter Suite (projektseitige Release-/Deploy-Checkliste — außerhalb Escape-Hatch).

### security-incident

`[Containment sofort — Live-Ops-/Freigabe-Regeln unverändert]` → `qs-security` (Forensik/Befund, **Schutz-Glied**) + `operator` (Containment-/Stop-Maßnahmen) → `implementer`/`operator` (Härtung) → `doku` (Incident-Doc `docs/incident-*.md`, Pflicht) → `wissen`

### diagnose

Fach-Rolle (z.B. `implementer`/`operator`/`designer`) → Befund → `koordinator` (Disposition: Folge-Ticket, GCR oder kein weiterer Schritt) → `wissen`

### framework-sync

`governance` (Triage `99_FrameworkVerbesserungen/`, Entscheidungs-Briefing) → `[Mensch: Freigabe]` → `governance` (Anwendung; `implementer`/Update Agent optional) → `koordinator` (Informations-Notiz + Sync-Doku) → `wissen`

### wiki-ingest / mailbox-only

Keine Kette — direkte Verarbeitung durch `wissen` bzw. den Empfänger-Agenten.

## Abgrenzung: Dev-Chain je Rollout (GCR-2026-11-16-049)

Die Dev-Chain (`docs/runbooks/dev-chain-checkliste.md`) ist die produktseitige Dach-DoD **je Stack-/Feature-Rollout mit Deploy-Bezug** — sie ist kein Ketten-Glied und keine Task-Klasse; die Ketten-Matrix bleibt das verbindliche Minimum je `Task-Klasse:` unverändert. Evidenz = TaskResult des Rollout-Abschluss-Tickets (VR-158); Trigger-Orte: `docs/implementation-plan.md` Stack-/Feature-Arbeitspaket oder im TaskAssignment benanntes Ticket-Bündel mit deklariertem Abschluss-Ticket.

## Trivial-Änderungs-Regime (Escape-Hatch-Erweiterung, GCR-2026-12-21-010, adaptiert aus OWS GCR-2026-12-17-096)

Kleine Fach-Änderungen dürfen die QS-Kette überspringen — der Fachagent liefert mit Selbstverifikation direkt:

**Schwelle (alle Bedingungen kumulativ):**

1. ≤ 5 geänderte nicht-leere Diff-Zeilen **je Datei** und ≤ 3 Dateien gesamt
2. **Kein** Treffer in der Ausschlussliste (s. u.)
3. Tests/Verifikation im betroffenen Umfang grün (Selbstverifikation im TaskResult belegt)

**Ausschlussliste (Trivial-Regime nie anwendbar):**

- Berührung von Auth, Security, DSGVO, Credentials, Secrets, Deployment-Konfiguration
- Datenmodell- oder öffentliche API-/Vertrags-Änderungen
- Governance-Dateien (`agent-system/**`, Root-`AGENTS.md`, `.framework-source.md`)
- Live-Ops-/Betriebs-Artefakte (in Projekten mit instanziierter Ops-Policy)

**Ablauf:** Der Fachagent deklariert im TaskResult `Trivial-Regime: angewendet` mit Zeilen-/Datei-Nachweis + Ausschlusslisten-Prüfung. Die operativen QS-Glieder (`qs-plan-reviewer`, `qs-code-reviewer`, `tester`) entfallen; **Schutz-Glieder** (`qs-security`, `qs-dsgvo`, `qs-license`, `wissen` nach Deploy) bleiben unberührt — sie entfallen nur, wenn ihr Kriterium nachweislich nicht erfüllt ist. Der Orchestrator behält Stichproben-Option (beliebiger Trivial-Task wird nachträglich zur QS geschickt). **Fehldeklaration** (Schwelle verletzt, Ausschlussliste verschwiegen) = `RepeatedMistake`-Kandidat → `agent-system/improvement-backlog.md`.

## Escape-Hatch (zweistufig, M-2)

- **Operative Glieder** (`qs-plan-reviewer`, `qs-code-reviewer`, `tester`, `doku`): überspringbar mit begründetem Eintrag im `session-status.md` (Ausnahme + Begründung).
- **Schutz-Glieder** (`qs-security`, `qs-dsgvo`, `qs-license`, `qs-persona`, `wissen` nach Deploy): nur mit **Mensch-Hinweis** überspringbar — der Orchestrator liefert ein Entscheidungs-Briefing; der Mensch kann Skip-Pauschalen für Niedrig-Risiko-Scopes freigeben.
- Unbegründete Skips = `RepeatedMistake`-Kandidat → `agent-system/improvement-backlog.md` (E-5, GCR-022-Regime).
- `[Mensch]`-Freigabe-Punkte und bedingte Glieder bei erfülltem Kriterium sind nicht als „operative Glieder" skip-bar — bedingte Glieder entfallen nur, wenn das Kriterium nachweislich nicht erfüllt ist (Vermerk genügt).

## Durchsetzung (M-3)

- **Agent-Ebene**: Prüfpunkt in `agent-system/completion-checklist.md` — eigenes Ketten-Glied erfüllt + Folge-Glied/Ausnahme im TaskResult vermerkt; `Task-Klasse:`-Echo im TaskResult optional (E-1).
- **Orchestrator-Ebene**: Ketten-Vollständigkeits-Prüfung ist Teil der TaskResult-Verarbeitung — fehlende Glieder werden nachgefordert. Ketten-Fortschritt im `session-status.md` im Standardformat (OQ-6): `Kette <klasse>: Glied n/N → next: X / Ausnahme Y (begründet)`.

## Defaults und Regeln

- **Unklare Klasse** (OQ-2): Default `repo-artifact` mit Kennzeichnung `Task-Klasse: repo-artifact (default)` im session-status; bei Security-/Privacy-/Live-Ops-/Geld-Signalen **Mensch-Rückfrage** statt Default.
- **Aktivierungsform** (OQ-3): Profil-Match-Regel gilt unverändert pro Glied — jedes Glied ist eine eigenständige Aktivierung (Subagent-Spawn bei Profil-Match, sonst Multi-Chat); parallele Glieder = getrennte Aktivierungen nach Parallel-Regeln.
- **Klassifikations-Ort** (OQ-4): `Task-Klasse:` nur in TaskAssignment-Metadaten (Single Source); im Multi-Chat-Prompt höchstens als optionale Kontext-Zeile — nicht ins Mindestprofil.
- **Re-Klassifizierung mid-flight** (E-6): Orchestrator setzt die neue Klasse; die Kette läuft ab aktuellem Glied weiter; Vermerk im session-status.
- **Matrix-Edits** (OQ-5): GCR-pflichtig (Mini-GCR genügt).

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

## Erweiterung (M-4)

- **Onboarding-Checkpoint** (Pflicht-Prüfpunkt im Agent-Registrierungs-GCR — Anker `agent-system/subagent-orchestration-policy.md` §Profil-Governance): (a) `chain-role:`-Zuordnung des neuen Agenten, (b) neue Task-Klasse nötig?, (c) Matrix-Impact-Statement (bestehende Kette deckt ab vs. Anpassungsbedarf).
- **Neue Klassen-Kandidaten**: Aufnahme in `agent-system/improvement-backlog.md`; Aktivierung per Mini-GCR oder beim nächsten Matrix-Touch.
- Bestehende Agenten werden beim Matrix-Go-Live mit `chain-role:` in `agent-registry.md` nachgezogen.

## Abschlussregel

Die Matrix macht QS-, Doku- und Wissens-Glieder strukturell verbindlich statt einzelfall-diskretionär. Der Mensch behält die Hoheit über Schutz-Glieder, Freigabe-Punkte und Matrix-Änderungen.
