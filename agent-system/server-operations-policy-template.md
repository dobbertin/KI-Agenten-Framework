# Server Operations Policy — <Projekt-Name> (Vorlage)

<!--
VERWENDUNG: Diese Vorlage wird beim Onboarding eines Projekts mit Server-/
Deploy-Phase als `agent-system/server-operations-policy.md` instanziiert und
projektspezifisch befüllt. Regel: Betriebsregeln destillieren statt fremde
Struktur zu referenzieren — die Policy steht allein, verweist nicht auf
fremde Doku als Ersatz für eigene Regeln. Schlanke Struktur halten; bei
Wachstum Auslagerung in Runbooks/`docs/` prüfen (instruction-budget-policy).
-->

## Zweck

Diese Policy definiert die Betriebsregeln für Server-/Live-Systeme des
Projekts: Arbeitsmodell, Sicherheitsregeln, Topologie-Referenz, delegierter
Live-Betrieb (Ops-Klassen) und Audit-Pflichten. Sie ist die Single Source
für Betriebs-Entscheidungen — Runbooks führen aus, die Policy entscheidet.

## Arbeitsmodell

Immer: PLAN → EXECUTE → VERIFY → REFLECT.

- **PLAN**: Subsystem + Blast-Radius identifizieren; repo-only vs.
  Live-Eingriff festhalten.
- **EXECUTE**: kleinstes Change-Set; Ziel-Zustand zuerst im Repo modellieren
  (Compose/Scripts/Doku), dann deployen — nicht umgekehrt.
- **VERIFY**: kleinste verlässliche Prüfung zuerst (service-local vor
  global); teilverifizierte Ergebnisse als solche dokumentieren.
- **REFLECT**: Änderungen + Restrisiko zusammenfassen; operativ relevante
  Änderungen in Doku/Handoff zurückspiegeln.

## Sicherheitsregeln

<!--
Projektspezifisch befüllen. Typische Inhalte:
- Was Agenten autonom dürfen vs. was Mensch-Freigabe braucht
- Expositions-Regeln (was ist public, was LAN-only)
- Secret-Handling-Grundsatz (siehe Write-only-Secret-Regime unten)
- Härtungs-Baseline-Priorität (service-erhaltend vor invasiv)
-->

- Repo-interne Edits autonom; produktive Veränderungen nur mit Freigabe.
- <Expositions-Regel eintragen — z.B. "Service X bleibt LAN-only, keine
  öffentliche Route ohne explizite Freigabe">
- <weitere projektspezifische Sicherheitsregeln>

## Security-Baseline für Reviews

<!--
Prinzip: die Baseline-Checkliste lebt EINMAL hier — Reviews referenzieren
sie statt eigene Checklisten zu erfinden. Review-Trigger ist artefakt-
basiert (neue/geänderte Compose-Datei, neuer Service, geänderte
Exposition), nicht agentenbasiert.
-->

Bei neuen/geänderten Deploy-Artefakten (Compose, Dockerfile, Exposition,
Netzwerk) ist ein Baseline-Review gegen diese Checkliste Pflicht:

- <Checklisten-Items eintragen — Beispiel-Muster: isoliertes Netzwerk,
  keine `:latest`-Tags, Restart-Policy, Healthcheck, keine Secrets im
  Image/Repo, minimale Capabilities, read-only wo möglich>

**Deferral-Modell**: Nicht sofort behebbare Findings werden als
Register-Eintrag mit eigener ID (z.B. `SEC-NN`) geführt — Owner, Begründung,
Zieltermin. Keine stillen Rückstände.

## Server-Topologie

|| System | Zweck | Zugriff | Exposition |
||---|---|---|---|
|| <Host-1> | <Rolle> | <SSH-Alias/Methode> | <public / LAN-only> |
|| <Host-2> | <Rolle> | <SSH-Alias/Methode> | <public / LAN-only> |

## Delegierter Live-Betrieb (Ops-Klassen)

<!--
Prinzip: bounded Delegation. Die Entscheidung "ausführen ja/nein" bleibt
beim Menschen — delegiert wird nur die Ausführung freigegebener Kommandos
je Ticket. Jede Klasse = erschöpfende Kommando-Whitelist; alles außerhalb
ist nicht delegiert → Task blocked. "+"-Profile sind erweiterte Profile
derselben Klasse mit zusätzlichen bounded-Öffnungen — jede Öffnung nur
per eigener Freigabe (GCR).
-->

### Klasse A — <Host> Deploy/Test (delegierbar an DevOps)

- Whitelist: <erschöpfende Kommando-Liste — Deploy-Skripte, lesende
  Status-/Log-/Inspect-Kommandos, Health-Checks>
- Vorbedingung je Task: TaskAssignment trägt explizites Feld
  `Live-Ops-Freigabe: Klasse <X>` — die Ticket-Freigabe des Menschen ist
  die Ausführungs-Freigabe. Pro Ticket, nicht als Blanko-Erlaubnis.
- Option: lesende Whitelist-Kommandos für alle Agenten mit Ticket-Scope
  freigeben; schreibende bleiben DevOps-exklusiv.

### Klasse B — <Host> Bounded-Fix (Teil von A)

