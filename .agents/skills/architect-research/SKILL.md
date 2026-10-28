---
name: architect-research
description: Unterstützt strukturierte ADR-Recherche — Web-Search-Strategien, Options-Vergleich, Sicherheitsanalyse und Quellen-Dokumentation.
---

# Architect Research Skill

## Zweck

Strukturierte Recherche für Architecture Decision Records (ADRs). Standardisiert Web-Search, Options-Vergleich, Sicherheitsanalyse und Quellen-Dokumentation.

## Wann nutzen

- ADR-Recherche mit mehreren Optionen
- Architekturentscheidungen mit Security-Relevanz
- Options-Vergleiche für technische Entscheidungen
- Bei Mention oder explizitem Aufruf

## Web-Search-Strategien

### Quellen-Hierarchie (Priorität)

1. **Offizielle Dokumentation** — Hersteller-Docs, RFCs, Specs (höchste Priorität)
2. **Offizielle Repositories** — GitHub-Readme, Release-Notes, Issues
3. **Etablierte Tutorials/Blogs** — mit Quellenangabe, nicht generisch
4. **Community-Diskussionen** — GitHub-Issues, Stack Overflow, Foren (nur als Ergänzung)

### Such-Tiefe

- **Pro Option**: min. 2 unabhängige Quellen
- **Kritische Aussagen**: verifizieren gegen offizielle Doku
- **Versions-spezifische Features**: Release-Notes prüfen (nicht veraltete Doku)
- **Security-relevante Aussagen**: immer offizielle Quelle, nie Blog-Vermutung

### Such-Strategie

- Start breit, dann verengen: Technologie-Name → Feature → Vergleich → Security
- Alternative Schreibweisen und Konkurrenz-Produkte suchen
- "vs"-Suchen für Options-Vergleiche nutzen
- Versionsnummern in Suche aufnehmen bei Versions-spezifischen Fragen

## Templates

Drei Templates unterstützen die Strukturierung:

1. **`options-comparison-template.md`** — standardisierte Vergleichstabelle für ADR-Options
2. **`security-analysis-template.md`** — Risiko-Identifikation und Prüfung auf Verschärfung zentraler Ausfall-/Sicherheitsrisiken
3. **`source-documentation-template.md`** — konsistente Quellen-Referenz-Formatierung

Templates kopieren und pro ADR ausfüllen. Nicht inline in ADR duplizieren — ADR verweist auf ausgefüllte Template-Struktur.

## Abschluss-Regeln

- **Quellen bewahren** — jede Aussage mit Quelle belegen, URLs dokumentieren
- **Annahmen markieren** — explizit als "Annahme" kennzeichnen, nicht als Fakt
- **Unsicherheit dokumentieren** — bei unklaren Aussagen: "OQ" (Open Question) erstellen
- **Versions-Datum** — Quellen mit Abruf-Datum versehen (Doku kann sich ändern)
- **Security-Aussagen** — immer verifizieren, nie raten; bei Unsicherheit Security Agent einbinden
- **Fallback-Strategie** — pro empfohlene Option einen Fallback dokumentieren

## ADR-Struktur-Referenz

Ein ADR sollte enthalten:
- Entscheidung (mit Primär-/Fallback-Empfehlung)
- Kontext (User-Entscheidungen, Rahmenbedingungen)
- Recherche (pro Thema: Optionen, Vergleich, Empfehlung)
- Sicherheitsanalyse (Risiken, Mitigationen, Verschärfung zentraler Risiken)
- Konsequenzen (Positiv/Negativ/Neutral)
- Alternativen (verworfen mit Begründung)
- Offene Fragen (OQ-Tabelle)
- Verweise (andere ADRs, architecture.md)
- Quellen (mit Abruf-Datum)

## Grenzen

- Skill ersetzt nicht den Security Agent — Security-Reviews separat einholen
- Skill ersetzt nicht den Reviewer — Plan-Review separat einholen
- Skill strukturiert Recherche, trifft keine finalen Entscheidungen — Mensch entscheidet
