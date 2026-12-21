# Decision Classification Policy (D-LOW / D-MED / D-HIGH)

## Zweck und Rahmung

Diese Policy spezifiziert, welche Entscheidungen menschliche Entscheidung erfordern: **D-LOW erfordert sie nicht** (dokumentiert autonom), **≥ D-MED erfordert sie** — einzige Ausnahme: eingeschränkte MED-Autonomie in den gelisteten Subdomains des §MED-Autonomie-Regime (GCR-2026-11-16-043). Die §Human Escalation Rule (`agent-system/research-and-escalation-policy.md`) und die §Menschliche Entscheidungshoheit (Root-`AGENTS.md`) bleiben unverändert maßgeblich — diese Policy ist deren Operationalisierung, keine Ausnahme und keine Absenkung.

Rechtsgrundlage: GCR-2026-10-28-035 (Accepted modified, Mensch 2026-10-28) — inkl. der verbindlichen Review-Auflagen M-035-1..6 und E-035-1..5 sowie der Mensch-Vorgabe Decision Log (Pflicht 7); GCR-2026-11-16-043 (Accepted/Implemented, Mensch 2026-11-16) — eingeschränkte MED-Autonomie mit Melde-Pflicht ersetzt das Pilot-Regime.

## Was ist eine Entscheidung

Eine Entscheidung ist eine **Wahl zwischen Optionen, die der Agent nicht mechanisch aus Regeln, Auftrag oder dokumentierter Konvention ableitet**. Mechanische Pflichterfüllung (Format-Vorgaben anwenden, Template-Felder füllen, Whitelist-Kommandos ausführen) ist keine Entscheidung und erzeugt keinen Log-Eintrag — diese Grenze verhindert Log-Inflation.

## Die drei Klassen

Die Klassen-Definitionen sind **normative Mensch-Definitionen** (wörtlich übernommen, Mensch-Entscheid 5). Sie sind Tragweiten-Rahmen, keine erschöpfende Anforderungsliste — die operativen Grenzen (Domain-Liste, Naming-Guard, Zweifels-Regel) füllen den Rest.

### D-LOW — dokumentiert autonom

*Mensch-Definition (normativ): „Entscheidungen die an sich egal sind oder schnell zurückgedreht werden können."*

Operativ: trivial, kostenlos reversibel, keine materiell unterschiedlichen Folgen je Option, kein Bezug zur HIGH-Domain-Liste, kein konventions-setzendes oder sichtbares Naming (§Naming-Guard).

Autonomie: der Agent entscheidet selbst und dokumentiert die Entscheidung im TaskResult (Pflicht 2); der Orchestrator überträgt sie ins Decision Log (Pflicht 7). Gegenprobe „kostenlos reversibel": Rückbau ohne Restrisiko, ohne menschlichen Aufwand, ohne Seiteneffekte außerhalb des Task-Scope.

### D-MED — beim Menschen; autonom nur in gelisteten Subdomains

*Mensch-Definition (normativ): „Entscheidungen die mittlere Auswirkung haben, aber nicht das Gesamtprojekt lähmen oder verändern."*

Operativ: Impact bleibt auf Ticket-/Subsystem-Scope begrenzt und rückbaubar — MED-Entscheide sind grundsätzlich **Mensch-Entscheide** (Entscheidungs-Briefing oder OQ, blockierend/non-blocking je Abhängigkeit), verpflichtend als `D-Klasse: MED` getaggt. **Ausnahme:** ein MED-Entscheid, der eindeutig einer Subdomain der B1-Liste (§MED-Autonomie-Regime — wörtlich, keine Analogieschlüsse) zugehört und die Rückbau-Gegenprobe besteht, darf autonom gefällt werden: wirksam ab Fällung (Pflicht 6), Pflicht-Sektion „Autonome MED-Entscheide (Subdomain)" im TaskResult (Pflicht 2), Log-Tag `MED-auto (SD-n)` (Pflicht 7) und aktive Meldung im nächsten Orchestrator-Briefing (B3).

### D-HIGH — beim Menschen

*Mensch-Definition (normativ): „Entscheidungen die rechtliche Konsequenzen oder tiefe Architektur-Entscheidungen beeinflussen."*

