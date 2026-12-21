# DelegationRequest Policy — strukturierte Split-/Spawn-Anfragen an den Orchestrator

## Zweck

Diese Policy definiert das DelegationRequest-Protokoll: den strukturierten, prüfbaren Weg, über den ein Fachagent dem Orchestrator ein Teil-Arbeitspaket zur Aktivierung (Subagent-Spawn oder Multi-Chat-Routing) anbietet.

Rechtsgrundlage: GCR-2026-11-16-044 (Accepted/Implemented — Mensch-Entscheid 2026-11-16, freigegeben mit Anpassungen C1–C6; OQ-9 = Gleichbehandlung mit Self-Spawn; worktree-Option = nein). Ergänzt — ersetzt nicht — das Self-Spawn-Regime (`agent-system/subagent-orchestration-policy.md` §Delegierte Spawns).

## B1 — Message-Types und Pflicht-Felder

`DelegationRequest` = Split-/Spawn-Anfrage **eines Fachagenten an die Orc-Inbox** (Zwei-Kopien-Modell wie alle Nachrichten: Source-Outbox + Orc-Inbox-Zustellkopie; Naming-Token `delegationrequest`). Pflicht-Felder zusätzlich zu den Standard-Metadaten (Feldliste auch in `agent-system/message-template.md` §DelegationRequest-Pflichtfelder):

- `Parent-Task-ID` — das laufende Assignment, aus dem delegiert wird (Pflicht; Requests ohne Parent-Kontext = abzulehnen).
- `Teil-Arbeitspaket` — Ziel + Scope + Akzeptanzkriterien/DoD des Pakets (ein Paket je Request).
- `Affected Files (Paket)` — deklarierte Datei-Liste, Teilmenge der Parent-Affected-Files bzw. disjunkt zu den übrigen Parent-Restpaketen.
- `Parallelisierbarkeit` — `parallel` (**Default**: Paket ist gegenüber allen übrigen deklarierten Parent-Paketen und laufenden Tasks unabhängig — Datei- **und** Daten-Disjunktheit) **oder** `sequentiell-nach: <Request-/Kind-Task-ID>` mit benannter Abhängigkeit (welches Ergebnis das Paket konsumiert). Arbeitspakete sind standardmäßig parallelisierbar zu schnüren (Mensch-Vorgabe 2026-11-16); `sequentiell-nach` ist die markierungspflichtige Ausnahme, nicht die Regel.
- `Gewünschtes Profil/Rolle` — `kiaf-<profil>`, Rollen-Name für Multi-Chat oder `Orc-Wahl`.
- `Begründung / Kontext-Druck` — warum Delegation statt Direktbearbeitung (Heuristik-Anker: Paket jenseits ~30–40 Min Einzelkontext oder unabhängiges Deliverable; analog Self-Spawn-Gate Regel 0).
- `Benötigte Freigaben` — deklarativ: `Live-Ops (Klasse …)` und/oder `Git` oder `keine` (Deckelung §B5).
- `Ergebnis-Rückfluss-Ziel` — `orc` (Default) oder `parent` (nur Chat-Parent, begründungspflichtig; §B3).
- `Context-Excerpt` — Auszugspflicht-Feld (Format §B4).
- `Modus-Wunsch` — `fg`/`bg` (Vorschlag; Orc entscheidet — fg-Pflicht bei Live-Ops greift).

