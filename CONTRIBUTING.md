# CONTRIBUTING.md — KI-Agenten-Framework

Danke für Dein Interesse am Framework. Dieses Dokument regelt, wie
Beiträge (Issues, Pull Requests) lizenziert und eingereicht werden.

## Contributor Rights (DCO)

Das Framework steht unter **AGPL-3.0** und wird zusätzlich kommerziell
lizenziert (Dual Licensing, siehe `COMMERCIAL-LICENSE.md`). Damit
Beiträge in **beiden** Welten nutzbar sind, gilt:

**Jeder Beitrag muss einen DCO-Sign-off tragen** — eine
`Signed-off-by:`-Zeile am Ende jeder Commit-Nachricht:

```
Signed-off-by: Vorname Nachname <email@example.com>
```

Setzen mit `git commit -s` (automatisch) oder manuell. Der Sign-off
zertifiziert, dass Du das Recht hast, den Beitrag einzureichen, und dass
er unter AGPL-3.0 **und** der kommerziellen Lizenz nutzbar ist
(Developer Certificate of Origin, siehe
[developercertificate.org](https://developercertificate.org)).

Web-Commits über die GitHub-Oberfläche sind über die Repository-Einstellung
„Require sign-off on web-based commits" abgedeckt.

> Hinweis: DCO ist der bewusst schlanke Mechanismus für dieses Projekt.
> Ein vollständiges CLA-Verfahren kann später eingeführt werden, falls das
> Beitragsaufkommen es rechtfertigt.

## Was Du einreichen kannst

- **Issues** — Bugs, Fragen, Verbesserungsvorschläge (gerne auch ohne
  Code)
- **Pull Requests** — Bugfixes, Doku, kleine Verbesserungen
- **Governance Change Requests** — Änderungen an Policies/AGENTS.md
  laufen im Framework über `agent-system/governance-change-requests/`
  (GCR-Prozess); externe Vorschläge gern als Issue oder Entwurf-PR

## Vor dem PR

- `bash scripts/agent-system/secret-scan.sh` lokal laufen lassen —
  **keine Tokens, Keys, Passwörter oder internen Pfade** in Dateien,
  die versioniert werden (Mailbox-Nachrichten inklusive)
- `bash scripts/agent-system/sync-profiles.sh --check` — Profil-Mirrors
  müssen synchron bleiben (`.agents/` ↔ `.devin/` byte-identisch,
  `.zcode/` fachlich synchron)
- `bash scripts/agent-system/lint-agent-system.sh` — Mechanik-Lint
- Framework-Validator (Windows): `pwsh scripts/validate-framework.ps1`

Die CI-Checks (`framework-checks`) laufen automatisch auf jedem PR.

## Code-Stil

- Deutsch als Standardsprache für Dokumentation und Agenten-Regeln
- Kompakt, keine Monster-Dateien — Detailregeln in `agent-system/`
- Keine Änderungen an `agent-system/agents/*/inbox|outbox|archive/` —
  das ist Mailbox-Laufzeit, keine Content-Quelle

## Lizenz-Entscheidung

Mit dem DCO-Sign-off stimmst Du zu, dass Dein Beitrag unter AGPL-3.0
**und** unter der kommerziellen Lizenz des Frameworks nutzbar ist —
du behältst Dein Copyright, räumst dem Projekt aber die duale
Nutzbarkeit ein. Vollständiger Wortlaut der Rechte-Klausel: `LICENSE`
(Kopfbereich) + `COMMERCIAL-LICENSE.md`.