Operativ: die **HIGH-Domain-Liste** ist die verbindliche, nicht-senkbare Untergrenze — geführt **per Referenz** (kein Listen-Duplikat, SSOT):

- Root-`AGENTS.md` §Menschliche Entscheidungshoheit (Freigabe-Liste: Architektur, Scope, Security/DSGVO, neue Abhängigkeiten, Datenmodell, Auth, Deployment, Governance-Regeln, AGENTS.md-Änderungen, GitHub-Schreibaktionen)
- die **Ask-First- und Never-Listen** der jeweiligen `agent-system/agents/<name>/AGENTS.md` — jeder Eintrag dort ist per Definition ≥ D-MED bzw. D-HIGH

Die HIGH-Mensch-Definition ist bewusst enger als die operative Domain-Liste; die Liste bleibt Untergrenze — es entsteht keine Auslegungslücke „Definition enger als Liste". Senkung von Listen-Einträgen nur per GCR.

## Naming-Guard

Namens-Entscheide sind die häufigste Fehlklassifizierungs-Quelle — daher eigene Regel (Mensch-Entscheid 2, geschärft M-035-4):

- **Konventionsgebunden = D-LOW**: eine dokumentierte Namensvorgabe existiert und wird nur **angewandt**. Die 1-Zeilen-Begründung **muss die Konventionsquelle zitieren** (Datei+§ oder Konventions-ID — z.B. Message-ID-Muster `agent-communication-policy.md` §Message File Naming, projektseitige Konvention `docs/design/<domain>-leitfaden.md`). Ohne Zitat ist der Guard nicht prüfbar.
- **Konventions-setzend oder sichtbar = ≥ D-MED**: setzt eine neue Vorgabe oder extrapoliert eine bestehende auf einen nicht abgedeckten Fall — **Extrapolation/Analogieschluss ≠ Anwendung**. „Sichtbar" = kunden-/produktwirksam: Stack-/Service-Namen, Subdomains, Paket-Namen, UI-Texte, extern referenzierte Artefakte.
- **Interne Bezeichner ohne Vorgabe und ohne Sichtbarkeit = D-LOW** (dritte Kategorie): z.B. Hilfsdatei `foo-helper.py`, interne Variablennamen — trivial reversibel, nicht extern wirksam.

## Pflichten

