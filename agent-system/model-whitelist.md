# Model Whitelist

## Zweck

Verbindliche Liste der für Agenten (inkl. Subagent-Profile) freigegebenen Modelle — **je Harness geführt** (Pins sind plattform-spezifisch, kein Cross-Harness-Übertrag; GCR-2026-12-21-010, adaptiert aus OWS GCR-2026-12-02-082).

Regime (Mensch-Entscheid 2026-10-25):

- **Default-Start:** Jeder Agent wird mit dem Default-Modell gestartet.
- **Auswahlprinzip:** Bei der Modellauswahl ist immer **Kosteneffizenz** zu berücksichtigen (Mensch-Anweisung 2026-10-25).
- **Whitelist:** Der Orchestrator darf Modell-Vorschläge machen — **mit Begründung** (warum dieses Modell für die Rolle/Aufgabe passt: Kostenklasse, Fähigkeiten, Kontextbedarf). Der Mensch entscheidet, welche Modelle auf die Whitelist kommen.
- **Freigabe-Fluss:** Nach menschlicher Freigabe trägt der Orchestrator das Modell in die Whitelist ein und darf es ab dann für Profile/Spawns nutzen.
- **Anpassung:** Ein Agent darf nur mit einem Whitelist-Modell oder dem Default gestartet werden. Jede Modell-Änderung am laufenden Profil erfordert menschliche Freigabe.
- **Messbarkeit:** Der PoC braucht belastbare Kostenmessung (M-4c) — ohne `model:`-Pin ist das laufende Subagent-Modell in Devin nicht anzeigbar (dokumentierte Limitation).

## ZCode-Harness: Einheitsmodell-Regime (GCR-2026-12-02-082, adaptiert)

Alle ZCode-Profile tragen den verbindlichen Modell-Pin (konto-qualifizierte ID, umgebungsspezifisch — bei Onboarding/Install je Ziel-Konto substituieren):

- `model: account:zai-individual-coding-plan/GLM-5.3-Flash` + feste Stufe `thoughtLevel: high` (nicht `max`)
- Gilt automatisch für künftige neue ZCode-Profile und Onboardings — kein separater Whitelist-Akt je Profil
- Devin-Pins (z. B. `swe-2`) sind **Devin-spezifisch** und werden nicht in ZCode-Profile übertragen; umgekehrt gilt der ZCode-Pin nicht für Devin-Profile
- SSOT dieser Datei; Drift-Check: `scripts/agent-system/sync-profiles.sh --check` prüft den Einheits-Pin über alle `.zcode/agents/`-Profile

## Default-Modell

| Rolle | Modell | Status |
|---|---|---|
| Framework-Default (Mensch-Entscheid 2026-10-25) | **SWE-2 High** | aktiv — aktuell kostenlos, Hauptmodell des Menschen |

Hinweis: Custom Subagents ohne `model:`-Pin laufen auf dem router-gewählten Default-Subagent-Modell (nicht zwingend SWE-2 High). Soll ein Profil gezielt SWE-2 High nutzen, braucht es einen Whitelist-Eintrag + `model:`-Pin.

## Freigegebene Modelle (Whitelist)

| Modell | Freigegeben von | Datum | Zweck | Status |
|---|---|---|---|---|
| `swe-2` (SWE-2 High) | Mensch | 2026-10-25 | `model:`-Pin für kiaf-explore — Determinismus statt Router-Varianz + belastbare Kostenmessung (M-4c); Hauptmodell, aktuell kostenlos | aktiv |

## Vorgeschlagene Modelle

| Modell | Vorschlag von | Begründung | Entscheid |
|---|---|---|---|
| `swe-1-6-fast` | Orchestrator | Devin-dokumentierter Default; günstige Research-Klasse; Pin für belastbare Kostenmessung | **rejected 2026-10-25** — SWE-2 High ist aktuell kostenlos und Hauptmodell |

## Änderungshistorie

- 2026-10-25: Datei angelegt (Mensch-Anweisung: Whitelist-Regime + Kosteneffizenz-Prinzip); Default = SWE-2 High
- 2026-10-25: `swe-2` freigegeben (Mensch-Entscheid: Pin gewünscht); `model: swe-2` in kiaf-explore-Profil gesetzt (`.agents/` + `.devin/` Kopie). Hinweis: `swe-2` = Familien-Short-Name, löst auf aktuelles SWE-2 auf; "High" = Reasoning-Level, nicht pinnbar via `model:`.
