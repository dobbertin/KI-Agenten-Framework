---
name: qs-delta-review
description: Delta-/Diff-Review-Disziplin — nutzen bei QS-/Review-Gliedern nach Implementierungs- oder Aenderungs-Tickets — Scope-Treue, Finding-Klassifizierung, Verdict-Taxonomie, Nebenbefund-Handling und Evidenzpfad als Verfahrens-Checkliste (kein fachlicher Inhalt).
---

# QS Delta Review Skill

Kontext: Verfahrens-Checkliste fuer Delta-/Diff-/Stichproben-Reviews nach
Implementierungs-/Aenderungs-Tickets. Dieser Skill regelt das *Verfahren*,
nicht den fachlichen Gegenstand — fachliche Kriterien kommen aus dem
Ticket-Assignment und den Quellen unten. Adaptiert aus OWS
GCR-2026-12-14-093-Umfeld (adaptiert).

## Wann nutzen

QS-Glieder (z.B. security/code-reviewer/reviewer/persona) nach
Implementierungs-, Fix-, Mikro- oder Produktionstickets; Recheck- und
Stichproben-Auftraege; Delta-Reviews von WT-Deltas (git status/diff) gegen
die Assignment-Deklaration.

## Verfahren (Schritte)

1. **Delta-Basis festlegen:** Assignment `Affected Files` als Soll; Ist per
   `git -C "<projekt-root>" status --short` + `git diff`
   (lesend). Basis = deklarierte Dateien + erklaerte WT-Delta-Umgebung.
2. **Scope-Treue:** nur deklarierte Deltas bewerten; jede un-deklarierte
   Aenderung im selben Delta = Nebenbefund (Punkt 7), nie still uebersehen.
3. **Je Fund klassifizieren** nach der im Assignment/Wiki deklarierten
   Finding-Matrix (M-/R-/B-/I-/N-x; Wirkungs-Stufen P1/P2/P3) — je Fund
   Datei:Zeile-Beleg, kein Behauptungsbefund.
4. **Verdict nach Assignment-Konvention** (z.B. APPROVE / FINDINGS /
   BESTEHEN / BESTEHEN-m-B) — Verdict-Wortlaut nicht erfinden; Wiedervorlage-
   Faelle (Nacharbeit, Aufloesung) ausdrücklich dokumentieren.
5. **Ehrlichkeit:** Contract-Tests pruefen was sie pruefen (kein
   Selbst-Test-Schein); fixme/Skip-Anker und Badge-Veraltenheit sauber
   melden — Details: entsprechende Projekt-Wiki-Patterns, falls vorhanden.
6. **Evidenzpfad:** Lauf-/Review-Evidenz in einem runner-fremden,
   projektspezifischen Evidenzpfad (z.B.
   `test-artifacts/<task-id>/<run-label>.log`) — niemals in
   Runner-Cleanup-Verzeichnissen (z.B. `test-results/` des E2E-Runners).
7. **Nebenbefunde:** nicht stumm — je Nebenbefund ein Vermerk im TaskResult
   (Framework-Beobachtung → Governance-Kandidat, Fach-Befund → Folgeticket-
   Empfehlung an den Orc); Eskalations-Schwelle (>=2 Belege) beachten.
8. **Report:** Delta-Basis, Funde je Datei:Zeile + Klasse, Verdict,
   Nebenbefunde, Evidenzpfad — TaskResult an den Orc (Orc = SPOC).

## Kernprinzipien

- Verfahrens-Disziplin statt Fach-Duplikat: Dieser Skill sagt *wie* geprueft
  wird; *was* fachlich gilt, steht in Assignment + Quellen.
- Ohne Beleg kein Befund: jeder Fund ist Datei:Zeile-verankert; ohne Beleg
  = Beobachtung/Informational, kein Finding.
- Gelebte Referenz-Praxis: adaptiert aus den OWS Delta-Review-Ketten
  (qs-security / qs-code-reviewer / qs-persona); Budget-/Evidenz-Checks im
  Review — OWS GCR-2026-12-14-093-Umfeld (adaptiert).

## Quellen (verbindlich)

Projekt-Wiki (`<vault>/wiki/` — entsprechende Pattern-Dateien, falls im
Projekt vorhanden):
- `patterns/finding-matrix-testassignment.md` (Finding→Test-Anker-Matrix)
- `patterns/contract-test-ehrlichkeit.md`
- `patterns/markdown-tabellen-pipe-scan.md` (Tabellen-Delta-Scan)
- `research/badge-staleness-verified-at.md`

Regeln:
- `agent-system/skill-policy.md` (Skill-Regime), OWS
  GCR-2026-12-14-093-Umfeld (adaptiert; Evidenzpfad),
  `agent-system/self-improvement-policy.md`
  (Beleg-Schwelle fuer Governance-Kandidaten)