1. **Klassifizierungspflicht**: jede Entscheidungs-Anforderung an den Menschen (OQ, Entscheidungs-Briefing, Freigabe-Anfrage) trägt **je Entscheidung** ein `D-Klasse:`-Tag (LOW/MED/HIGH) + 1-Zeilen-Begründung — nicht je Nachricht; eine Nachricht kann Entscheide unterschiedlicher Klasse enthalten.
2. **Autonome-Entscheidungen-Log**: jedes **TaskResult** enthält die Pflicht-Sektionen „Autonome Entscheidungen (D-LOW)" **und** „Autonome MED-Entscheide (Subdomain)" — **beide immer vorhanden**, Inhalt `keine` erlaubt (sonst ist „vergessen" von „keine Entscheidungen" nicht unterscheidbar). Je LOW-Entscheidung: was + 1-Zeilen-Begründung (bei Namen: Konventionsquelle). Je autonomem MED-Entscheid: Entscheidung + 1-Zeilen-Begründung + **Subdomain-Tag** (`SD-1`/`SD-2`/`SD-3` aus der B1-Liste) + kurzer Rückbau-Hinweis. Gilt für Chat-Agenten und Subagent-Runs gleichermaßen. Log-Vehikel des Orchestrators (erzeugt keine TaskResults): `agent-system/agents/orchestrator/session-status.md` — Orc-eigene autonome MED-Entscheide zusätzlich in den „ungemeldet"-Backlog des Melde-Regimes aufnehmen (B3).
3. **Zweifels-Regel**: unsicher bei der Einordnung → eine Klasse höher wählen.
4. **Naming-Guard**: wie oben — bindend für jede Namens-Entscheidung.
5. **Verifikation**: der Orchestrator sichtet LOW-Log und MED-Sektion bei **jedem TaskResult-Eingang** — mechanischer Mindest-Check: (a) beide Pflicht-Sektionen vorhanden, (b) Domain-Listen-Abgleich je Eintrag (kein HIGH-Domain-Bezug, kein Ask-First-/Never-Verstoß), (c) **Subdomain-Abgleich je `MED-auto`-Eintrag** — SD-Tag gegen die B1-Liste (wörtlich, keine Analogieschlüsse; nicht eindeutig gelistet = Fehlgriff) plus Rückbau-Hinweis vorhanden. Stichproben-Prüfung nur für die D-Tags eskalierter Fragen. Einzel-Fehlklassifizierung → Rückmeldung an den Agenten (TaskResult-Echo); **systematische** Fehlklassifizierung = Prozessverstoß → GCR. Ein `MED-auto`-Eintrag außerhalb der B1-Liste zählt als Subdomain-Fehlgriff (B4-Rücknahme-Trigger). **QS-Melde-Pflicht**: QS-Agenten melden aufgefallene Fehlklassifizierung als Finding; die Entscheidung, einen potenziellen Befund *nicht* zu melden, ist nie D-LOW — Zweifel → melden.
6. **Kein Stillstand — eingeschränkte MED-Autonomie**: autonome MED-Entscheide gelten ab Fällung (kein Warten auf den Menschen = der Autonomie-Gewinn) — **ausschließlich** für Entscheide, die eindeutig einer Subdomain der B1-Liste (§MED-Autonomie-Regime, wörtlich) zugehören; der Mensch kann rückwirkend jederzeit per Veto korrigieren (B3). Die Aufhebung bindet strikt per Referenz an die B1-Liste — **nicht-gelistete MED und alle HIGH bleiben blockierend/non-blocking beim Menschen; Zweifels-Regel gilt weiter.** Die Melde-Pflicht ersetzt nicht die Eskalationspflicht.
7. **Decision Log** (Mensch-Vorgabe 2026-10-28; Monatsdateien seit GCR-2026-12-21-010): append-only Kontroll-Log in den Monatsdateien `agent-system/decision-log/<YYYY-MM>.md` — Einträge ausschließlich via `scripts/agent-system/append-decision.sh` (Format-Schutz); `agent-system/decision-log.md` ist Konventions- und Pointer-Seite. Der Orchestrator überträgt beim TaskResult-Eingang jede autonome Agent-Entscheidung als Einzeiler (Datum | Task-ID | Agent | D-Klasse | Entscheidung | Begründung/Konventionsquelle) — D-LOW-Einträge wie `MED-auto (SD-n)`-Einträge (das D-Klasse-Feld führt das Subdomain-Tag, separat zählbar als Eval-Datenbasis). Orchestrator-eigene autonome Entscheide landen dort ebenfalls — `session-status.md` bleibt das Arbeitslog, das Decision-Log ist die Kontroll-Sicht. **Veto-Korrektur**: vetoes der Mensch, legt der Orchestrator einen Korrektur-Eintrag `revoked` mit Verweis auf den Originaleintrag an (append-only greift) + TaskResult-Echo an den betroffenen Agenten + Rückbau-Folgetask, falls die Entscheidung schon Artefakte erzeugt hat. Zweck: der Mensch kann jederzeit nachschauen, was Agenten selbst entschieden haben, ohne die Mailbox-Archive zu durchsuchen. Menschliche Klassifizierungs-Entscheide werden zusätzlich im Kalibrierungs-Lern-Log `agent-system/decision-calibration.md` gesammelt (Eval-Datenbasis; Muster-Notizen = Beobachtungen, Regeländerung nur via GCR).

## Fehlklassifizierungs-Richtung

Gefährlich ist **MED→LOW** (versteckt eine Entscheidung im LOW-Log) — und seit GCR-043 ebenso die **Tarnung eines nicht-gelisteten MED- oder HIGH-nahen Entscheids als `SD-n`** (autonom wirksam ab Fällung, ohne Mensch-Beteiligung; Gegenmittel: Subdomain-Abgleich Pflicht 5c, Eval-Vollprüfung B4, kumulative Fehlgriff-Zählung). LOW→MED kostet nur Aufmerksamkeit und ist selbstbegrenzend. Die harte Domain-Liste macht HIGH strukturell für LOW unerreichbar — ein Klassifikationsfehler im LOW-Log ist maximal ein MED-Fehler; ein HIGH-Verstoß kann nur noch über den `SD-n`-Kanal entstehen, nicht über LOW. Ergänzend seit GCR-060: die **Ziel→Weg-Fehlrichtung** (eine Ziel-Ebenen-Frage als Weg-Entscheid autonom gefällt) ist die gefährliche Richtung des neuen Berichts-Stroms — Gegenmittel: harte Grenze, Zweifels-Regel → Ziel-Ebene, Veto-Kanal (`revoked`), QS-Melde-Pflicht analog.

