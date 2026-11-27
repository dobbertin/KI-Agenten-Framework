# Governance Change Request Template

## Purpose

Use this template when an agent proposes a change to:

- global rules
- workflows
- `AGENTS.md` files
- agent behavior
- approval policy
- knowledge routing
- completion checklist
- collaboration process

Agents must not silently modify governance rules.
They must create a Governance Change Request first.

## Template

Sektionen mit `*(Pflicht)*` sind Pflicht, `*(optional …)*`-Sektionen nur bei einschlägigem Bezug.

~~~markdown
# GCR-<YYYY-MM-DD>-<NNN> — <Kurztitel>

## Metadaten

- **GCR-ID**: GCR-<YYYY-MM-DD>-<NNN>
- **Datum**: <YYYY-MM-DD>
- **Status**: <Status inkl. Ketten-Glied-Stand> — Status-Vokabeln: `Draft (Proposed)` / `Accepted` / `Rejected` / `Deferred` / `Accepted/Implemented`
- **Proposed By**: <Agent / Mensch, ggf. Beauftragungs-Referenz>
- **Ursprung**: <Finding / IB-Eintrag / Mensch-Impuls, mit Referenz>
- **Priorität**: low / medium / high
- **Human Approval Required**: Yes / No
- **Betroffene Dateien (voraussichtlich)**: <Liste; optional je Baustein differenziert>

## Problem / Befund *(Pflicht)*

<finding-basierte Beschreibung; nummerierte Befunde (z. B. G1/K1) wo sinnvoll>

## Regel-Vorschlag *(Pflicht)*

<Multi-Datei-Drafts: Baustein-Struktur — `### B1 — <ziel-datei> (<ist> → <prognose>)` je Baustein mit Ziel-Datei und Zeilen-Prognose; Ein-Punkt-Mini-GCRs: Freitext>

## Abgrenzung *(Pflicht)*

<expliziter Nicht-Gegenstand des GCR>

## Betroffene Agenten / Workflows *(Pflicht)*

<betroffene Agenten; Workflows oder „keine betroffen">

## Budget-Check (Pflicht)

Je als betroffen deklarierter Ziel-Datei eine Zeile:

`<pfad> — Ist X/Limit → Prognose Y; Disposition: inline | auslagern | eigene Datei`

- Geltung: alle Budget-Typen der §Limits-Tabelle (`agent-system/instruction-budget-policy.md`); Messkonvention: nicht-leere Zeilen (`Measure-Object -Line`).
- Pflicht-Disposition (Auslagerung / eigene Datei erwägen + begründen) ab Prognose >Limit; bei Prognose ≥90 % des Limits Warnhinweis-Disposition (Auslagerungs-Option nennen, `inline` begründbar).
- Keine Rückwirkung: Geltung ab dieser Regel für neue Drafts; laufende Drafts erben den Check freiwillig beim nächsten Review-Touch.

## Risiko bei Änderung *(Pflicht)*

<was kann bei Annahme schiefgehen>

## Risiko bei Nicht-Änderung *(Pflicht)*

<was kann bei Ablehnung schiefgehen>

## Compatibility Impact *(optional — bei Plattform-/Tool-Bezug)*

<betrifft Windsurf, Codex, Claude Code, Cursor oder generische `AGENTS.md`-Kompatibilität?>

## Prüfschwerpunkte für Governance-Review *(Pflicht — 3–5 Punkte)*

1. <Punkt>

## Open Questions (mit Vordisposition) *(Pflicht — je OQ ein `D-Klasse:`-Tag)*

- **OQ-1** | `D-Klasse: LOW / MED / HIGH` — <Frage> — *Vordisposition: <Empfehlung>*

## Empfehlung *(Pflicht)*

<empfohlener Entscheid>

## Human Decision *(Pflicht — Checkboxen)*

<Hinweis Kodifizierungs-GCR: bei dokumentierter Mensch-Quell-Vorgabe (Datum + Wortlaut-Sinn sowie Fundstelle, soweit dokumentiert — Message-ID, session-status-/decision-log-Zeile, OQ-Batch; nicht datei-verifizierbare Vorgaben als solche markieren) entfällt das eigene Entscheid-Gate — Quell-Vorgabe hier dokumentieren statt Human Decision abzufragen; Zweifel am Vorliegen → Gate bleibt (`decision-classification-policy.md` §Ziel-/Weg-Entscheid-Trennung, GCR-2026-11-26-060).>

- [ ] Freigabe wie vorgeschlagen (OQs wie vordisponiert)
- [ ] Freigabe mit Anpassungen: ___
- [ ] Split-Fallback (Baustein(e) freigeben, Rest zurückstellen): ___
- [ ] Ablehnung: ___

## Follow-Up Actions (nach Freigabe) *(Pflicht)*

1. <Dateien / Workflows / Registry-Einträge, die nach Freigabe aktualisiert werden>
~~~

## Format-Regeln

- **Mini-GCR:** dasselbe Format in Kurzform — Pflicht-Sektionen bleiben Pflicht, dürfen aber einzeilig ausfallen (z. B. „Abgrenzung: nicht Gegenstand — …"); einzeilig heißt: Inhalt vorhanden, nicht weggelassen.
- **Keine Rückwirkung:** Alt-Drafts (GCR-001–052) werden nicht migriert — dieses Format gilt für neue Drafts; der Altbestand bleibt historisch gültig.