`DelegationResponse` = Orc-Antwort an den Parent (`delegationresponse`-Token, Parent-Inbox): `angenommen` (verweist auf Kind-Task-ID + Spawn-Log-Eintrag) / `abgelehnt` (fehlgeschlagener Check + Grund, §B6) / `geparkt` (Spawn-Freeze oder `sequentiell-nach`-Queue — Folge-Session bzw. Kind-TaskResult löst die Aktivierung). Bei Subagent-Parent (zustandslos, beendet) entfällt die Inbox-Zustellung — die Response fließt ins Orc-Briefing an den Menschen (OQ-8). Bei laufendem **Chat-Parent** liefert der Orc zusätzlich einen kurzen Chat-Hinweis („Response liegt in deiner Inbox") bzw. hängt sie ans nächste Briefing (Sichtbarkeits-Regel, C5).

## B2 — Orc-Eingangsprüfung (vor jeder Aktivierung)

Reihenfolge verbindlich; jeder Fehlschlag = `abgelehnt` mit Pflichtbegründung:

1. **Spawn-Freeze (B1/B4, GCR-2026-11-05-042):** Freeze aktiv → `geparkt` (keine Ablehnung — Übergabe-Vermerk im Spawn-Log, Folge-Session entscheidet).
2. **Kontingent-Attribution (Mensch-Regel 2026-11-16):** ein delegiertes Kind zählt zum **Kontingent des anfordernden Parent-Fachagenten**, nicht aufs globale Parallel-Limit 10 („sie gehören ja zum Fachagenten"). Die Mengen-Bremse ist stattdessen die Parent-Quota (§B6: ≤2 aktiv / ≤4 gesamt je Parent-Task — ein Request = ein Paket = max. 1 Kind). Sicherungs-Klausel: überschreitet die Summe aller aktiven Aktivierungen (regulär + delegiert) faktisch die 10-Marke, meldet der Orc einen Saturation-Überlauf-Befund im Briefing — Information statt hartem Block; Kalibrierung via §B7-Eval. **Saturation-Bezug:** delegierte Kinder erfüllen das Auslastungs-Ziel nicht und verbrauchen keine regulären Slots — parent-attribuiert, additiv; Einordnung nach Ticket-Priorität unverändert. **Freeze-Wechselwirkung:** Spawn-Freeze gilt auch für delegierte Spawns — der Spawn ist eine neue Orc-Aktivierung in der Orc-Session (Prüf-/Assignment-/Konsolidierungs-Kontext); `geparkt` bleibt korrekt. Die Self-Spawn-Ausnahme E-2 (Parent führt deklariertes Paket-Regime zu Ende) gilt **nicht** — dort spawnt der Parent selbst, hier der Orc.
3. **Parent-Validität:** Parent-Task existiert und läuft; Request-Affected-Files ⊆ Parent-Scope (Subset-Check wie Self-Spawn Regel 3).
4. **Konflikt-Check (Dateien + geteilte mutable Ressourcen):** Paket-Files disjunkt gegen alle laufenden Tasks **und** gegen die verbleibenden Parent-Pakete; zusätzlich disjunkt gegen **geteilte mutable Ressourcen** (Lockfiles, Build-/Test-Artefakte, Migrations-Sequenzen, Shared-State — Analog §Delegierte Spawns Regel 3) **und** gegen den **Git-Index des geteilten Checkouts** (§B6 Shared-Checkout-Regel).
4b. **Parallel-Tauglichkeits-Check:** `sequentiell-nach`-Requests werden nicht aktiviert, solange das referenzierte Paket läuft (Status `geparkt`-äquivalent: queued mit Vermerk im Spawn-Log; Aktivierung nach Kind-TaskResult). `parallel`-Requests ohne saubere Disjunktheits-Deklaration → Ablehnung via Check 4.
5. **Profil-Match:** registriertes `kiaf-`-Profil für die Rolle → Subagent-Spawn; sonst Multi-Chat-Routing; weder noch möglich → `abgelehnt`.
6. **Gate-Plausibilität:** Paket hinreichend zerlegt (DoD vorhanden, kein „delegiere alles"-Request); Begründung benennt Kontext-Druck/Parallelisierbarkeit. Bei **Subagent-Parents** ist die DoD-Schärfe der einzige Qualitätsanker (der zustandslose Parent kann Paket-Schnürung nicht validieren) — hier besonders streng prüfen.

Bei Annahme generiert der Orc ein **reguläres TaskAssignment** (Ableitungs-Regeln): eigene Sub-Task-ID (`<parent-id>-d<n>`), Context-Excerpt 1:1 übernommen, Parent-Task-ID als Referenz, Freigabe-Felder nur per §B5, Flag `delegated: true` + Verweis auf die Request-Message-ID + Prompt-Constraint „keine DelegationRequests, kein run_subagent". **Spawn-Log-Markierung:** „delegiert von `<agent>` (DelegationRequest `<msg-id>`)" zusätzlich zu den Standard-Feldern (`session-status.md`-Spawn-Log).

**Ermessens-Kante / D-Einordnung:** die Annahme ist **mechanische Pflichterfüllung** (Check-Durchlauf innerhalb eines bereits beauftragten Parent-Tasks), keine Entscheidung mit materiellem Ermessen — sie wird als `delegation`-Log-Einzeiler gezählt (§B6), nicht als Mensch-Eskalation (Abgrenzung zum Präzedenz „Task-Beauftragung = MED": der betrifft Neu-Beauftragung mit eigenem Scope, nicht Paket-Split ⊆ Parent). Ermessen steckt nur in Check 6 und Profil-/Modus-Wahl; Requests, die über den deklarierten Parent-Scope/-Rahmen hinaus Ermessen mit materiellen Folgen verlangen, sind `abgelehnt` oder Mensch-OQ — kein Orc-Eigenentscheid.

## B3 — Ergebnis-Rückfluss

- **Default `orc`:** Kind-TaskResult läuft wie immer an die Orc-Inbox (Zwei-Kopien). Der Orc konsolidiert: er merged das Paket-Ergebnis ins Gesamt-Bild des Parent-Tasks (QS-Pflicht, Stichproben-Verifikation bleibt) und informiert den Parent — Chat-Parent per `DelegationResponse`-Notiz mit Ergebnis-Summary + Chat-Hinweis (C5); Subagent-Parent über das Orc-Briefing an den Menschen. Begründung: Orc-as-Hub, zentrale Konflikt-/Qualitäts-Sicht, Subagent-Parents können ohnehin nicht konsolidieren (zustandslos).
- **Ausnahme `parent`** (nur mit Begründung im Request + Orc-Flag `result-copy-to: <parent>` im Kind-Assignment): erlaubt, wenn der Parent ein **session-persistenter Chat-Agent** ist UND die Begründung die **konsumierende Folgearbeit benennt** — welche laufende Parent-Teilarbeit das Ergebnis unmittelbar weiterverarbeitet (enger Fachkontext, z. B. Teil-Analyse als Input). Ohne benannte Konsum-Stelle → Default `orc`. Durchführung: Kind liefert wie immer an die Orc-Inbox; der Orc stellt zusätzlich eine Zustellkopie in die Parent-Inbox — **kein** direktes Kind→Parent-Schreiben (Hub bleibt). Der Parent konsolidiert dann selbst und bleibt für das Gesamt-Ergebnis verantwortlich; das Parent-TaskResult deklariert die Kind-Beiträge (Child-Log-Analogon).
- **Empfehlung:** Default `orc` — die Parent-Ausnahme spart einen Orc-Konsolidierungs-Schritt, kostet aber Hub-Überblick und verlagert Merge-Verantwortung; sie ist für fließende Facharbeit gedacht, nicht der Regelfall.
- **Subagent-Parents:** Ergebnis-Rückfluss ist zwingend `orc` (zustandslos — der Parent endet mit seinem TaskResult; Konsolidierung liegt beim Orc).

## B4 — Kontext-Transfer: Auszugspflicht statt Voll-Kontext

Subagenten sind zustandslos — der gesamte Fachkontext muss im `Context-Excerpt`-Feld stehen. **Format (Pflicht, Richtwert ≤ ~40 Zeilen):**

1. Paket-Ziel + DoD (1–3 Zeilen).
2. Relevante Zwischenstände/getroffene Entscheide des Parent-Tasks (Stichpunkte, keine Prosa).
3. Constraints/Nebenbedingungen (Konventionen, verbundene Dateien außerhalb Paket-Scope als read-only-Kontext).
4. Referenzliste: Repo-Pfade zu Parent-Artefakten/Zwischenständen — **Pfade statt Inline-Kopien** (das Kind liest bei Bedarf).

Verboten: Voll-Transkript, Chat-Log-Dump, unmarkierte Annahmen als Fakten (Assumption-Disziplin gilt). Der Orc übernimmt das Excerpt 1:1 ins Kind-Assignment — inhaltliche Lücken sind Ablehnungsgrund („Gate-Plausibilität", Check 6), keine Orc-Nachdichtung.

## B5 — Freigabe-Vererbung: deklarieren, deckeln, nie erweitern

- **Keine implizite Vererbung.** Der Request deklariert benötigte Klassen (`Benötigte Freigaben`); ohne Deklaration gilt `keine`.
- **Deckelung auf Parent-Rahmen:** der Orc darf höchstens vererben, was das **Parent-Assignment selbst trägt** — `Live-Ops-Freigabe`/`Git-Freigabe` des Kindes ⊆ Parent-Freigabe. Erweitern ist verboten (kein Freigabe-Laundering über Delegation).
- **Aufruf-gebundene Freigaben sind nicht vererbbar:** Klasse-S-Live-Ops-Freigaben sind an Ziel-Image-Tag + Stack-Name + Vollform-Aufruf gebunden (R4-Pflichtenheft d, `subagent-orchestration-policy.md` §Grenzen der Subagenten) — ein ⊆-Erbe ist faktisch unmöglich. Request mit Live-Ops-Bedarf → Ablehnung oder Multi-Chat mit eigener enger Freigabe ⊆ Parent.
- **Subagent-Spawn-Form gilt strukturell:** Kinder als `run_subagent`-Subagenten erben **nie** Git-Schreib (`git-delegation-policy.md` §Scope) und erben Live-Ops nur unter dem Klasse-S-Regime (`kiaf-devops`, fg-Pflicht, Kommando-Mirror, Whitelist). Ein Request mit `Git`-Bedarf, der per Subagent-Spawn bedient würde → Orc-Optionen: Multi-Chat-Routing (dort ist `Git-Freigabe:`-Vermerk ⊆ Parent möglich) oder Ablehnung.
- **Multi-Chat-Kind:** vererbt `Git-Freigabe:`/`Live-Ops-Freigabe` jeweils nur im Rahmen des Parent-Assignments (Deklaration hebt Negativlisten nie auf — M-028-2-Prinzip).

## B6 — Grenzen

- **Kein Anspruch auf Spawn** — der Request ist eine Anfrage; Ablehnung mit Pflichtbegründung (fehlgeschlagener Check) ist Normalfall, kein Fehlverhalten.
- **Tiefe hart 1:** ein via DelegationRequest aktiviertes Kind darf selbst **keine** DelegationRequests stellen und nicht self-spawnen (Flag `delegated: true` im Kind-Assignment + Prompt-Constraint „keine DelegationRequests, kein run_subagent" — Durchsetzung analog Self-Spawn Regel 2; bei Subagent-Kindern greift zusätzlich plattformseitig `max-nesting` ungesetzt, keine Enkel-Spawns strukturell möglich — Restrisiko verbleibt nur auf Multi-Chat-Seite, dokumentierte Assumption). Delegations-Ketten sind verboten.
- **Quota je Parent-Task (alleinige Mengen-Bremse, §B2.2):** ≤ 2 gleichzeitig aktive DelegationRequests und ≤ 4 gesamt je Parent-Task — **inkl. abgelehnter/geparkter** Requests (Resubmission-Loop-Deckel). **Ablehnungs-Zähler:** ≥2 Ablehnungen desselben oder überlappenden Pakets → automatischer Befund/Orc-Eskalation statt weiterer Resubmission; kein separater Cooldown nötig, solange der Gesamt-Deckel alle Requests zählt. Bei mehr Restarbeit → Parent meldet Split-Bedarf im TaskResult an den Orc (der splittet beim Folgeticket selbst).
- **Shared-Checkout-/Index-Regel:** max. **1 Git-mutierender Agent je Working-Tree/Checkout** — Agenten mit `Git-Freigabe` (oder deren Paket Git-mutierende Schritte enthält: Staging, Branch-Switch, Commit) auf demselben Checkout werden sequenziell geroutet; gleiches gilt für **Live-Ops auf demselben Zielsystem** (sequentiell). Ausweichoption (Mensch-Entscheid vorbehalten — 2026-11-16: **nein**): parallele Git-Arbeit über getrennte `git worktree`-Checkouts — bis zu einer Freigabe gilt die Sequenzialitäts-Regel.
- **Gesamt-Kinder-Count (Orc-Prüfpunkt):** bei self-spawnable-Parents zählt der Orc Self-Spawn-Kinder + DelegationRequest-Kinder des Parent-Tasks zusammen — auffällige Aggregations-Muster (Quota-Umgehung über beide Regime) sind Befund.
- **Abgrenzung Self-Spawn:** `self-spawnable`-Profile nutzen für **gleichprofil-Pakete** weiterhin das Self-Spawn-Regime (`DelegationAssignment`, mailbox-neutral). `DelegationRequest` ist der Weg für Cross-Role-Pakete, nicht-spawnfähige Profile und Fälle jenseits der Self-Spawn-Quota. Doppelnutzung eines **identischen oder überlappenden** Pakets über beide Wege = Prozessverstoß.
- **Zählpflicht decision-log:** der Orc trägt je DelegationRequest-Entscheid einen Einzeiler in die aktive Monatsdatei `agent-system/decision-log/<YYYY-MM>.md` ein (Tag `delegation` mit Parent-Attribution `delegated to <parent-task>`; Format + Schreibweg: `decision-log.md` §Konventionen via `scripts/agent-system/append-decision.sh`) — Eval- und Missbrauchs-Datenbasis.

## B7 — Wirksamkeits-Eval (IB-017-Bezug)

- **Eval-Turnus:** Review-Briefing nach **~5 DelegationRequests oder ~4 Wochen** (was zuerst; Entscheid über Fortbestand/Anpassung beim Menschen).
- **Wirksamkeits-Kriterien:** (a) ≥1 produktiver Einsatz mit dokumentiertem Kontext-/Zeitgewinn (Parent-TaskResult-Angabe), (b) **keine** durchgeschlupfte Scope-Kollision (Affected-Files-Check wirkt), (c) Ablehnungsquote plausibel — dauerhaft 0 % = Prüfung ohne Biss, dauerhaft 100 % = Kriterien unklar, beides Befund, (d) kein Orc-Overload-Befund (Request-Flut statt Entlastung), (e) Saturation-Überlauf-Befunde (§B2.2) ausgewertet — Kalibrierung der Parent-Attribution.
- **Rücknahme-Trigger:** Delegation-Loop/Missbrauch (§B6-Verstoß), Freigabe-Vererbungs-Verstoß (§B5) oder Orc-Overload-Befund → Regime-Aussetzung bis Mensch-Entscheid; Verstoß = Finding + IB-017-Reopen-Vermerk (`improvement-backlog.md`).

## Abschlussregel

Der DelegationRequest ist eine geprüfte Anfrage, kein Spawn-Recht — Orc-as-Hub, Budget-Disziplin und menschliche Hoheit bleiben unverändert.
