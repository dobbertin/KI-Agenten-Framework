# Sicherheitsanalyse-Template (ADR-Recherche)

## Zweck

Standardisierte Risiko-Identifikation pro ADR. Identifiziert neue Risiken, prüft Verschärfung zentraler Ausfall-/Sicherheitsrisiken und dokumentiert die Angriffsflächen-Checkliste.

## Risiko-Tabelle

|| # | Risiko | Wahrscheinlichkeit | Auswirkung | Priorität | Mitigation |
|---|---|---|---|---|---|
|| S-XX | [Risiko-Beschreibung] | Niedrig/Mittel/Hoch | Niedrig/Mittel/Hoch/Kritisch | P1-P4 | [Konkrete Mitigation-Maßnahme] |

**Prioritäts-Skala**:
- **P1** = Kritisch — sofort adressieren, blockierend für Produktion
- **P2** = Hoch — vor Implementierung adressieren
- **P3** = Mittel — in Dev-Phase adressieren
- **P4** = Niedrig — dokumentieren, später adressieren

## Zentrale-Risiko-Verschärfungs-Prüfung

Pro ADR prüfen: Verschärft dieser ADR ein zentrales Ausfall- oder Sicherheitsrisiko (z.B. neue Abhängigkeit von einer Single-Point-of-Failure-Komponente wie zentralem IdP, Datenbank, Netzwerk-Gateway)?

- [ ] Neue Abhängigkeit von zentraler Komponente? (z.B. Login via zentralem IdP)
- [ ] Neue Komponente, deren Ausfall User aussperrt oder Betrieb stoppt?
- [ ] Bestehende Mitigationen ausreichend? (Fallbacks, lokale Notfall-Zugänge, Monitoring)
- [ ] Neue Mitigation erforderlich? (welche?)

**Ergebnis**:
- Zentrales Risiko verschärft: ja/nein
- Neue Mitigation: [Beschreibung oder "keine"]
- Architektur-Doku-Update nötig: ja/nein (welcher Abschnitt)

## Neue Angriffsflächen-Checkliste

Pro neue Komponente/Feature prüfen:

- [ ] **Persistence-Vektor** — kann Angreifer Backdoor hinterlassen?
- [ ] **Brute-Force-Angriffsfläche** — neue Login-Screens, Ports?
- [ ] **Session/Credential-Diebstahl** — wo liegen Credentials/Session-Daten?
- [ ] **Kontamination** — Datenleck zwischen Usern/Sessions?
- [ ] **Komponenten-Kompromittierung** — was passiert bei Ausfall/Kompromittierung?
- [ ] **Container-/Sandbox-Escape** — interaktive Komponente mit höherem Risiko?
- [ ] **DSGVO-Relevanz** — personenbezogene Daten in neuer Komponente?
- [ ] **Man-in-the-Middle** — neue Proxy/Gateway-Komponente?
- [ ] **Credential-Exposition in Workflows** — Credentials in Logs/Storage?
- [ ] **Key/Keytab-Diebstahl** — neue kryptographische Keys?

## Security-Bedingungen (verbindlich)

Bedingungen, die vor Freigabe/Implementierung erfüllt sein müssen (aus Security-Review):

|| ID | Bedingung | Wann | Freigabe |
|---|---|---|---|
|| B-XX-1 | [Bedingung] | vor Implementierung / in Dev-Phase / vor produktiv | Mensch / Security Agent |

## Beispiel (generisch)

Neue Risiken durch eine zusätzliche Web-UI-Komponente:
- S-01: Session-Cookie-Diebstahl über neue Browser-Oberfläche (P2)
- S-02: Brute-Force auf neuen Login-Endpoint (P2)
- S-03: DSGVO — User-Uploads in neuem Volume (P2)

Zentrale-Risiko-Verschärfung: nein — keine neue Abhängigkeit von zentraler Komponente.

## Hinweise

- Security-Review separat einholen — dieses Template strukturiert die Analyse, ersetzt aber nicht den Security Agent
- Zentrale-Risiko-Verschärfung immer prüfen — zentrale Komponenten (z.B. IdP, Datenbank) sind kritisch
- Bedingungen als verbindlich markieren — nicht als "Empfehlung"
