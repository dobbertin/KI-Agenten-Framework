# Instruction Budget Policy

## Zweck

Diese Policy begrenzt und kontrolliert die Kontextgröße und Regelmenge, die Agenten verarbeiten müssen.

Ziel ist, dass Agenten effizient arbeiten und nicht durch übermäßig lange Regeldateien überlastet werden.

## Grundregel

Kurze Regeln sind bessere Regeln.

Research über 2.500+ Repositories zeigt: AGENTS.md-Dateien über 150 Zeilen liefern diminishing returns und erhöhen Inference-Kosten um 20-23% ohne bessere Agent-Performance.

## Limits

| Dateityp | Ziel | Harte Grenze |
|---|---|---|
| Root `AGENTS.md` | ≤ 150 Zeilen | 180 Zeilen |
| agentenspezifische `AGENTS.md` | ≤ 150 Zeilen | 180 Zeilen |
| Windsurf Workflows | < 12.000 Zeichen | 15.000 Zeichen |
| Skills `SKILL.md` | ≤ 120 Zeilen | 150 Zeilen |
| Policies | so kurz wie möglich, vollständig | 200 Zeilen |
| Registry/Index-Dateien (z.B. `agent-registry.md`) | so kurz wie möglich, vollständig | 200 Zeilen |

Messkonvention für alle Limit-Angaben: nicht-leere Zeilen (`Measure-Object -Line`).

Skill-Ressourcen-Dateien (Supporting-Files im Skill-Ordner, lazy geladen): einzeln ≤ 200 nicht-leere Zeilen als Orientierungswert — weich, keine harte Grenze wie `SKILL.md`; bei Überschreitung Auslagerungs-/Split-Disposition dokumentieren (GCR-2026-11-23-051).

Klärung: Invoke-Kontext zählt nicht ins Datei-Budget — lazy-geladener Skill-Kontext (`SKILL.md` + aufgerufene Ressourcen) ist Lademechanik, kein Datei-Limit-Gegenstand; §Limits misst ausschließlich Dateigrößen.

## Qualitätsregeln für AGENTS.md

### Show, don't tell

Ein Code-Beispiel pro Konvention ist besser als drei Absätze Beschreibung.

### Link instead of duplicating

Details in Policies, Workflows oder docs auslagern. AGENTS.md verweist nur.

### Keine generischen Anweisungen

Nur projekt-/framework-spezifische Regeln, die der Agent nicht ohnehin weiß. Keine "Follow best practices"-Floskeln.

### Konkret statt verbose

Listen zu kompakten Sätzen zusammenfassen. Keine Wiederholung von Inhalten, die schon in Policies stehen.

### Keine Beispiel-Blöcke in AGENTS.md

Beispiele gehören in docs/ oder Workflows. AGENTS.md enthält Regeln, keine Tutorials.

### Living documentation

AGENTS.md im selben Commit/PR aktualisieren wie die Code-Änderung, die die Regeln betrifft.

## Auslagerung

### Pointer-Fähigkeit

Nur „Wie-genau"-Inhalte (Detail, Prozedur, Tabelle, Beispiel) dürfen hinter eine Referenz; „Was-gilt"-Kernregeln bleiben inline in Kurzform. Boundaries und verbindliche Verhaltensgrenzen stehen niemals ausschließlich hinter einer Referenz. Die Inline-Kurzform enthält keine Zahlen oder Parameter, die gegenüber der Referenz driften könnten — die Referenz ist stets SSOT.

### Pointer-Standard

Format `Details: <pfad>` bleibt der Default für Hintergrund- und Vertiefungs-Referenzen. Der Marker `Pflichtlektüre:` kennzeichnet Referenzen, ohne deren Lektüre die Inline-Regel nicht ausführbar ist — Kriterium: Ablauf-/Verfahrens-Referenzen (z.B. Inbox-First-Ablauf, Delivery-Check), nicht optionale Hintergrund-Lektüre. Marker sparsam einsetzen.

