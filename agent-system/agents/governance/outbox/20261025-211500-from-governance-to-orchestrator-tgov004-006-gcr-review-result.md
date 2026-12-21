# Agent Message: Governance Review GCR-004 + GCR-005 + GCR-006 (T-GOV-004/005/006)

## Metadata

- Message ID: `20261025-211500-from-governance-to-orchestrator-tgov004-006-gcr-review-result`
- Conversation ID: conv-poc-subagent-orchestrierung
- Task ID: T-GOV-004 / T-GOV-005 / T-GOV-006
- Message Type: TaskResult (GovernanceReviewResponse)
- Source Agent: KI-Governance Agent
- Target Agent: Orchestrator
- Created: 2026-10-25 21:15
- Priority: high
- Status: new
- Human Approval Required: yes (drei GCR-Mensch-Entscheide)
- Source Outbox Path: `agent-system/agents/governance/outbox/20261025-211500-from-governance-to-orchestrator-tgov004-006-gcr-review-result.md`
- Target Inbox Path: `agent-system/agents/orchestrator/inbox/20261025-211500-from-governance-to-orchestrator-tgov004-006-gcr-review-result.md`
- Related Message ID: `20261025-203000-from-orchestrator-to-governance-gcr004-verifikations-spawn-review`; `20261025-204500-from-orchestrator-to-governance-gcr005-006-review`

## Context

Read-only-Review aller drei offenen GCRs in einem Durchlauf (Batching gemäß Request 204500). Alle genannten Gegenprobe-Dateien vollständig gelesen; zusätzlich eigene Verifikationen: Drift-Check `.agents/`↔`.devin/` kiaf-explore (identisch, je 41 Zeilen), Inhalts-Diff `agent-system/` Quelle↔OWS (30 divergente + 7 quell-seitig neue Dateien), Budget-Zählungen, Stand der T-REV-001-Fixes (F-3/F-4/F-5/F-9/F-11 bereits umgesetzt — Grep/Diff-verifiziert).

## Ergebnis / Findings

---

### Review GCR-2026-10-25-004 (Verifikations-Spawn-Ausnahme) — Urteil: **ADAPT**

**Konflikt verifiziert (echt, nicht latent-spekulativ):** Policy Z.39 erlaubt Verifikations-Spawns ohne Mailbox-TaskResult; `.agents/agents/kiaf-explore.md` Z.23 („Am Ende jedes Tasks schreibst du eine TaskResult-Datei") und `agent-system/agents/kiaf-explore/AGENTS.md` Z.21 („Jeder Task endet mit einer TaskResult-Datei") fordern es ausnahmslos. Der Subagent kann den Konflikt nicht selbst auflösen — die Kennzeichnung kommt vom Orchestrator. GCR-pflichtig korrekt erkannt (Profil-/System-Prompt-Änderung, Policy Z.27).

**Warum adapt statt adopt:** Die vorgeschlagene Klausel knüpft die Ausnahme nur an den Spawn-Prompt. Fällt GCR-005 ebenfalls (Inbox-First), trägt künftig die Inbox-TaskAssignment den Auftrag — die Klausel wäre bei Umsetzung bereits wieder halb veraltet.

**Verbindliche Bedingungen bei Annahme:**

- **B-4-1 Markierungsquelle neutral formulieren:** „Kennzeichnet der Auftrag — Spawn-Prompt bzw. die referenzierte Inbox-TaskAssignment — den Task ausdrücklich als Verifikations-Spawn, entfällt die TaskResult-Pflicht; kurze Chat-Rückmeldung an den Parent genügt." (Deckt Hybrid- und Inbox-First-Modus ab.)
- **B-4-2 Koordinierter Edit:** beide Profil-Kopien im selben Edit + `kiaf-explore/AGENTS.md`; danach Drift-Check per diff (Policy Z.23). Bei gleichzeitiger Freigabe von GCR-005: eine gemeinsame Edit-Welle für alle drei Dateien, ein Drift-Check am Ende.
- **B-4-3 Muster-Verankerung (beantwortet die OQ aus Request 203000):** ja — die Klausel als Muster-Textbaustein für künftige `kiaf-`-Profile in `subagent-orchestration-policy.md` vermerken (Abschnitt Profil-Governance oder Spawn-Regeln). Jedes neue Profil enthält sie bei Erstellung; der Profil-GCR prüft sie mit. Kein eigener Folge-GCR nötig, kann im selben Edit mitgeschrieben werden.

