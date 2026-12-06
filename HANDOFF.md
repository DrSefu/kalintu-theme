# Übergabe – Stand 5. Dezember 2026

## Rust-Grundlage

Der Cargo-Workspace ist unter `Cargo.toml` vorbereitet. Die Crate
`kalintu-diagnostics` definiert stabile Fehlercodes, Schweregrade, Positionen,
Ursachen und überprüfbare Hinweise und kann JSON-Diagnosen ohne externe
Abhängigkeiten ausgeben. Rust und Cargo waren in der ausführenden Umgebung
nicht installiert; die vier Cargo-Prüfungen müssen nach der Installation
ausgeführt werden. Details stehen in `docs/RUST.md`.

Die Rust-Ausführung ist inzwischen lokal bestätigt: `cargo fmt --check`,
`cargo check`, `cargo test` mit drei Tests und `cargo clippy -- -D warnings`
bestehen. Die Dark- und Light-Pläne liefern die erwarteten JSON-Werte. Der
neue Aufruf `apply dark` startet den Desktop-Adapter, wurde in der verwalteten
Sitzung aber vor der GNOME-Änderung wegen `Read-only file system` beim Ziel
`~/.local/share/icons/Kalintu` abgebrochen. Für die tatsächliche Aktivierung
muss der Aufruf in einem normalen Terminal der laufenden GNOME-Sitzung
wiederholt werden.

Diese Datei hält den aktuellen Arbeitsstand und die nächsten konkreten Schritte
fest. Bei Widersprüchen haben die live bestätigten Benutzerangaben in diesem
Dokument Vorrang vor älteren Abschnitten in `desktop-status.md` und
`FINAL-REPORT.md`.

## GDM-Login-Hintergrund

Der gewünschte, dem Lock Screen entsprechende Login-Hintergrund ist als stark
weichgezeichnete Fassung von `assets/wallpapers/dark-02.png` vorbereitet.
Installation und Rollback erfolgen ausschließlich über die dafür angelegten
Skripte. Die verwaltete Codex-Sitzung konnte sudo wegen `no new privileges`
nicht ausführen; die Aktivierung und visuelle Prüfung am echten GDM sind daher
noch offen:

```bash
cd /home/drsefu/Projects/ubuntu-desktop
sudo ./scripts/system/install-gdm-background.sh --apply
```

Die Änderung wird bei der nächsten Abmeldung bzw. beim nächsten GDM-Start
sichtbar. Kein automatischer Neustart ist erforderlich oder vorgesehen.

## Verbindliche aktuelle Entscheidungen

- Kali mit GNOME 50.5 bleibt das Betriebssystem.
- Dark Mode ist der zuletzt vom Benutzer bestätigte Modus.
- `./theme dark` und `./theme light` funktionieren aus einem Terminal der
  angemeldeten GNOME-Sitzung.
- Im Dark Mode ist die Ptyxis-Palette `Vs Code` gewünscht.
- Im Light Mode ist die Ptyxis-Palette `Ubuntu` mit Bordeaux-Hintergrund
  `#300A24` gewünscht.
- GNOME Terminal soll dieselbe modusabhängige Palette, Vordergrund- und
  Hintergrundfarbe erhalten. `scripts/desktop/theme-mode.sh` enthält dafür dconf-
  Schlüssel unter dem aktiven GNOME-Terminal-Profil.
- Das Ordner-Icon-Theme heißt `Kalintu` und liegt editierbar unter
  `assets/icons/Kalintu/`; das GTK-Theme heißt weiterhin `Yaru` bzw.
  `Yaru-dark`. Das sind getrennte Komponenten.
- Die obere Leiste und das Dock bleiben im Light Mode dunkel wie zuvor.
- Vier Projekt-Wallpaper liegen unter `assets/wallpapers/`; ein
  systemd-Benutzertimer rotiert die Bilder alle zehn Minuten.
- Kontextmenüs und Browser folgen noch nicht zuverlässig. Brave wurde mit
  `follows_system_colors=false` ausgelesen; die Browserprofil-Datei wurde
  nicht verändert.

## Aktueller Dock-Fehler

Der bisherige GTK-Schalter wurde ersetzt durch einen Dock-Starter, der Ptyxis
mit `./theme toggle` öffnen soll. Der Benutzer meldet, dass CLI-Befehle
funktionieren, der Dock-Aufruf aber weiterhin nicht wie der CLI-Aufruf
umschaltet. Die Ursache ist noch nicht abschließend bestätigt.

Bereits versuchte Korrekturen:

1. GTK-Schalter startet `theme` als Kindprozess und protokolliert Ausgaben.
2. Der Dock-Starter verwendet `KALINTU_THEME_PROJECT`, damit er nicht seinen
   Installationsort als Projektwurzel interpretiert.
3. Der `.desktop`-Eintrag verwendet den absoluten Starterpfad.
4. Die bisherige GTK-Anwendung wurde unter derselben Desktop-ID ersetzt.

Keine dieser Änderungen wurde als funktionierend bestätigt. Ein erfolgreicher
lokaler Installationslauf der letzten Starterfassung und anschließender Klick
sind nicht belegt. Der verwaltete Ausführungskontext kann nicht in den GNOME-
Sitzungsbus schreiben; GNOME-Verhalten daraus nicht als erfolgreich melden.

