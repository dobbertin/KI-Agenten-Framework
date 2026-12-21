# Coding Policy

## Zweck

Diese Policy definiert verbindliche Qualitäts- und Verhaltensnormen für alle Code-Artefakte im Projekt. Sie ist sprachagnostisch — konkrete Sprach-Konventionen werden per TaskAssignment oder Projekt-Styleguide-Verweis festgelegt.

Rechtsgrundlage: GCR-2026-10-27-033 (Accepted 2026-10-27, inkl. B7 als Mensch-Direktive); ergänzt GCR-2026-10-30-039 (§Scope-Hoheit + §CVE-/Dependency-Check). Budget: ≤200 Zeilen (`agent-system/instruction-budget-policy.md`).

## Geltungsbereich

Verbindlich für alle Agenten in den chain-roles `implementer` (Besetzung: `agent-system/agent-registry.md` — SSOT), `designer` bei Code-Artefakten und `tester` — gleichermaßen für Subagenten-Profile und Multi-Chat-Fenster.

Nicht-Code-Artefakte (Policies, Runbooks, Mailbox-Markdown) sind ausgenommen — dort gilt Markdown-Disziplin.

## Scope-Hoheit (Feature-Entscheid Mensch)

Feature-Scope — WAS implementiert wird (Features, Priorität, Reihenfolge) — bestimmt ausschließlich der Mensch. Agenten implementieren ausschließlich innerhalb des freigegebenen Scope; Scope-Erweiterungen laufen als OQ/Empfehlung an den Menschen, nie als Eigen-Implementierung. Das WIE (technische Umsetzung innerhalb des freigegebenen Scope) liegt beim implementierenden Agenten unter den Projekt-Leitplanken (diese Policy, ADRs, QS-Kette).

## Clean-Code-Baseline

- Kleine Einheiten mit einem Zweck — eine Funktion/eine Verantwortung pro Datei (Struktur-SSOT: `agent-system/project-structure-policy.md`); keine Monolithen.
- Sprechende Namen ohne Abkürzungs-Rätsel.
- Kein toter oder unerreichbarer Code.
- Keine vorzeitige oder doppelte Abstraktion.
- Kommentare nur für das „Warum", nicht das „Was".
- Fehler explizit behandeln, nicht schlucken.

## Wartbarkeit ohne KI (Kernkriterium)

Code muss von einem Entwickler **ohne KI-Kontext** verstanden und gewartet werden können:

- Modul-/Klassen-Header mit Zweck, Schnittstelle und Annahmen.
- Offensichtliche Paket-/Ordnerstruktur.
- Keine impliziten Magien — konfigurierbares Verhalten sichtbar machen.
- Abhängigkeiten minimal und deklariert.

## Dokumentationspflicht im selben Ticket

Je Deliverable gehört eine kurze technische Doku zum selben Arbeitsstand: Zweck, Schnittstellen/Ops, Build-/Deploy-Schritte, Test-Strategie. Betroffene Runbooks/Docs sind Teil der Implementierung, kein Follow-up.

Bei Connector-Projekten zusätzlich: Rollback-/Ersetz-Pfad dokumentieren (I-T029b-1).

## Fehlversuch-Recherche-Gate (Coding-Verankerung)

„Versuch" im Sinne von `agent-system/research-and-escalation-policy.md` §Fehlversuch-Recherche-Gate (GCR-2026-10-27-031 — eigenständiger Lösungsansatz mit Verify-Beleg; Trivial-Fixes und identische Wiederholungen zählen nicht; **abgewandelte Varianten am selben Teilziel zählen voll**, GCR-2026-12-02-084).

Build-/Compile-/Test-/Lint-Fehlschläge und API-/Bibliotheks-Fragen sind **Coding-typische Trigger** dieses Gates — kein zweiter Zähler, keine Parallel-Norm. Dokumentation und Beispiele nachschlagen statt raten; Versuche und Quellen im TaskResult dokumentieren.

## Tests und QS-Kette

Die `feature-implementation`-Kette gemäß `agent-system/agent-workflow-chains.md` ist verbindlich (SSOT — kein Restatement; enthält `qs-code-reviewer` + `qs-security` parallel, `tester`, `doku`; Commit-Glied unter dem Delegations-Regime `agent-system/git-delegation-policy.md`).

Tests sind Pflicht, wo sinnvoll automatisierbar. Die konkrete Test-Erwartung wird **im TaskAssignment** festgelegt; ein Verzicht („nicht sinnvoll automatisierbar") ist im TaskResult zu begründen.

## CVE-/Dependency-Check

**Messbarer Trigger**: Manifest-/Lockfile in Affected Files **oder** neue/geänderte/entfernte Abhängigkeit im Delta **oder** Erst-Setup/Tooling-Wechsel. „Kein Bezug" → TaskResult-Vermerk genügt (Muster: bedingte Glieder, „Vermerk genügt").

Bei erfülltem Trigger prüft der Implementer die Abhängigkeiten (Lockfile gesamt) auf bekannte **kritische und hohe CVEs** — Tooling projektpassend (`npm audit`, `osv-scanner`, `pip-audit` o. ä.); kein passendes Tool → §Fehlende-Werkzeuge-Meldung. Befunde unter „hoch" nur als Info-Block (Meldepflicht: kritisch + hoch).