## MED-Autonomie-Regime (Subdomain-Liste, Melde-Pflicht, Veto, Eval)

Ersetzt das Pilot-Regime aus GCR-2026-10-28-035 ab IMPL (GCR-2026-11-16-043, Mensch-Entscheid 2026-11-16; Pilot-Eval: ~30 MED-getaggte Entscheide, Empfehlungstreue ~100 %). Gilt für alle Agenten **inkl. Orchestrator** und für **QS-Agenten** (die Klasse beschreibt die Entscheidung, nicht die Rolle; Findings sind ohnehin Meldungen, aber autonome Entscheide im Review-Scope fallen unter dasselbe Regime; Omit-Regel siehe Pflicht 5). Der Pilot-MED-Tag-Zähler entfällt — `MED-auto`-Einträge sind im decision-log separat zählbar.

### B1 — Autonome MED-Subdomains (harte, konservative Liste)

MED-Entscheide dürfen **nur** in den folgenden Subdomains autonom gefällt werden — die Liste ist eine **harte Obergrenze** (nicht auslegbar, keine Analogieschlüsse; Zweifel → nicht gelistet → Mensch, Zweifels-Regel bleibt):

- **SD-1 Test-/QS-nahe MED**: Entscheide über Testumfang, -struktur, -tiefe, Assertion-Stärke und Test-Anordnung im Scope eines beauftragten Tickets — kein produktives Verhalten, kein Credential-Bezug.
- **SD-2 Doku-/Struktur-nahe MED**: Umfang, Gliederung und Platzierung von Doku-/Spec-/Kommentar-Inhalten im beauftragten Scope — kein konventions-setzendes oder extern sichtbares Naming (Naming-Guard bleibt: sichtbar/setzend → Mensch).
- **SD-3 Prozess-/Tooling-nahe MED**: interne Ablauf-Parameter (Reihenfolgen, Batch-/Intervall-Größen, Format- und Darstellungswahl) und Wahl zwischen **bereits zugelassenen** Werkzeugen/Vorgehensweisen — wobei **„zugelassen" messbar dokumentiert im Repo konventionsgebunden** heißt: Manifeste/Lockfiles, Guidelines, Live-Ops-Whitelists oder nachweisbare bestehende Verwendung — **nicht**: theoretisch verfügbar oder einmal erwähnt. Keine neue Abhängigkeit, kein Deploy-/Host-/Live-Ops-Bezug.

**Explizit NICHT autonom** (harte Grenze, nicht-senkbar): Produkt-/Feature-Scope (WAS wird implementiert), Security/DSGVO, Datenmodell, Auth/Credentials, Deployment/Live-Ops, Governance-Regeln, AGENTS.md-Änderungen, neue Abhängigkeiten, extern sichtbare oder konventions-setzende Namen, alles mit Credential-/Secret-Bezug. Die HIGH-Domain-Liste bleibt die nicht-senkbare Untergrenze — ein MED-Entscheid mit HIGH-Domain-Bezug ist Fehlklassifizierung. **Rückbau-Gegenprobe**: autonom nur, solange der Entscheid rückbaubar bleibt — rückbaubar heißt **ohne Folgetask, ohne menschlichen Aufwand, ohne Seiteneffekte außerhalb des Task-Scope revertierbar**; wird er durch Folgearbeit praktisch unwiderruflich teuer → eskalieren statt autonom fällen.

### B3 — Melde-Pflicht, Melde-Backlog und Veto-Fenster