Ein zuletzt ausgelesener Wert von `org.gnome.shell favorite-apps` enthielt
`org.gnome.GTK4ThemeSwitcher.desktop` nicht. Das ist ein konkreter Hinweis,
dass der angeklickte Dock-Eintrag möglicherweise gar nicht auf den bearbeiteten
Desktop-Eintrag zeigt. Der Wert wurde jedoch aus der verwalteten Ausführung
gelesen und ist noch kein bestätigter Live-Wert der GNOME-Sitzung; dort erneut
auslesen, bevor der Favorit geändert oder ein anderer Eintrag entfernt wird.

### Nächste Diagnose

1. Die tatsächliche Dock-Favorite-ID ermitteln:

   ```bash
   gsettings get org.gnome.shell favorite-apps
   ```

   Den Live-Wert mit dem verwalteten Ausleseergebnis vergleichen. Wenn
   `org.gnome.GTK4ThemeSwitcher.desktop` fehlt, zuerst über die GNOME-Sitzung
   ermitteln, welches konkrete Dock-Symbol angeklickt wird und welche Desktop-
   Datei dazu gehört. Keinen vorhandenen Favoriten ohne diese Zuordnung
   entfernen oder ersetzen.

2. Installierten Starter und Desktop-Eintrag lesen:

   ```bash
   sed -n '1,100p' ~/.local/bin/kalintu-theme-device
   sed -n '1,100p' ~/.local/share/applications/org.gnome.GTK4ThemeSwitcher.desktop
   ```

3. Den absoluten Starter direkt aufrufen. Danach dieselbe Datei über den
   Favorite-Eintrag im Dock starten und Ausgabe/Fehler vergleichen.
4. Beim nächsten Fix direkt zu Beginn des Starters einen Marker in
   `~/.local/state/kalintu-theme/dock-switcher.log` schreiben, bevor Ptyxis
   oder die Theme-CLI gestartet wird.
5. Für den UI-Vergleich zunächst ein festes Ziel (`light` oder `dark`) statt
   `toggle` aufrufen; danach `toggle` separat testen.
6. Nicht erneut eine erfolgreiche Installation behaupten, ohne zuerst den
   installierten Dateiinhalt mit der Projektdatei zu vergleichen.

Der Frühmarker ist inzwischen in `scripts/dock/device-toggle.sh` umgesetzt,
aber in der laufenden GNOME-Sitzung noch nicht per Dock-Klick bestätigt. Er
protokolliert nur Zeitpunkt, Prozess-ID, Ziel, Projektpfad sowie die Namen der
Display-Sockets und hat Modus `0600`. Mit `KALINTU_THEME_TARGET=light` oder
`dark` lässt sich für die Diagnose ein festes Ziel setzen.

Die Projektfassung bestand am 5. Dezember 2026 die vollständige lokale
`scripts/core/quality-check.sh`-Prüfung. Der anschließende Installationsversuch
scheiterte vor dem Ersetzen des Starters, weil die verwaltete Sitzung
`~/.local/bin` nur lesen kann (`Read-only file system`). Der installierte
Wrapper und die Desktop-Datei sind daher weiterhin die vorherigen Fassungen.
Die Desktop-Steuerung lieferte außerdem keine erreichbaren GNOME-Fenster.
Zur Aktivierung ist in einem Terminal der angemeldeten GNOME-Sitzung noch
auszuführen:

```bash
cd /home/drsefu/Projects/ubuntu-desktop
./scripts/dock/install-switcher.sh --apply
```

Danach zuerst den installierten Wrapper lesen und beim Klick prüfen, ob eine
neue Zeile in `~/.local/state/kalintu-theme/dock-switcher.log` erscheint.

## Nachgewiesene Werte und Fehler

Ein erfolgreicher CLI-Lauf `./theme dark` gab unter anderem aus:

- GTK3/GTK4: `gtk-theme-name=Yaru-dark`, `gtk-icon-theme-name=Kalintu`,
  `gtk-application-prefer-dark-theme=1`
- GNOME: `color-scheme=prefer-dark`, Shell-Theme `Yaru-dark`, Icon-Theme
  `Kalintu`
- Ptyxis: Stil `dark`, Palette `Vs Code`
- GNOME Terminal: Standardprofil `b1dcc9dd-5262-4d8d-a863-c897e6d979b9`,
  Profilpalette und Hintergrund/Textfarben aus `Vs Code Dark`
- Wallpaper: eine der `dark-*.png`-Dateien

Ein früher Fehler mit doppeltem Slash in den GNOME-Terminal-dconf-Pfaden wurde
korrigiert. Aktuelle Pfade sehen so aus:
`/org/gnome/terminal/legacy/profiles:/:<UUID>/palette`.

`Yaru-dark` als GTK-Theme ist erwartet. `Kalintu` ist ausschließlich das
Icon-Theme; die Namen sollen nicht gleichgesetzt werden.

## Dokumentationsabgleich

Ältere Abschnitte in `desktop-status.md`, `README.md`, `docs/ARCHITECTURE.md`
und `FINAL-REPORT.md` erwähnen noch `Vs Code` in beiden Modi oder Yaru-
Ordner-Icons. Diese Aussagen sind historisch und müssen bei nächster Pflege
mit den hier festgehaltenen Entscheidungen abgeglichen werden. Codekommentare
bleiben Englisch; Projektdokumentation bleibt Deutsch.
