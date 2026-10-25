# Options-Vergleichs-Template (ADR-Recherche)

## Zweck

Standardisierte Vergleichstabelle für ADR-Options-Vergleiche. Pro Thema eine Tabelle, pro Option eine Zeile.

## Vergleichstabelle

|| Kriterium | Option A | Option B | Option C | Option D |
|---|---|---|---|---|
|| **Name** | | | | |
|| **Funktionsweise** | | | | |
|| **Quellen** (offizielle Doku, Repos) | | | | |
|| **Vorteile** | | | | |
|| **Nachteile** | | | | |
|| **Ressourcen-Bedarf** (RAM, CPU, Ports) | | | | |
|| **Security-Impact** (neue Angriffsfläche? Verschärfung zentraler Risiken?) | | | | |
|| **Komplexität** (Setup, Wartung, Dependencies) | | | | |
|| **MFA-Support** | | | | |
|| **Offline-Fähigkeit** | | | | |
|| **Zielgruppen-Eignung** (z.B. KMU 10-50 User) | | | | |
|| **ADR-Konsistenz** (Konflikt mit bestehenden ADRs?) | | | | |
|| **Empfehlung** (Primär / Fallback / Verworfen) | | | | |

## Empfehlungs-Sektion

**Empfohlen: Option [X] — [Name]**

Begründung:
1. [Kern-Argument 1]
2. [Kern-Argument 2]
3. [Kern-Argument 3]

**Fallback-Strategie**: Sollte Option [X] nicht produktionsreif sein → Option [Y], weil [Begründung].

**Explizit verworfen**: Option [Z], weil [Begründung].

## Beispiel (generisch)

Vergleich von 3 Reverse-Proxy-Optionen:
- Option A: Caddy (EMPFOHLEN) — automatisches TLS, einfache Konfiguration
- Option B: Traefik (Fallback) — Container-Nähe, aber komplexere Regeln
- Option C: nginx (verworfen) — manuelle TLS-Verwaltung, höherer Betriebsaufwand

## Hinweise

- Pro Option min. 2 unabhängige Quellen (siehe SKILL.md Web-Search-Strategien)
- Security-Impact: neue Komponente? neue Angriffsfläche? Verschärfung zentraler Ausfall-/Sicherheitsrisiken?
- ADR-Konsistenz: Konflikt mit bestehenden ADRs? Update nötig?
- Empfehlung immer mit Fallback — keine Option ohne Ausweichpfad
