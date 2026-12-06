# Rust-Entwicklung

Die Rust-Grundlage besteht aus einem Cargo-Workspace und der Crate
`kalintu-diagnostics`. Sie ist absichtlich ohne externe Abhängigkeiten
implementiert, damit die erste Prüfung offline möglich ist.

## Lokale Prüfung

```bash
cargo fmt --check
cargo check --all-targets --all-features
cargo test --all-features
cargo clippy --all-targets --all-features -- -D warnings
```

Das CLI-Testprogramm liefert mit `--json` eine deterministische Diagnose und
mit Exit-Code `2` einen kontrollierten Fehler:

```bash
cargo run -p kalintu-diagnostics -- --json
```

Die Diagnosefelder sind stabil zu halten. Neue Fehlercodes werden in der
Dokumentation und in Tests ergänzt. Reparaturvorschläge werden nur ausgegeben;
automatische Änderungen am System sind ausdrücklich nicht Teil der Crate.

Die erste Theme-Funktion ist als reiner `ThemePlan` umgesetzt. Sie berechnet
alle Zielwerte für `dark` oder `light`, verändert aber noch keine GNOME-
Einstellungen. Dadurch können Moduslogik und spätere Systemadapter getrennt
getestet werden:

```bash
cargo run -p kalintu-diagnostics -- dark --json
cargo run -p kalintu-diagnostics -- light --json
```

Ein echter Moduswechsel kann aus dem Projektverzeichnis über den Rust-
Orchestrator gestartet werden:

```bash
cargo run -p kalintu-diagnostics -- apply dark
cargo run -p kalintu-diagnostics -- apply light
```

Der Orchestrator berechnet weiterhin den Rust-Plan, delegiert die vorhandene
Transaktions- und Rollback-Logik aber an `scripts/desktop/theme-mode.sh`. Dadurch
bleibt die bewährte Sicherung erhalten, während der öffentliche Einstiegspunkt
bereits Rust verwendet. Erst nach bestandener manueller Desktop-Prüfung soll
die Shell-Implementierung schrittweise durch native Rust-Systemadapter ersetzt
werden.

Öffentliche Rust-APIs verwenden englische Rustdoc-Kommentare. Typen und
Funktionen folgen der Rust-Namenskonvention (`UpperCamelCase` für Typen,
`snake_case` für Funktionen und Module). Der Crate-Name verwendet Bindestriche
im Paketnamen und Unterstriche im Rust-Namespace. Builder-Methoden geben neue
Werte zurück und sind mit `#[must_use]` abgesichert. Unsicherer Code ist durch
die Workspace-Lint-Konfiguration verboten.

## Python-Integrationen

Im Projekt verbleiben bewusst nur drei Python-Dateien. Sie sind keine
Anwendungslogik, sondern schmale GNOME-/GTK-Integrationen:

- `scripts/desktop/appearance.py` nutzt die vorhandenen GObject-Settings-
  Bindings für GNOME-Erweiterungen und Ptyxis.
- `scripts/dock/theme-switcher.py` stellt den GTK-Dock-Starter bereit.
- `scripts/testing/screenshot.py` verwendet das GNOME-Screenshot-Portal und
  Pillow für kontrollierte visuelle Aufnahmen.

Der Rust-Kern enthält Modusmodell, Theme-Plan, Diagnoseformat und Orchestrierung.
Diese drei Python-Grenzen werden erst portiert, wenn gleichwertige Rust-
Bindings für die Zielinstallation verfügbar und durch echte GNOME-Sitzungs-
tests abgenommen sind. Eine erzwungene Portierung würde die Desktop-
Kompatibilität verschlechtern und ist daher kein Qualitätsgewinn.

## Nächste Ausbaustufe

Eine vorbereitete `Jenkinsfile` führt dieselben Prüfungen auf einem Jenkins-
Agenten mit dem Label `rust` aus. Der Agent benötigt eine stabile Rust-
Toolchain sowie die Komponenten `rustfmt` und `clippy`; ein eigener Rust-
Testserver ist nicht erforderlich. Die Pipeline wird erst aktiv, wenn sie im
Jenkins-Job beziehungsweise in der Multibranch-Pipeline ausgewählt wird.

Als nächstes kann ein Rust-Adapter für `rustc`-/Cargo-JSON-Diagnosen ergänzt
werden. Dabei sollen Rohdiagnosen erhalten, Geheimnisse redigiert und
projektspezifische Hinweise zusätzlich als strukturierte Felder ausgegeben
werden.