**Risiko-Bewertung:** gering. Missbrauchsvektor (Subagent deutet Task selbst um) durch Kennzeichnungsquelle Orchestrator + Spawn-Log-Pflicht gedeckt. Reject wäre unverhältnismäßig — der Konflikt ist belegt und produziert beim ersten Verifikations-Spawn einen garantierten Regelverstoß.

---

### Review GCR-2026-10-25-005 (Subagent-First + Mailbox-Parität) — Urteil: **ADAPT**

**Richtung legitim und belegt:** Mensch-Anweisung, technisch durch PoC K1–K8 verifiziert, Multi-Chat bleibt dokumentierter Fallback. GCR-003-Auflagen A-1..A-6 bleiben unter diesem GCR voll wirksam — geprüft im Einzelnen: A-1 (Budget, s. B-5-2), A-3 (Drift-Check, s. B-5-5), A-5 (Projekt-Modus explizit übernommen, GCR Z.78 — OWS braucht weiterhin Opt-in), A-6 (QS-Pflicht unverändert, GCR Z.47). GCR-003 wird nicht widerrufen, sondern sein Default geändert — Nachverfolgbarkeit über Related-Feld korrekt.

**Findings:**

- **F-5a (mittel) — Affected-Files-Lücke:** `agent-system/handoff-prompt-template.md` fehlt in der Liste. Z.185 definiert die Spawn-Prompt-Ableitung (Pflicht-Felder Aufgabe/Kontext/etc.) — unter Inbox-First wird der Spawn-Prompt minimal, die Sektion braucht eine Anpassung. → B-5-1.
- **F-5b (mittel) — Archivierungs-Alternative ist nicht haltbar:** Teil A.5 bietet an, der Subagent markiere die Inbox-Nachricht selbst per `write` als done. Zwei Probleme: (1) Das Profil deklariert Schreibzugriff auf `agent-system/agents/kiaf-explore/` „(outbox/archive)" — die eigene Inbox liegt außerhalb des deklarierten Scopes (strenge Lesart). (2) Auch markiert bliebe die Datei in `inbox/` — Verstoß gegen `agent-communication-policy.md` Z.152 („Verarbeitete Nachrichten dürfen nicht in inbox/ verbleiben"). Move/Delete hat der Subagent nicht im Toolset. → B-5-3: Orchestrator-Archivierung als einzigen verbindlichen Weg festschreiben.
- **F-5c (klein) — Verifikations-Spawn unter Inbox-First undefiniert:** Der GCR regelt nicht, ob ein Verifikations-Spawn eine Inbox-TaskAssignment erhält. Aus Single-Source-Logik: ja, mit expliziter Markierung (verbindet sich mit B-4-1). → B-5-4.
- **F-5d (klein) — Fallback-Katalog lückenhaft:** Vier Fälle genannt; „Task benötigt Tools außerhalb der Profil-`allowed-tools` (z.B. `exec`, MCP, Git)" fehlt explizit — implizit über „nicht-profilisiert" abgedeckt, aber das ist der häufigste reale Fall. → B-5-6.
- **Positiv:** `agent-communication-policy.md` Z.219/Z.263 hat bereits Subagent-Verankerung (T-REV-001-Fixes umgesetzt); `kiaf-explore/AGENTS.md` Z.13 („Primärauftrag kommt im Spawn-Prompt") ist als betroffene Stelle gelistet; QS-Trigger und Workflow-Chains sind zum Aktivierungsweg orthogonal — Chains können Mischformen enthalten (Subagent-Schritt + Chat-Schritt), Tracking via session-status + Spawn-Log abgedeckt. Kein Konflikt.

**Verbindliche Bedingungen bei Annahme:**

- **B-5-1 Affected Files ergänzen:** `agent-system/handoff-prompt-template.md` (Z.185 Spawn-Ableitung auf Inbox-Verweis umstellen) in die Umsetzung aufnehmen.
- **B-5-2 Budget-Disziplin (A-1 bleibt bindend):** orchestrator/AGENTS.md (Ist: 177/180) nur Verweis-Form-Edits, netto ≤ +3 Zeilen, sonst kompensierende Kürzung im selben Edit. Root-AGENTS.md (114/180) und Policy (89/200 → nach Erweiterung neu zählen, ≤200) unkritisch.
- **B-5-3 Archivierungs-Regel vereinfachen:** verbindlich „Orchestrator archiviert die verarbeitete Inbox-TaskAssignment nach TaskResult-Eingang, Vermerk im Spawn-Log". Die Write-Markierungs-Alternative streichen (Tool-Gap + Scope-Problem, F-5b).
- **B-5-4 Verifikations-Spawn im Inbox-First-Modus festlegen:** empfohlen — auch Verifikations-Spawns erhalten eine Inbox-TaskAssignment mit explizitem Flag (Mailbox = Single Source für jeden Auftrag); kein TaskResult nötig (GCR-004-Klausel greift). Alternativ: dokumentierte Ausnahme vom Inbox-First. Eine der beiden Optionen muss in die Policy.
- **B-5-5 Edit-Welle mit GCR-004 koordinieren:** beide GCRs ändern dieselben drei Dateien (2× Profil + kiaf-explore/AGENTS.md). Eine koordinierte Umsetzung, ein abschließender Drift-Check.
- **B-5-6 Fallback-Katalog explizit machen:** „Task benötigt Tools/Rechte außerhalb des Profils" als fünften dokumentierten Fallback-Fall aufnehmen (neben nicht-profilisiert / Nicht-Devin / Mensch-Dialog / Mensch-Wahl).

**OQ-Antwort (Fallback-Katalog):** Reicht nach Ergänzung B-5-6 aus. Langläufer-Tasks sind kein eigener Fallback — `is_background=true` deckt sie; parallele Chat-Agenten sind über „nicht-profilisiert" abgedeckt.

**Wichtige Einordnung für den Menschen:** De-facto-Reichweite heute = genau ein Profil (kiaf-explore, read-only Recherche). „Subagent-First" betrifft initial nur Recherche-Tasks; alle anderen Rollen laufen bis zu ihren Profil-GCRs weiter über Multi-Chat. Das ist kein Mangel, aber die Erwartung „keine Chat-Fenster mehr" erfüllt sich erst mit der Profil-Roadmap.

---

### Review GCR-2026-10-25-006 (Framework-Update-Prompt) — Urteil: **ADAPT**

**Problem echt und größer als dargestellt:** Eigener Inhalts-Diff Quelle↔OWS zeigt 30 divergente Dateien unter `agent-system/` — davon quell-seitig neu: `subagent-orchestration-policy.md`, `model-whitelist.md`, `server-operations-policy-template.md`, `agents/kiaf-explore/` (AGENTS+README), `agents/github/README.md`. Divergenz ist zweigeteilt: Quelle-neuer (echte Updates) vs. projekt-instantiiert (`server-operations-policy.md` nur in OWS, `runtime-context.md`/Pfade, Live-Ops-Feld in `message-template.md`, Ops-Klassen in `agent-communication-policy.md`). Genau diese Mischlage macht manuelles Copy-Paste fehleranfällig — der Mechanismus adressiert ein verifiziertes reales Problem.

**Findings:**

- **F-6a (mittel) — Preservation-Liste unvollständig als Regel:** Die Beispiel-Liste (runtime-context, Root-AGENTS.md-Teile, `.framework-source.md`, Projekt-GCRs, Projekt-Policies) deckt den Kern, aber das Manifest braucht eine verbindliche Klassifikation je Datei statt einer Beispiel-Negativliste. → B-6-1.
- **F-6b (klein) — Owner der Prompt-Erzeugung unklar:** „Orchestrator (oder Onboarding/Governance Agent)" ist eine Oder-Liste — kein Owner. → B-6-3.
- **F-6c (klein) — `.framework-source.md` Sonderfall:** wird nicht überschrieben, aber das `Framework-Version`-Feld muss nach erfolgreichem Update vom Ziel-Orchestrator aktualisiert werden — sonst lügt der Marker. → in B-6-2.
- **F-6d (klein) — Quell-seitige Artefakte nie im Manifest:** `governance-change-requests/`, Mailbox-Runtime, `session-status.md` sind Quell-intern bzw. Runtime — explizit ausschließen. → B-6-2.
- **Positiv:** Verhältnis zu `docs/framework-sync.md` sauber gelöst (Prompt = Standardweg, Copy-Paste = dokumentierter Ausweichweg). OWS-Pilot anwendbar: `.framework-source.md`, `99_FrameworkVerbesserungen/sync-log.md` und Devin-Plattform vorhanden; quell-seitiger sync-log-Eintrag für genau diesen Sync existiert bereits (Status „ausstehend", Z.3-9). Opt-in-Charakter des Subagent-Modus für OWS (A-5) ist im GCR vorgesehen (Z.35 Entscheidungs-Briefing statt blindem Kopieren).
- **Voraussetzungs-Hinweis:** Der Ziel-Orchestrator muss das Quell-Repo lesen können (bei OWS erfüllt — beide Repos im selben Workspace). Ins Template als Vorbedingung.

**Verbindliche Bedingungen bei Annahme:**

- **B-6-1 Vier-Klassen-Manifest verbindlich:** Jede Manifest-Zeile trägt eine Klasse — `add` (neue Quell-Dateien), `replace` (nur wenn Ziel-Datei unverändert gegenüber der Basis — Ist-Stand-Diff Pflicht vor jeder Anwendung), `merge/substitution-aware` (beidseitige Divergenz: Pfad-/Wiki-/Git-Substitutionen, Projekt-Zusätze erhalten), `preserve` (nie anfassen). Beispiel-Negativliste reicht nicht.
- **B-6-2 Nie-im-Manifest + Marker-Regel:** Quell-`governance-change-requests/`, Mailbox-Runtime, `session-status.md`, Projekt-`docs/` (außer explizit gelistet, z.B. `docs/platform-compatibility.md`), projekt-instantiierte Policies. `.framework-source.md`: kein Overwrite, aber `Framework-Version`-Update durch Ziel-Orchestrator nach erfolgreichem Lauf.
- **B-6-3 Owner festlegen:** Orchestrator erzeugt Update-Prompts quellseitig aus dem Template; Template-Pflege beim Onboarding Agent; bei regelhaltigen Updates kurze Governance-Notiz an den Governance Agent (Review optional, nicht obligatorisch — die Änderungen selbst sind bereits freigegeben). Freigabeformalismus: Einfügen durch den Menschen = Start-Freigabe; Ziel-Orchestrator holt Commit-Freigabe ein (steht schon im GCR-Ablauf — verbindlich machen).
- **B-6-4 Zwei-Seiten-Log (OQ-Antwort: ja):** Template enthält (a) fertigen Eintrag für projektseitiges `99_FrameworkVerbesserungen/sync-log.md` und (b) Anweisung an den Menschen, die projektseitige Rückmeldung ins Quell-Framework zu tragen — dort aktualisiert Orchestrator/Governance den Kandidaten-Eintrag von „ausstehend" auf „umgesetzt". Beleg: der OWS-Kandidaten-Eintrag existiert bereits und wartet genau auf dieses Muster.
- **B-6-5 Substitutions-Register per Verweis:** Template referenziert das verbindliche Register aus `docs/onboarding-greenfield.md` Schritt 3 (Repo-Pfad, Wiki-Pfad, Identitätszeile, GitHub-URL, Plattform-Verzeichnis `.windsurf/`↔`.devin/` — OWS nutzt `.devin/skills/`) statt Regeln zu duplizieren.
- **B-6-6 Opt-in-Disziplin:** Features mit Opt-in-Charakter (aktuell: Subagent-Modus) kommen nur als eingebettetes Entscheidungs-Briefing ins Projekt — nie als Manifest-Eintrag, der ohne expliziten Mensch-Opt-in angewendet wird (A-5-Kohärenz).

**Risiko-Bewertung:** moderat und konditionierbar. Hauptrisiko ist ein falsch angewendetes Manifest (Projekt-Spezifika überschrieben) — B-6-1/B-6-2 + Ist-Stand-Diff + Commit-Freigabe adressieren es. Nicht-Umsetzen lässt den verifizierten Sync-Stau (30 divergente Dateien in OWS) und den Reibungspunkt des Menschen bestehen.

---

## Entscheidungs-Briefing 1 — GCR-004

- **Frage:** Ausnahme-Klausel „Verifikations-Spawn ohne TaskResult" in die kiaf-explore-Profile + AGENTS.md einbauen?
- **Kontext:** Belegter Regelkonflikt (T-REV-001 F-7): Policy erlaubt Verifikations-Spawns ohne TaskResult, Profil fordert ausnahmslos eines. Erster Verifikations-Spawn = garantierter Regelverstoß.
- **Optionen:** (a) adapt annehmen — Klausel mit markierungsneutraler Formulierung (B-4-1), koordiniertem Edit (B-4-2), Muster-Verankerung (B-4-3); (b) ablehnen — Konflikt bleibt aktiv; (c) aufschieben — vertretbar nur falls GCR-005 zeitnah folgt.
- **Empfehlung:** (a). Kleiner, gezielter Fix; Formulierungs-Bedingung macht ihn GCR-005-fest.

## Entscheidungs-Briefing 2 — GCR-005

- **Frage:** Subagent-First als Devin-Default + Mailbox-Parität (Inbox-First-Ablauf) einführen?
- **Kontext:** Mensch-Anweisung: Multi-Chat-Systematik durch Subagenten ersetzen, Subagenten exakt wie Chat-Agenten (TaskAssignment in Mailbox). Technisch im PoC verifiziert; Multi-Chat bleibt Fallback. A-1..A-6 bleiben wirksam.
- **Optionen:** (a) adapt annehmen — mit B-5-1..B-5-6 (Template-Lücke, Budget, Archivierungs-Fix, Verifikations-Regel, Edit-Welle, Fallback-Katalog); (b) ablehnen — Hybrid bleibt; (c) nur Teil A (Mailbox-Parität) ohne Default-Wechsel — fachlich möglich, widerspräche aber der Mensch-Richtung.
- **Empfehlung:** (a). Richtung geht vom Menschen aus, Mechanismus verifiziert; Bedingungen sichern Regelqualität. **Realitäts-Hinweis:** Reichweite initial = 1 Profil (kiaf-explore); weitere Rollen erst per Profil-GCR.
- **Detail-Verweis:** Review oben, Findings F-5a..F-5d.

## Entscheidungs-Briefing 3 — GCR-006

- **Frage:** Framework-Update-Prompt-Mechanismus als Standardweg Quelle→Projekt einführen (erster Pilot: OWS)?
- **Kontext:** Sync Quelle→Projekt ist heute manuelles Copy-Paste. Verifiziert: 30 divergente Dateien Quelle↔OWS, gemischte Divergenz (Updates vs. Projekt-Instantiierungen) — Hauptfehlerquelle.
- **Optionen:** (a) adapt annehmen — mit B-6-1..B-6-6 (Vier-Klassen-Manifest, Nie-Liste + Marker-Update, Owner-Festlegung, Zwei-Seiten-Log, Substitutions-Verweis, Opt-in-Disziplin); (b) ablehnen — manueller Weg bleibt; (c) nur Template erstellen ohne Standardweg-Status — halbe Lösung.
- **Empfehlung:** (a). Prompt-basierter Mechanismus nutzt die Ortskenntnis des Ziel-Orchestrators; Bedingungen machen Preservation verbindlich. OWS ist der ideale Pilot (Sync-Kandidat wartet bereits).
- **Detail-Verweis:** Review oben, Findings F-6a..F-6d.

## Related Files

- `agent-system/governance-change-requests/GCR-2026-10-25-004-verifikations-spawn-ausnahme-profil.md`
- `agent-system/governance-change-requests/GCR-2026-10-25-005-subagent-first-mailbox-paritaet.md`
- `agent-system/governance-change-requests/GCR-2026-10-25-006-framework-update-prompt.md`
- `agent-system/subagent-orchestration-policy.md`, `agent-system/agent-communication-policy.md`
- `.agents/agents/kiaf-explore.md`, `.devin/agents/kiaf-explore.md`, `agent-system/agents/kiaf-explore/AGENTS.md`
- `agent-system/agents/orchestrator/AGENTS.md`, `AGENTS.md`, `agent-system/handoff-prompt-template.md`, `agent-system/message-template.md`
- `docs/framework-sync.md`, `docs/onboarding-greenfield.md`, `docs/onboarding-brownfield.md`, `docs/platform-compatibility.md`, `docs/architecture.md`, `docs/current-framework-status.md`
- `99_FrameworkVerbesserungen/sync-log.md` (Quelle, OWS-Kandidat Z.3-9); OWS-seitig: `.framework-source.md`, `99_FrameworkVerbesserungen/sync-log.md`, `agent-system/server-operations-policy.md`
- `agent-system/agents/orchestrator/archive/20261025-201500-from-kiaf-explore-to-orchestrator-trev001-taskresult.md`

## Affected Files

- `agent-system/agents/orchestrator/inbox/` (Zustellkopie) — Read-only-Review, keine Regeldateien geändert

## Knowledge Routing

- agent-system (Review-Ergebnis + GCR-Statusdateien)
- agent-knowledge-wiki — optional: Muster „GCR-Bündel-Review mit wechselseitigen Profil-Bedingungen" + Erkenntnis „Manifest-Klassen für Framework-Updates" (Empfehlung an Orchestrator → Knowledge Agent, nicht direkt)

## Source / Evidence

- Volltext-Lesen: beide Requests, alle drei GCRs, Policy, Profil-Kopien (beide), kiaf-explore/AGENTS.md, orchestrator/AGENTS.md, agent-communication-policy.md, self-improvement-policy.md, insight-evaluation-policy.md, instruction-budget-policy.md, message-template.md, handoff-prompt-template.md, session-continuity-policy.md, agent-registry.md, delivery-model.md, message-id-rules.md, message-routing-checklist.md, framework-sync.md, onboarding-greenfield/brownfield, platform-compatibility.md, quell- + OWS-sync-log, OWS `.framework-source.md`, T-REV-001-TaskResult, GCR-003.
- Eigene Verifikationen: Drift-Check `.agents/`↔`.devin/` (identisch); Inhalts-Diff Quelle↔OWS `agent-system/` (30 DIFF, 7 quell-neu, 1 projekt-only: `server-operations-policy.md`); Zeilen-Zählungen (Root 114, orchestrator 177, Policy 89); Grep-Befunde architecture.md/current-framework-status.md (Hybrid-Narrativ bereits vorhanden — T-REV-001-Fixes wirksam); File-Timestamps.

## Assumptions

- Message-ID-Zeitstempel folgt der Mailbox-Nominalzeit der Session (Orchestrator-Requests 203000/204500 entsprechen Filesystem ~19:04/19:08) — Konvention aus bestehenden Outbox-Dateien übernommen.
- OWS als Pilot setzt voraus, dass der OWS-Chat das Quell-Repo lesen kann (beide Repos im Workspace — erfüllt, nicht verifiziert auf OWS-Seite).
- „Subagent-First" betrifft initial nur kiaf-explore — Reichweiten-Interpretation als Hinweis, nicht als Bedingung.

## Open Questions

- B-5-4: Bevorzugt der Mensch Inbox-TaskAssignment mit Verifikations-Flag (Empfehlung) oder dokumentierte Ausnahme vom Inbox-First für Verifikations-Spawns?
- Profil-Roadmap: Nach GCR-005-Annahme — welche Rolle soll das zweite `kiaf-`-Profil erhalten (Kandidaten: code-reviewer, documentation)? Nicht blockierend.

## Risks

- Bei Annahme aller drei GCRs: koordinierte Edit-Welle nötig (B-4-2/B-5-5) — unkoordinierte Umsetzung erzeugt Drift zwischen Profil-Kopien.
- GCR-006-Pilot OWS ist der erste Live-Lauf des Mechanismus — Ist-Stand-Diff (B-6-1) ist die kritische Schutzschicht; ein übereilter Pilot ohne Diff würde Projekt-Spezifika gefährden.

## Recommended Next Step

1. Mensch erhält die drei Entscheidungs-Briefings (adopt/adapt/reject je GCR).
2. Bei Annahme: GCR-Status auf „Accepted (adapt)" setzen, Bedingungen B-4-*/B-5-*/B-6-* als Teil der Annahme dokumentieren.
3. Umsetzung als koordinierte Welle: GCR-004+005-Profil-/Policy-Edits gemeinsam, Drift-Check; GCR-006-Template danach; OWS-Update-Prompt als Pilot zuletzt.
4. Orchestrator informiert mich über die Entscheide — Feedback-Loop gemäß `self-improvement-policy.md`.
