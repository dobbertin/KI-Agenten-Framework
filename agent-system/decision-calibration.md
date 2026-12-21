# Decision Calibration — Lern-Log menschlicher Klassifizierung

## Zweck

Append-only Lern-Log menschlicher Klassifizierungs-Entscheide (GCR-2026-12-21-010, adaptiert aus OWS `decision-calibration.md`, GCR-2026-12-14-095-Umfeld): eine Zeile je Mensch-Entscheid über eine Agenten-Klassifizierung. Ziel: aus den gesammelten Klassifizierungen künftige MED-Autonomie-Erweiterungen per Eval-GCR ableiten — die Datenbasis wächst hier, Regeländerungen erfolgen **nur** via GCR (`agent-system/decision-classification-policy.md` bleibt SSOT des Regimes).

## Konventionen

- **Wer schreibt**: der Orchestrator — nach jedem Mensch-Entscheid, der eine Agenten-Klassifizierung bestätigt, korrigiert oder verschärft.
- **Format** — eine Zeile je Mensch-Entscheid:

  `| <YYYY-MM-DD> | <Referenz (Task-ID/GCR)> | <Entscheidung> | <Mensch-Klasse> | <Muster-Notiz, 1 Zeile> |`

- Append-only; Korrekturen als neuer Eintrag mit Verweis.
- **Muster-Notizen sind Beobachtungen, keine Regeln** — aus ≥2 gleichlautenden Muster-Notizen kann der Orchestrator einen Eval-GCR-Entwurf (MED-Subdomain-Erweiterung oder Schwellen-Anpassung) vorbereiten; die Regel gilt erst mit Governance-Review + Mensch-Entscheid.
- Basisdatensatz: die 9 Kalibrierungs-Entscheide vom 2026-10-28 (GCR-035 Anhang A, dokumentiert in `agent-system/decision-classification-policy.md` §Kalibrierung) sind hier **nicht wiederholt** — sie bilden den Startpunkt, nicht Einträge.

## Einträge

| Datum | Referenz | Entscheidung | Mensch-Klasse | Muster-Notiz |
|---|---|---|---|---|
