# scripts/agent-system — Mechanik-Skript-Baukasten

Mechanische Rahmenaufgaben des KI-Agenten-Frameworks als Skripte statt Handarbeit. Läuft in der Standard-Shell (Git Bash) ohne Zusatz-Setup. Alle Skripte sind read-only oder rein append-mechanisch — sie treffen keine fachlichen Entscheide.

**Grundsatz: Skripte ersetzen nur Mechanik — Regeln und Entscheide bleiben in den Policies.**

| Skript | Zweck | Regel-SSOT |
|---|---|---|
| `new-message-id.sh` | Message-ID aus echter Systemzeit + Typ/Quelle/Ziel/Topic — Message-IDs nur über dieses Skript | `agent-system/agent-communication-policy.md` §Message Types + §Message File Naming |
| `append-decision.sh` | Anhängen an das Kontroll-Log (aktive Monatsdatei `agent-system/decision-log/<YYYY-MM>.md`), Format-Schutz (exakt ein `\|`, Verweigerung bei unbekannter Struktur) | `agent-system/decision-log.md` §Ablage + §Konventionen |
| `rotate-session-status.sh` | Hot-State-Rotation der Orchestrator-session-status (Trigger 15.000 B / 1.200 Z. / Monats-Turnus via `--force`) | `agent-system/session-continuity-policy.md` §Status-Rotation |
| `lint-agent-system.sh` | Prüft Mailbox-Dateinamen/Typ-Token, decision-log-Zeilenanfänge, Zeichen-Budgets (Bytes + Zeilenlängen), tote `.devin`-Pfad-Verweise, GCR-Status-Formate | `agent-system/instruction-budget-policy.md` §Limits + `agent-system/agent-communication-policy.md` §Message Types |
| `sync-profiles.sh` | 3-Wege-Profil-Drift-Check (`.agents` ↔ `.devin` byte-identisch; `.zcode` Profil-Satz + Einheits-Pin) + Spiegel-Modus `--copy-agents-to-devin` | `agent-system/subagent-orchestration-policy.md` §Profil-Ablage: Kanonik und Mirror |

Grundsätze:

- Skripte ersetzen nur Mechanik — Regeln und Entscheide bleiben in den Policies. Bei Konflikt gilt die Policy, nicht das Skript.
- Jedes Skript verweigert bei unbekannter Struktur statt zu raten (Exit 2).
- Overlimit-Bestand (Zeichen-Budgets) meldet der Lint als Warnung mit Ist-Wert (`instruction-budget-policy.md` §Bestands-Toleranz); `--strict` stuft Abweichungen als Fehler — Mechanismus für Neue-Datei-Checks.
- Test/Ausführung durch die Ersteller-Rolle folgt der exec-Whitelist (`agent-system/subagent-orchestration-policy.md`): die Skripte sind lokale read-only-/append-Mechanik.