Wenn eine Datei zu lang wird, prüfe in dieser Reihenfolge:

1. Policy (`agent-system/`)
2. Workflow (`.windsurf/workflows/`)
3. Skill (`.windsurf/skills/`)
4. Dokumentation (`docs/`)
5. Obsidian LLM-Wiki

Auslagerungsziele:

- verbindliche Regeln → Policy
- manuell gestartete Abläufe → Workflow
- wiederverwendbare Fähigkeiten → Skill
- Erklärungen und Hintergründe → Dokumentation
- Begründungen, Learnings → Obsidian LLM-Wiki

**GCR-Bezug:** je als betroffen deklarierter GCR-Ziel-Datei ist ein Budget-Check Pflicht-Prüfpunkt in der Entwurfs-/Review-Strecke — Sektion „Budget-Check" in `agent-system/governance-change-request-template.md`, Review-Punkt in `agent-system/agents/governance/AGENTS.md` §Governance Change Requests (GCR-2026-11-16-046).

## Governance-Prüfung bei Überschreitung

### AGENTS.md über 150 Zeilen

Der Governance Agent prüft:

- ob Inhalte in Policy, Workflow, Skill, docs oder Wiki ausgelagert werden sollten
- ob die Überschreitung gerechtfertigt ist
- ob Konsistenzprobleme entstehen würden

**Pflicht-Audit-Checkliste (ab 150 Zeilen):** Bei jeder Prüfung ab 150 Zeilen ist zwingend eine Auslagerungs-Kandidatenliste zu erstellen. Kandidaten: Tabellen >5 Zeilen, Prozeduren >5 Schritte, Code-/Beispiel-Blöcke, Detail-Duplikate zu Policies.

### AGENTS.md ab 170 Zeilen (Auslagerungs-Sperre)

Ab 170 Zeilen dürfen keine neuen Inhalte mehr inline ergänzt werden (Ausnahme: Boundaries, Identität). Jede Ergänzung erfordert eine gleichzeitige Auslagerung mit Netto ≤0 Zeilen.

### AGENTS.md über 180 Zeilen (harte Grenze)

- Governance Change Request erstellen
- Auslagerungsempfehlung verpflichtend dokumentieren
- menschliche Entscheidung einholen
- keine Umstrukturierung ohne Freigabe

## Verboten

Agenten dürfen nicht:

- Regeln kürzen, um unter ein Limit zu fallen, wenn dabei wichtige Regeln verloren gehen
- Limits heimlich ändern
- Auslagerungen ohne Konsistenzprüfung vornehmen
- generische Anweisungen einfügen ("Follow best practices", "Write clean code")
- Beispiel-Blöcke in AGENTS.md einfügen (gehören in docs/)
- Inhalte duplizieren, die schon in Policies stehen

## Anwendung bei neuen Agenten

Wenn ein neuer Agent erstellt wird:

1. Agent-spezifische `AGENTS.md` unter `agent-system/agents/<name>/AGENTS.md` erstellen
2. ≤ 150 Zeilen einhalten
3. Nur projekt-/framework-spezifische Regeln
4. Verweise auf zentrale Policies statt Duplikation
5. Governance Agent prüft vor Freigabe

## Anwendung bei Erweiterung bestehender Agenten

Wenn ein Agent erweitert wird:

1. Prüfen ob die neuen Regeln in eine bestehende Policy ausgelagert werden können
2. AGENTS.md nur ergänzen wenn die Regel agentenspezifisch ist
3. Nach Ergänzung: Zeilenzahl prüfen, ggf. auslagern
4. Governance Agent prüft bei Überschreitung von 150 Zeilen

## Abschlussregel

Effizienz durch Kürze. Kürze durch klare Trennung von AGENTS.md, Policy, Workflow, Skill und Wiki. 150 Zeilen als Best Practice, 180 als harte Grenze.