- Bei Fehlschlag: Eingriff nur innerhalb der Whitelist (Restart, erneuter
  Deploy-Lauf bei Idempotenz, Log-/Config-Analyse). Alles außerhalb →
  `blocked`, Mensch entscheidet.

### Klasse A+/C+ — Autonom-Profile (erweitern die Basisklasse)

- Jede `+`-Öffnung einzeln bounded und in Vollform notiert; erst nach
  eigener Freigabe aktiv. Beispiele für typische `+`-Öffnungen:
  bounded Secret-Generierung (Write-only), gebundene Einzel-Fixes,
  deklarierte Unit-/Config-Änderungen.

### Mensch-Post-Checkliste

- UI-native, nicht automatisierbare Schritte (z.B. Admin-Credential,
  2FA, Browser-Checks) als verbindliche Post-Checkliste im TaskResult —
  kein Deploy-Gate, aber Pflicht-Folgearbeit mit Owner + Frist bei
  Security-Bezug.

### Transiente Helper-Artefakte (tmp-Helper-Regime)

- Transiente Helper-Dateien für Live-Ops-Tasks liegen nur unter `<tmp>/<task-id>-*` und tragen die Task-ID im Namen.
- Helper-Artefakte werden nach dem Task beidseitig entfernt: im Projekt-/Repo-Kontext und im Ziel-/Host-Kontext, soweit der Ticket-Scope das erlaubt.
- Helper enthalten keine Secrets und werden nicht als dauerhafte Betriebsartefakte verwendet; dauerhafte Änderungen gehören ins Repo.
- Das TaskResult führt einen Pflicht-Block `Helper-Artefakte`: Pfad, Zweck, Entfernt ja/nein. Nicht entfernte Helper sind ein Befund.

### Nicht delegiert (Negativliste — gilt auch für `+`-Profile)

- Secrets lesen/anzeigen (Write-only-Generierung ausgenommen;
  Existenz-/Rechte-Checks ohne Inhalt sind erlaubt)
- Firewall-/DNS-/Expositions-Änderungen außerhalb freigegebener Artefakte
- destruktive Aktionen (Volume-Löschungen, DB-Drops, Prune, Reboot)
- <projektspezifische Ergänzungen — Bestands-Ressourcen, fremde Hosts,
  Custody-Trennung zwischen Repos/Hosts>

### Audit- und Evidenz-Pflicht

- TaskResult listet **jedes** Remote-Kommando + gekürzten Output
  (Secret-Filter-Pflicht vor dem Schreiben).
- `+`-Profil-Tickets führen zusätzlich: Pre-/Post-Inventar-Nachweis und
  Registrierung agent-generierter Credentials im Credential-Register.
- Preflight-Checkliste des Projekts ergänzen: „Live-Ops geplant? →
  Ops-Klasse + `Live-Ops-Freigabe`-Ticket-Feld prüfen, Whitelist einhalten".
- **Paritäts-Pflicht vor Deploy-artigen Applies** (GCR-2026-12-14-088,
  adaptiert): vor jedem Apply/Deploy-Ticket die Hash-Parität der
  betroffenen Host-Artefakte gegen den Repo-Stand verifizieren
  (z. B. SHA256-Tabelle ins Kommando-Log); Drift → Vorab-Healing statt
  sichtbarem Apply-Fail.
- **Evidenz-Ablage-Prinzip** (GCR-2026-12-14-090, adaptiert): Evidenz-
  Artefakte (Screenshots, Logs, Hash-Listen) liegen nie in
  Runner-/Tool-eigenen Output-Verzeichnissen, die je Lauf geleert werden
  (z. B. `test-results/`) — deklariertes Evidenzverzeichnis nutzen.

### Testobjekt-Sonderrechte und Freigabe-Token (GCR-2026-12-01-079 + GCR-2026-12-14-091, adaptiert)

- Sonderrechte an Testobjekten (CRUD, Residue-Cleanup, temporäre
  Test-Mitgliedschaften) sind keine Blanko-Whitelist-Erweiterung — sie
  werden je Ticket als **maschinenprüfbares Freigabe-Token** im
  `Live-Ops-Freigabe`-Feld deklariert: `key: allowed(<scope>)`.
- Temporäre Test-Mitgliedschaften an Gates nur in der
  **geringst-privilegierten** Gruppe, mit deklarierter Absicht
  (`purpose=gate-probe`) und **Rückbau im selben Ticket**; Residuum
  wird im TaskResult nachgewiesen.
- Tokens gelten nur innerhalb des benannten Scopes — ein Scope-Überschritt
  ist ein Freigabe-Verstoß, kein Interpretationsspielraum.

## Entfernen/Ändern von Services — Layer-Check

Bei Entfernung/Umbau eines Services **alle** Schichten prüfen: Compose,
Reverse-Proxy-Config, Deploy-/Health-Skripte, Tests, Runbooks/Doku,
Init-/Config-Dateien, Daten-Volumes — nicht nur die offensichtliche Stelle.
Nach späten Änderungen vor dem Commit Doku auf veraltete Verweise
auditieren.

## Abschlussregel

Produktive Systeme werden nicht ohne Freigabe verändert. Das Repo führt
den Server — nie der Server das Repo.