- Jeder autonome MED-Entscheid wird **aktiv im nächsten Orchestrator-Briefing/Status an den Menschen gemeldet** — eigener Block „Autonome MED-Entscheide (Kurz-Review)", ein Einzeiler je Entscheid: was entschieden wurde + warum das unbedenklich ist + wie man es zurückdreht. **Alltagssprache-Pflicht** (IB-016): jede Zeile muss ein Laie in einem Satz nacherklären können (Faustregel „nicht-technischer Freund", Norm wie §Entscheidungs-Briefing `orchestrator/AGENTS.md`).
- **Veto-Fenster**: der Entscheid gilt ab Fällung (kein Stillstand = der Autonomie-Gewinn); der Mensch kann **rückwirkend jederzeit** korrigieren (`revoked`-Korrektur-Eintrag + TaskResult-Echo + ggf. Rückbau-Folgetask — Pflicht 7).
- **Melde-Backlog**: bis zur Meldung führt der Orchestrator autonome MED-Entscheide im `session-status.md`-Header-Block (Zeile „Autonome MED ungemeldet"), damit kein Entscheid zwischen TaskResult-Eingang, Briefing und Session-Handoff untergeht; Orc-eigene autonome MED-Entscheide gehen ebenfalls in den Backlog. **Selbstheilende Gegenprobe**: mechanischer Abgleich `decision-log`-Einträge `MED-auto` seit letztem Briefing vs. Header-Backlog „ungemeldet" — schließt die Restlücke „decision-log-Eintrag da, Backlog-Eintrag vergessen".
- **Melde-Pflicht ersetzt nicht die Eskalationspflicht**: nicht-gelistete MED und alle HIGH-Entscheide bleiben blockierend/non-blocking beim Menschen wie bisher.

### B4 — Eval-Turnus und Rücknahme-Trigger

- **Turnus-Review**: der Orchestrator bereitet nach **~10 autonomen MED-Entscheiden oder ~4 Wochen** (was zuerst eintritt, Analogie zum Pilot-Trigger) ein Review-Briefing vor — Entscheid über Fortbestand/Erweiterung/Rücknahme bleibt beim Menschen. **Das Eval-Briefing ist eine Vollprüfung**: alle `MED-auto`-Einträge des Zeitraums werden einzeln auf Subdomain-Zugehörigkeit + HIGH-Abgleich geprüft — wirksamster Schutz gegen die neue Tarn-Richtung über den mechanischen Mindest-Check hinaus.
- **Sofort-Rücknahme-Trigger**: 1 autonomer MED-Entscheid mit materiellem Schaden **oder** ≥2 Subdomain-Fehlgriffe (Entscheid außerhalb der Liste gefällt) → automatische Rückkehr zum Pilot-Regime (MED immer beim Menschen) bis Mensch-Entscheid; Fehlgriff = Prozessverstoß, dokumentiert als Finding/Befund. **Zählung kumulativ seit Regime-Start**, ableitbar aus `decision-log`-/`revoked`-/Finding-Einträgen; Rücksetzung des Zählers nur per GCR.
- **Listen-Änderung nur per GCR** — Erweiterung wie Senkung; keine stillschweigende Drift.

## Ziel-/Weg-Entscheid-Trennung (GCR-2026-11-26-060)

Rechtsgrundlage: Mensch-Direktive 2026-11-26, adaptiert über `agent-system/governance-change-requests/GCR-2026-11-27-009-ows-sync-back-bundle-2.md` (OWS-Quelle GCR-2026-11-26-060): Ziel-Vorgabe bleibt Mensch-Sache, der Weg dahin ist delegiert mit Berichts- statt Entscheid-Pflicht. Gilt für alle Agenten **inkl. Orchestrator** und für Subagent-Runs analog (die Klasse beschreibt die Entscheidung, nicht die Rolle).

**Ziel-Entscheid** = Entscheid über neue Ziele, Scope-Ausweitungen, Richtungs-/Architektur-Fragen sowie jede Berührung der Ask-First-/Never-Listen bzw. der HIGH-Domain-Liste → bleibt beim Menschen; die Entscheidungs-Briefing-Pflicht (`agents/orchestrator/AGENTS.md`) gilt hier unverändert.

**Weg-Entscheid** = Wahl des Umsetzungswegs *innerhalb* eines bereits gesetzten Ziels oder einer dokumentierten Mensch-Vorgabe — Options-Wahl, Format-/Form-Fragen, Kodifizierungs-Form, IMPL-Reihenfolge, Wahl zwischen zugelassenen Vorgehensweisen → delegiert: der Agent entscheidet autonom und **berichtet** statt zu briefen („Wie-wir-dahin-kamen"-Bericht). Weg-Entscheide sind keine Entscheidungs-Anforderungen an den Menschen und erzeugen keinen blockierenden/non-blocking Briefing-/OQ-Fluss. **Kein zugelassener Weg** ist eine Option, die eine Änderung oder Ausnahme an Policies, dokumentierten Konventionen, Schreib-Scopes oder der Governance-Struktur voraussetzt oder deren Optionen im Endzustand/Scope divergieren — solche Wahlen sind Ziel-Ebene (harte Grenze) bzw. fallen unter die Zweifels-Regel.

**Eskalations-Trigger** — Rückfrage beim Menschen nur bei: (a) starker Abweichung vom Ziel, (b) Ziel erweist sich als unerreichbar, (c) auf dem Weg taucht eine neue Ziel-Ebenen-Frage auf. „Starke Abweichung" ist u. a.: der gewählte Weg erfordert eine unverifizierte Grundannahme (→ gebundener PoC + Information statt Entscheid), ändert das zugesagte Ergebnis in Form/Qualität sichtbar für den Menschen, oder verursacht Aufwand in der Größenordnung des restlichen Tasks. **Harte Grenze:** jede Berührung der Ask-First-/Never-Listen oder der HIGH-Domain-Liste ist Ziel-Ebene — nie Weg, immer Eskalation. Zweifel an der Einordnung Ziel↔Weg → Ziel-Ebene annehmen (Zweifels-Regel analog Pflicht 3).

**Berichts- und Veto-Regel:** Weg-Entscheide werden vom Agenten im TaskResult als Einzeiler geführt (Pflicht-Sektion analog D-LOW) und vom Orchestrator als `WEG-auto`-Eintrag ins decision-log übertragen sowie im nächsten Status-/Abschlussbericht als Block „Weg-Bericht" gemeldet (Einzeiler: was gewählt + warum + wie zurückdrehen; Alltagssprache-Pflicht wie beim MED-auto-Kurz-Review). Der Mensch kann rückwirkend jederzeit vetoen (`revoked`-Korrektur-Eintrag + TaskResult-Echo + ggf. Rückbau-Folgetask — Mechanik wie §MED-Autonomie-Regime B3 und Pflicht 7). Der Bericht ist Information, kein Entscheid — er blockiert nicht und braucht keine Freigabe.

**Melde-Backlog (WEG):** Weg-Entscheide laufen über denselben Melde-Backlog wie `MED-auto`: die `session-status`-Header-Zeile wird zu „Autonome Entscheide ungemeldet (MED/WEG)" bzw. erhält eine eigene WEG-Zähler-Zeile; die selbstheilende Gegenprobe gilt analog — mechanischer Abgleich `decision-log`-Einträge `WEG-auto` seit letztem Briefing vs. Backlog.

**Präzedenz-Regel bei Doppel-Qualifikation:** qualifiziert ein Entscheid zugleich als Weg-Entscheid **und** als SD-n-MED („Wahl zwischen zugelassenen Vorgehensweisen"), gilt der `WEG-auto`-Tag — die Entscheidung wird im Weg-Bericht geführt; ein Doppel-Eintrag entfällt, die B4-Subdomain-Eval bleibt unberührt.

**Vorgabe-Kodifizierungs-Regel:** ein GCR, der eine bereits geäußerte Mensch-Vorgabe oder -Entscheidung kodifiziert, braucht kein eigenes Mensch-Entscheid-Gate — Pflicht-Angabe im Draft ist die Quell-Vorgabe (Datum + Wortlaut-Sinn **sowie Fundstelle, soweit dokumentiert** — Message-ID, session-status-/decision-log-Zeile, OQ-Batch; nicht datei-verifizierbare Vorgaben werden als solche markiert; Zweifel am Vorliegen → Gate bleibt); die Kette Draft → Review → IMPL → Bericht läuft autonom. Gilt **nicht** für agenten-initiierte neue Regeln ohne Mensch-Quelle (Entscheid bleibt beim Menschen) und nicht, wenn substantielle Review-Einwände den Vorgaben-Kern verkleinern würden (→ Eskalations-Trigger a/c).

**Rückbau-Gegenprobe analog MED:** autonom nur solange der Weg rückbaubar bleibt (ohne Folgetask, ohne menschlichen Aufwand, ohne Seiteneffekte außerhalb Task-Scope revertierbar); wird er durch Folgearbeit praktisch unwiderruflich teuer → eskalieren statt weiterfahren.

## Beispiele (illustrativ, nicht erschöpfend)

Kalibriert vom Menschen, 2026-10-28 (GCR-035 Anhang A — 9 reale Entscheide):

||| Entscheid | Klasse | Muster |
|---|---|---|---|
||| Push-Probe-Frequenz 5 min | LOW | Parameter-Trivia |
||| OQ schließen (gegenstandslos) | LOW | Trivia/Schließen |
||| SCIM-Token-Probe einführen | MED | neue Fähigkeit, begrenzt, Credential-Handling |
||| S-2-Netz-Timeouts backporten | MED | Stabilitäts-Härtung, keine Lage-Änderung |
||| connector-rest-Upstream-Ticket | MED | externer Prozess, begrenzte Tragweite |
||| Task-Beauftragung (DSGVO-Bezug) | MED | Delegation — Ergebnis-Entscheide bleiben Mensch |
||| S-3/S-4-Guards (Credential-Leak/Traversal) backporten | HIGH | Security-Lage/Credential-Exposition |
||| neuen Produktstrang starten | HIGH | Richtung/Architektur |
||| Governance-Regel-Änderung (GCR) | HIGH | Governance-Domain |

**Muster-Erkenntnis** (Mensch-Kalibrierung): die Klasse folgt der **Konsequenz der Entscheidung**, nicht dem Domain-Label — Credential-Bezug = HIGH, reine Stabilitäts-Härtung = MED, Task-Beauftragung (auch DSGVO-Bezug) = MED, Trivia = LOW.

## Geltung

Ab IMPL-Commit: für alle neuen TaskAssignments **und** alle ab dann ausgehenden Entscheidungs-Anforderungen/TaskResults — laufende Tasks ohne Retro-Nachholung, aber ohne Alt-Regime-Fortsetzung (OQ-6). Das MED-Autonomie-Regime (GCR-2026-11-16-043) gilt ab dessen IMPL-Commit ebenso — laufende Tasks ohne Retro-Nachholung. Die Ziel-/Weg-Entscheid-Trennung (GCR-2026-11-26-060) gilt ab deren IMPL analog — einmalige Umwidmung eindeutig klassifizierbarer Weg-OQs der laufenden Queue per Weg-Bericht erlaubt (Vermerk „umgewidmet per GCR-060", Orc). Subagent-Runs sind abgedeckt: die Subagent-Profile delegieren das TaskResult-Format an `message-template.md` und die Rollen-Regeln an die kanonischen `AGENTS.md`.

## Querverweise

- Root-`AGENTS.md` §Menschliche Entscheidungshoheit — HIGH-Domain-Liste (SSOT, per Referenz)
- `agent-system/research-and-escalation-policy.md` §Human Escalation Rule — eskaliert ≥ D-MED
- `agent-system/agent-communication-policy.md` — Pflicht-Feld `D-Klasse:`, Pflicht-Sektion „Autonome Entscheidungen (D-LOW)", QS-Melde-Pflicht
- `agent-system/message-template.md` — Feld-/Sektions-Format (inkl. Pflicht-Sektion „Autonome MED-Entscheide (Subdomain)")
- `agent-system/decision-log.md` — append-only Kontroll-Log (`MED-auto (SD-n)`-Tag, `WEG-auto`-Tag, `revoked`-Korrektur)
- `agent-system/improvement-backlog.md` IB-011 — Pilot-Eval-Trigger (gelöst via GCR-2026-11-16-043)
- §Ziel-/Weg-Entscheid-Trennung — Berichts- statt Briefing-Strom für Weg-Entscheide (GCR-2026-11-26-060)