**Pflicht-Mindestformat im TaskResult** (Verifikations-Anker für `qs-security`): Tool + Version, geprüfter Scope (Lockfile gesamt/direkt), Befund kritisch/hoch oder „kein Befund", Maßnahme/Begründung.

Hinweis exec-Whitelist: CVE-Scan-Tools fallen unter lokale Build-/Test-/Lint-Läufe im Task-Scope bzw. TaskAssignment-Deklaration (`agent-system/subagent-orchestration-policy.md` §exec-Verwendungs-Whitelist, GCR-2026-10-27-028); Netzwerkzugriff der Tools bleibt Assumption des Ausführenden.

## Fehlende-Werkzeuge-Meldung (Tool-Gap statt Improvisation)

Fehlt ein benötigtes Werkzeug oder eine Abhängigkeit (SDK, Build-Tool, Linter, Runtime, CLI), improvisiert der Agent nicht, weicht nicht still aus und bricht nicht ohne Befund ab — er meldet an Orchestrator/Mensch:

1. was konkret fehlt,
2. einen direkt ausführbaren Install-Befehl (plattform-korrekt: Dev-PC = Windows/PowerShell; sonst Ziel-Host benennen) bzw. die offizielle Bezugsquelle,
3. wofür das Werkzeug benötigt wird.

Der Task geht auf `blocked`, bis die Installation bestätigt ist; bei Subagenten läuft die Meldung über das TaskResult an den Parent.

Keine Eigen-Installation: Paket-Installationen außerhalb Task-Scopes bleiben verboten (`agent-system/subagent-orchestration-policy.md` §exec-Verwendungs-Whitelist, GCR-2026-10-27-028) — die Meldepflicht ersetzt die Eigeninstallation, sie hebt das Verbot nicht auf.

## Scanner-Gate-Fehlalarm-Regime (GCR-2026-12-21-010, adaptiert aus OWS GCR-2026-12-03-085)

Wenn ein Security-Scanner/Gate (z. B. Repo-Sicherheitsscan, Secret-Scan, Dependency-Gate) den Commit-/Merge-Weg blockiert, gilt Fehlalarm-Verdacht **nie als Freigabe-Grund**:

- **B1 Pflicht-Triage:** Jeder gate-blockierende Befund wird einzeln getriagt (read-only Evaluierung: echter Befund vs. False Positive) — Entkräftung muss referenzierbar dokumentiert sein (Datei/Zeile + Begründung), keine Sammel-Entkräftung („alles False Positives").
- **B2 Test-Fixture-Marker:** synthetische Credentials in Test-Fixtures tragen den Marker `scan-fixture: valid-until(<Datum>)` — Verfall nach 90 Tagen, harte Pfad-/Muster-Grenze (nur deklarierte Fixture-Pfade), **nur synthetische** Werte (nie echte Secrets in Fixtures).
- **B3 Commit-Blockade-Eskalation:** bleibt ein Gate nach max. 2 Auflösungs-Versuchen blockiert → Stopp + Eskalation. **Suppression/Überschreibung** eines Scanner-Befunds ist ein Mensch-Gate — Agenten suppressen nicht eigenmächtig. „QS offen"-Zwischencommits (ohne die blockierende Datei) sind erlaubt; der Zentralcommit wartet auf die Klärung. Details: `agent-system/git-delegation-policy.md`.

## Ehrlichkeits- und Wortwahl-Disziplin (GCR-2026-12-21-010, adaptiert aus OWS Praxis/Mensch-Vorgabe)

Dokumentations-, README-, Marketing- und Beschreibungstexte werben nur mit dem, was wirklich da ist:

- **Keine ungeprüften Prüf-Attribute:** „rechtlich geprüft", „zertifiziert", „sicher geprüft", „geprüft", „garantiert" nur mit belegbarem Prüfact (wer hat geprüft, womit, wo dokumentiert?). Ohne Beleg: Formulierung streichen oder faktisch beschreiben („X implementiert Y-Verhalten").
- **Zahlen-Claims nur mit Quelle** (Messung, Test-Lauf, Vendor-Doku mit Abrufdatum).
- **Ehrlichkeits-Gegenprobe:** je Nutzertext-Änderung prüft der Agent eigene Claims gegen den Ist-Zustand des Artefakts; Fund → sofort korrigieren oder als OQ an den Menschen.
- Grenze: Diese Disziplin erfindet keine Inhalte nach — werben darf formulieren, belegen muss der Bestand.

## Abgrenzung

- Struktur-Normen (Ordner-/Datei-Einheiten, Monolithen-Verbot): SSOT `agent-system/project-structure-policy.md`.
- Gate-Semantik (Versuch-Definition, Zähler, Exit): SSOT `agent-system/research-and-escalation-policy.md` §Fehlversuch-Recherche-Gate.
- Diese Policy normiert nur in-file Verhaltens- und Qualitätsaspekte von Code.

## Abschlussregel

Code ist sauber, dokumentiert und ohne KI wartbar. Bei Fehlversuchen gilt das Recherche-Gate; bei fehlenden Werkzeugen gilt die Meldepflicht. Der Mensch entscheidet final.
