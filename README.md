# Kalintu Theme

Kalintu is a Rust-oriented Ubuntu desktop experience for Kali Linux running
GNOME. It recreates the visual appearance and desktop behavior of Ubuntu while
keeping Kali Linux fully intact.

The project integrates Yaru GTK and GNOME Shell themes, Ubuntu typography,
Ptyxis terminal profiles, Ubuntu-style wallpapers, a custom Kalintu icon theme,
dock integration, structured diagnostics, and controlled GNOME configuration
changes.

The Rust core provides deterministic theme planning, stable error codes,
AI-readable JSON diagnostics, and a safe orchestration layer. Desktop-specific
GNOME and portal integrations remain isolated in dedicated component folders
where native bindings are currently required.

Key principles:

- Rust-first architecture
- Safe and reversible desktop changes
- Deterministic diagnostics for humans and AI agents
- Explicit backups and rollback support
- No Ubuntu repositories on Kali
- No automatic reboot
- No changes to security-critical system components

Kalintu is an experimental, transparent, and maintainable bridge between the
Kali operating system and the Ubuntu desktop experience.

Je zwei mitgelieferte Light- und Dark-Wallpaper rotieren im jeweiligen Modus
alle zehn Minuten. Ein schlanker systemd-Benutzertimer setzt dazu echte
PNG-URIs; GNOME übernimmt die sichtbare Überblendung. Es läuft kein dauerhaftes
zusätzliches Hintergrundprogramm.

> Status: Release-Vorbereitung. Vor dem ersten öffentlichen Release muss die
> Installation noch auf einer frischen Kali-GNOME-Installation getestet werden.

Die Rust-Komponenten sind vorbereitet und werden mit Cargo geprüft. Der
Rust-Orchestrator kann Theme-Pläne erzeugen und den vorhandenen, transaktionalen
Desktop-Adapter aufrufen. Die tatsächliche GNOME-Aktivierung muss in einer
laufenden Benutzer-Sitzung erfolgen.

## Schnellstart

Der erste Lauf zeigt ausschließlich die geplanten Änderungen:

```bash
git clone https://github.com/OWNER/kalintu-theme.git
cd kalintu-theme
./install.sh
```

Erst `--apply` installiert Pakete und wendet das Profil an:

```bash
./install.sh --apply
```

Danach stehen folgende Befehle zur Verfügung:

```bash
theme status
theme dark
theme light
theme device
theme toggle
theme rollback
```

## Rust-Entwicklung

Rust-Komponenten liegen im Cargo-Workspace. Die erste Crate
`kalintu-diagnostics` liefert deterministische, KI-lesbare Fehlerdiagnosen
ohne externe Abhängigkeiten:

```bash
cargo fmt --check
cargo check --all-targets --all-features
cargo test --all-features
cargo clippy --all-targets --all-features -- -D warnings
cargo run -p kalintu-diagnostics -- --json
```

Die Architektur und das Diagnoseformat sind in [`docs/RUST.md`](docs/RUST.md)
beschrieben.

Ein ungeprüftes `curl | bash` wird nicht empfohlen. Für Releases ist ein
kleiner, versionsgebundener Bootstrapper mit SHA-256-Prüfung vorgesehen.

## Wallpaper-Assets

Die vier Quelldateien liegen unter `assets/wallpapers/`. Der Benutzertimer wird
bei der Installation oder beim ersten Moduswechsel eingerichtet und wählt
deterministisch alle zehn Minuten das nächste Bildpaar.

## Sicherheitsmodell

- APT-Pakete kommen ausschließlich aus den konfigurierten Kali-Quellen.
- Vor jeder Paketinstallation läuft eine APT-Simulation.
- Benutzeränderungen werden mit restriktiven Rechten gesichert.
- Rollback stellt nur Werte wieder her, die noch dem Projektwert entsprechen.
- Netzwerk, PAM, sudoers, FIDO, Bootloader und Verschlüsselung werden nicht
  konfiguriert.
- Ein Neustart wird nie automatisch ausgelöst.

Architektur, Entwicklungsablauf und Release-Kriterien stehen unter
[`docs/`](docs/).

## Lizenz und Referenzmaterial

Der Projektcode steht unter der MIT-Lizenz. Fremde Marken, Schriften, Themes,
Bildschirmfotos und Hintergrundbilder behalten ihre jeweilige Lizenz. Große
oder nicht redistribuierbare Referenzdateien gehören nicht in Release-Archive.

