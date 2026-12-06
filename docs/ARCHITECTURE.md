# Architektur

## Verzeichnisrollen

| Pfad | Aufgabe |
|---|---|
| `install.sh` | Vorprüfung, APT-Simulation, Nutzdateninstallation und Anwendung |
| `uninstall.sh` | Rollback und kontrolliertes Entfernen installierter Nutzdaten |
| `kalintu-theme` | Benutzeroberfläche für Modus, Status und Rollback |
| `scripts/` | Component-oriented, individually testable integration steps; see [`scripts/README.md`](../scripts/README.md) |
| `references/` | dokumentierte visuelle Quellen; nicht automatisch vertrauenswürdig |
| `docs/` | Architektur, Sicherheit, Entwicklung und Veröffentlichung |
| `tests/` | statische und nicht schreibende Regressionstests |
| `backups/` | nur lokaler Zustand; nie Bestandteil eines Git-Releases |
| `docs/THEME-MODEL.md` | verbindliches GTK-/Shell-/Icon-Theme-Modell |

## Installationsorte

- Programmdateien: `${XDG_DATA_HOME:-$HOME/.local/share}/kalintu-theme`
- Einstiegspunkt: `${XDG_BIN_HOME:-$HOME/.local/bin}/kalintu-theme`
- Sicherungen: `${XDG_STATE_HOME:-$HOME/.local/state}/kalintu-theme/backups`

Der Quellbaum ist damit nach der Installation nicht mehr erforderlich.
Systempakete werden getrennt über APT installiert. Desktopwerte werden als
angemeldeter Benutzer geschrieben, niemals als root.

Der Moduswechsel setzt Ptyxis `interface-style` und GNOME Terminal
`theme-variant`. Im Standardprofil von GNOME Terminal werden zusätzlich Palette,
Hintergrundfarbe und Vordergrundfarbe umgeschaltet. Light verwendet die
mitgelieferte Ubuntu-Palette mit Bordeaux-Hintergrund; Dark verwendet `Vs Code`.
Ptyxis erhält dieselbe Auswahl direkt über sein Profil.

Light und Dark sind bei GTK getrennte Theme-Namen (`Yaru` und `Yaru-dark`). Das
Icon-Theme bleibt in beiden Modi `Kalintu`; fehlende Icons werden über
`assets/icons/Kalintu/index.theme` von Yaru geerbt. Siehe
[THEME-MODEL.md](THEME-MODEL.md).

Codex wird bei der Installation einmalig auf den dokumentierten
`appearanceTheme`-Wert `system` gesetzt. Vor einem vorhandenen expliziten Wert
wird die SQLite-Zustandsdatenbank konsistent gesichert. Danach reagiert Codex
selbst auf GNOMEs Light-/Dark-Signal; pro Moduswechsel ist kein Datenbankzugriff
mehr nötig.

Der Dock-Starter soll Ptyxis mit `theme toggle` öffnen. Diese Integration ist
noch nicht als funktionsfähig abgenommen; aktueller Befund und Diagnoseplan
stehen in [HANDOFF.md](../HANDOFF.md).

## Transaktionsgrenzen

Jeder Konfigurationsschritt besitzt Prüfung, Anwendung und Rollback-Vorschau.
Sicherungen enthalten Prüfsummen. Beim Rollback wird ein Wert nur verändert,
wenn sein aktueller Stand noch dem von Kalintu gesetzten Wert entspricht.
Dadurch werden spätere Benutzeränderungen nicht überschrieben.

