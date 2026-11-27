# Security-Analyse — Template

## Zweck

Kompakte Security-/Privacy-Analyse für Architektur-Optionen und ADRs. Die Analyse ist risikobasiert, belegt und unterscheidet zwischen bestehendem Risiko und neuem Risiko durch die Option.

## Bedrohungs-/Risiko-Sicht

| ID | Risiko | Bestand/Neu | Eintritt | Auswirkung | Mitigation | Restrisiko |
|---|---|---|---|---|---|---|
| R-1 | <Risiko> | <bestand/neu/verschärft> | <Wahrscheinlichkeit> | <Impact> | <Maßnahme> | <Bewertung> |

## Pflicht-Prüfpunkte

- [ ] AuthN/AuthZ betroffen?
- [ ] Secrets/Credentials betroffen?
- [ ] Personenbezogene Daten betroffen?
- [ ] Neue externe Angriffsfläche oder neue Abhängigkeit?
- [ ] Logging/Monitoring/Auditierbarkeit verändert?
- [ ] Backup-/Restore-/Rollback-Pfad verändert?
- [ ] Lieferkette/Updates/Version-Pinning betroffen?

## Ergebnis

- **Urteil:** `keine zusätzlichen Blocker` / `Findings` / `Blocker`
- **Pflicht-Findings:** <liste oder none>
- **Empfehlungen:** <liste oder none>
- **Offene Fragen an Mensch/Security:** <liste oder none>

## Belege

Quellen, Repo-Pfade und externe Referenzen mit Abrufdatum angeben. Unbelegte Annahmen als `Assumption` markieren.
