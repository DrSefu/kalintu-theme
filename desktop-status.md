# Kalintu Theme auf section31

## Stand

Die Bestandsaufnahme und Sicherung sind abgeschlossen. Die verwaltete Sitzung konnte weder auf den GNOME-Sitzungsbus zugreifen noch in das Konfigurationsverzeichnis von `drsefu` schreiben. `sudo` scheitert an `no new privileges`. Installierte, entfernte oder geänderte System- und Desktop-Komponenten: keine. Ein Neustart wurde nicht ausgelöst.

Ziel ist Ubuntu 26.04 LTS mit GNOME 50 und Ptyxis. Auf dem Zielhost läuft Kali Rolling 2026.3 mit GNOME Shell 50.5 auf Wayland. Die Kali-Paketsimulation für `ptyxis yaru-theme-gtk yaru-theme-gnome-shell yaru-theme-icon fonts-ubuntu` ergab sechs Neuinstallationen einschließlich `libvte-2.91-gtk4-0`, ohne Upgrades oder Entfernungen. Der Kali-Kandidat Ptyxis 50.1-1 enthält laut Ubuntu-Versionsangabe nicht die von Ubuntu ab 50.1-1ubuntu2 bereitgestellte Palette. Die Palette bleibt separat zu prüfen. Für Ubuntu-Hintergrundbilder meldete der lokale APT-Cache keinen Kandidaten.

[Ubuntu 26.04 LTS – Desktop-Änderungen](https://documentation.ubuntu.com/release-notes/26.04/changes-since-previous-interim/)

## Bestandsaufnahme

- GTK und Shell verwenden Sweet-Dark, das Icon-Theme ist GnomeShapes und der Cursor stammt aus WhiteSur. Die Schriften sind Cantarell und Fira Code. Dark Mode und das deutsche XKB-Layout sind bereits gesetzt. Persönliche WhiteSur-Assets liegen unter `~/.themes` und `~/.local/share/icons`. GTK3 und GTK4 besitzen benutzerspezifische CSS- und Einstellungen-Dateien.
- Installierte Erweiterungen laut Dateisystem: Apps Menu, Blur My Shell, Dash to Dock, Desktop Icons NG, Drive Menu, Kali VPN IP, Places Menu, Rounded Window Corners, System Monitor, Tiling Assistant, Ubuntu AppIndicators und User Themes. Alle sind in der gespeicherten Aktivierungsliste enthalten. Zusätzlich enthält sie ProxySwitcher, dessen Verzeichnis in den geprüften Installationspfaden fehlt. Der tatsächliche Laufzeitstatus ist wegen des gesperrten Sitzungsbusses offen.
- Die Metadaten von Dash to Dock 110, Desktop Icons NG 51.0.8 und User Themes führen GNOME 50 als unterstützt. Blur My Shell und Rounded Window Corners sind Prüfkandidaten für die bisherige Optik. Die Aktivierungsliste enthält keine als globales Menü benannte Erweiterung.
- Die Anmeldeshell ist Zsh. GNOME Terminal verwendet ein benutzerspezifisches Profil mit weißer Schrift, dunkelblauem Hintergrund und systemabhängigem Fensterstil. `xdg-terminal-exec` ist vorhanden.

## Sicherung und Rollback

Die private Sicherung liegt unter `/tmp/ubuntu-desktop-backup.3DNhVLt8`. Vor einem Neustart muss sie an einen dauerhaften privaten Ort kopiert werden. Sie enthält den Dconf-Export, einen separaten Export der GNOME-Terminal-Profile und ein Archiv mit der Dconf-Datenbank, Shell-Startdateien, GTK-Konfigurationen, persönlichen Themes, Icons und Erweiterungen. Alle drei Dateien wurden mit `sha256sum -c SHA256SUMS` geprüft. Beim Dconf-Export war der Laufzeitzugriff schreibgeschützt. Die binäre Datenbank wurde zusätzlich archiviert.

Für diesen Lauf ist kein System-Rollback nötig. Bei einer späteren Migration pro geändertem Dconf-Schlüssel den gesicherten Wert wiederherstellen oder den Schlüssel zurücksetzen, falls vorher kein Benutzerwert existierte. Nur die tatsächlich geänderten Dateien aus dem Archiv zurückkopieren und neu angelegte Dateien anhand des Änderungsprotokolls entfernen. Eine geänderte Anmeldeshell wieder auf `/usr/bin/zsh` setzen. Nur die durch die Migration hinzugekommenen Pakete nach Prüfung einer APT-Entfernungssimulation entfernen.

## Offene Abschlussprüfung

Beim Fortsetzen wurde der GNOME-Sitzungsbus außerhalb der Sandbox erreicht. `gnome-extensions list --enabled` meldete die zwölf installierten Erweiterungen als aktiviert. ProxySwitcher erschien in dieser Laufzeitliste nicht. Die Sicherung im privaten Projektordner `backups/ubuntu-desktop-backup.3DNhVLt8` wurde anhand aller drei Prüfsummen erneut verifiziert. Die erneute APT-Simulation bestätigte sechs Neuinstallationen ohne Upgrades oder Entfernungen. `sudo -n true` erreichte außerhalb der Sandbox die sudo-Prüfung, erforderte aber ein Passwort. Die Paketinstallation und die davon abhängige Desktop-Umstellung stehen aus.

Die Umsetzung benötigt Schreibzugriff auf das Benutzerprofil und den GNOME-Sitzungsbus sowie Paketinstallationsrechte. Dock, Anwendungsübersicht, GTK- und Libadwaita-Darstellung, Ptyxis, Bash-Prompt und Strg+Alt+T wurden daher noch nicht nach einer Umstellung geprüft. Auch die Netzprüfung war in der Sandbox blockiert. Die Persistenzprüfung steht bis zu einem ausdrücklich freigegebenen Neustart aus.

## Abgleich am 26. November 2026

Der vorstehende Stand zur Installation ist historisch. Installiert sind Ptyxis
50.1-1, libvte-2.91-gtk4-0 0.84.1-1+b1, die drei Yaru-Pakete 25.10.3-3
und fonts-ubuntu 0.83-7. Die gespeicherten GNOME-Einstellungen zeigen
Yaru-dark, Ubuntu 11, Ubuntu Mono 13, Textskalierung 1,0 und das deutsche
XKB-Layout. Fontconfig löst die Familien zu Ubuntu-R.ttf und UbuntuMono-R.ttf
auf. `xdg-terminal-exec --print-id` ergibt `org.gnome.Ptyxis.desktop`.
Die gespeicherte Erweiterungsliste enthält weiterhin Blur My Shell und
Rounded Window Corners. Die Laufzeitprüfung erfordert den Sitzungsbus.

Die ursprüngliche Sicherung unter `backups/ubuntu-desktop-backup.3DNhVLt8/`
besteht alle drei SHA-256-Prüfungen. Die zusätzliche Sicherung
`backups/profile-before.fir9KERE/` enthält protokollierte alte Dconf-Werte
und Terminaldaten, besitzt jedoch kein vorgefundenes Prüfsummenmanifest.
Der genaue Umfang der vorherigen Profiländerungen ist vor einem Rollback
noch anhand der Sicherungen und des aktuellen Benutzerprofils abzugleichen.

In diesem Arbeitslauf wurden ausschließlich Projektdateien angelegt oder
ergänzt. Die managed Sandbox blockiert den lokalen GNOME-Sitzungsbus mit
`Operation not permitted` und den Referenzdownload per curl bei der
Namensauflösung. Daraus lässt sich der Internet- oder DNS-Status der
grafischen Sitzung nicht ableiten.

## Rollback und aktuelle Sichtprüfung

`./rollback.sh --dry-run` wurde erfolgreich ausgeführt. Das Skript
beschränkt sich auf belegte Konfigurationsänderungen und überspringt
abweichende aktuelle Werte. Umfang und offene Prüfungen stehen im
[Zwischenbericht](FINAL-REPORT.md). Eine erneute Portalaufnahme scheiterte
am Zugriff auf den Sitzungsbus. Im gespeicherten Ptyxis-Standardprofil
ist weiterhin kein expliziter Palettenwert hinterlegt.

## Aktueller Palettenabgleich

Das Ptyxis-Standardprofil verwendet bereits `Vs Code` („VS Code Style“).
Die mitgelieferte Palette wurde aus dem installierten Programm ausgelesen.
`scripts/ptyxis/palette.sh --check` prüft den Profilwert. Bei einer
erneuten Profilanwendung sichert das Skript einen abweichenden Wert vor
der Änderung unter `backups/ptyxis-vs-code/`. Der Rollback berücksichtigt
eine solche Änderung. Die aktuelle Prüfung erforderte keinen Schreibzugriff
auf das Profil. Das kontrollierte Testfenster und die Portalaufnahme
scheiterten am Zugriff auf GTK-Display und GNOME-Sitzungsbus.

## Fortgesetzte Terminalprüfung

Die synthetische Bash-Startdatei wurde in einem Pseudoterminal ausgeführt.
Geprüft wurden der Prompt, Umlaute, alle 16 ANSI-Farbcodes und die
Verzeichnisauflistung. Der Terminal-Dispatcher wählt weiterhin Ptyxis.
Der Start des kontrollierten GTK-Fensters und der Zugriff auf das
GNOME-Screenshot-Portal sind in dieser Sitzung weiterhin gesperrt.
Der Wiederholungsversuch des Canonical-Bilddownloads scheiterte lokal an
der Namensauflösung. Die offizielle Veröffentlichung verlinkt dieselbe
Bilddatei über das Canonical-CDN. Die Bilddatei fehlt weiterhin lokal.

## Nächster Desktop-Schritt

Die lokale Terminal-Sichtprüfung ist mit Aufnahme 05-terminal-03
abgeschlossen. Im Desktop-Profil sind noch WhiteSur als GNOME-Cursor,
Breeze in den zwei GTK-Einstellungsdateien, dynamische Dock-Transparenz
und ein gespeicherter Monitoranschluss eDP-1 vorhanden. Blur My Shell
und Rounded Window Corners stehen in der gespeicherten Aktivierungsliste.
Fontconfig bestätigt Ubuntu und Ubuntu Mono. Die Dokumentenschrift ist
noch Inter 10.

Vor der nächsten Korrektur eine Aufnahme des aufgeräumten Desktops
erstellen. `./scripts/desktop/appearance.py apply` stellt in der lokalen
GNOME-Sitzung den vorhandenen Yaru-Cursor ein, setzt den vorhandenen
Dash to Dock auf einen festen, deckenden Hintergrund und entfernt
die beiden visuellen Erweiterungen aus der Aktivierungsliste. Die vorherigen
Benutzerwerte werden privat in `backups/desktop-optik.json` gesichert
und vom Rollback berücksichtigt. Der Versuch aus Codex scheiterte vor
der Sicherung und vor dem ersten Schreibzugriff am GNOME-Sitzungsbus.
Die GTK-Cursorwerte, die tatsächliche Dock-Darstellung und Typografie
bleiben Gegenstand der nächsten Sichtprüfung. Der deckende Hintergrund
ist eine Annäherung mit dem lokal installierten Yaru und Dash to Dock.
[Yaru-Änderung am Dock](https://github.com/ubuntu/yaru/pull/4328) Ubuntu liefert eigene Dock-Overrides in
Resolute. [Ubuntu-Paketänderungen](https://lists.ubuntu.com/archives/resolute-changes/2026-April/027208.html)

## Desktop-Korrektur angewendet

Die lokale Anwendung ist anhand der gespeicherten Werte bestätigt.
GNOME verwendet `Yaru` für den Cursor. Dash to Dock ist auf `FIXED`
mit Deckkraft `1.0` gesetzt. Blur My Shell und Rounded Window Corners
sind aus der gespeicherten Aktivierungsliste entfernt. Die
Rollback-Vorschau erkennt alle vier gesicherten Werte. Das
Ptyxis-Standardprofil meldet weiterhin `Vs Code`.

`screenshots/07-final/` enthält noch kein PNG. Auch im üblichen
GNOME-Screenshot-Ordner liegt keine neuere Aufnahme vor. Ein eigener
Portalversuch scheiterte am Sitzungsbus, der erneute Abruf der
Canonical-Bilddatei an der Namensauflösung dieser Sitzung.

## Ubuntu Sans

Fontconfig findet die ältere Schrift Ubuntu, für Ubuntu Sans fällt
es zurzeit auf Noto Sans zurück. Kali bietet `fonts-ubuntu-sans`
1.006+ds-1 an. Die APT-Simulation ergab eine Neuinstallation ohne
Upgrades oder Entfernungen. `sudo -n true` scheiterte in der Sandbox
an `no new privileges`. Nach der lokalen Installation prüft
`./scripts/desktop/appearance.py apply --typografie` die tatsächliche
Fontconfig-Auflösung und setzt die GNOME-Interface-Schrift auf
Ubuntu Sans 11. Die GTK-Dateien enthalten noch Ubuntu 11. In einem
neu geöffneten Fenster ist zu prüfen, welcher Wert dort wirksam
wird. Die abgenommene Monospace-Konfiguration bleibt erhalten.
[Ubuntu-Standardfamilie](https://lists.ubuntu.com/archives/noble-changes/2024-March/018724.html)

Die lokale Installation von `fonts-ubuntu-sans` 1.006+ds-1 und der
GNOME-Wert Ubuntu Sans 11 sind verifiziert. Fontconfig liefert
`UbuntuSans-Regular.ttf` aus `/usr/share/fonts/truetype/ubuntu/`.
Beide lokalen GTK-Dateien geben noch Ubuntu 11 vor. Der gezielte
Wechsel ist mit `./scripts/gtk/cursor.sh --apply --typografie`
vorbereitet. Er wurde an Kopien einschließlich bytegenauer
Wiederherstellung geprüft und ist in das Rollback eingebunden.

## Desktop-Modi

**Dark Mode ist aktiv.** Der Moduswechsel wird über `./kalintu-theme`
verwaltet.

| Profil | GNOME-Farbschema | GTK3, GTK4, Shell und Symbole | Ptyxis-Fensterstil und Palette |
| --- | --- | --- | --- |
| `dark` | Dunkel bevorzugen | Yaru-dark | Dunkel, `Vs Code` |
| `light` | Hell bevorzugen | Yaru | Hell, `Vs Code` |

Ptyxis nutzt entsprechend der bewussten Projektausnahme in beiden Modi
dauerhaft die mitgelieferte Palette `Vs Code`. Bash-Startbefehl, Dock und
Typografie bleiben beim Wechsel erhalten. Die dunklen Nautilus-Farben sind bereits über
`prefers-color-scheme: dark` bedingt. Für helle Fenster greift die
helle Anwendungsdarstellung.

Vorschau und Aktivierung aus der lokalen GNOME-Sitzung im Projektordner:

```bash
./scripts/desktop/theme-mode.sh light
./scripts/desktop/theme-mode.sh light --apply
./scripts/desktop/theme-mode.sh dark --apply
```

Der öffentliche Einstiegspunkt lautet künftig:

```bash
./kalintu-theme light
./kalintu-theme dark
./kalintu-theme status
```

GTK-Anwendungen bei Bedarf neu öffnen. Vor jedem Schreibvorgang sichert das Skript die
betroffenen Werte und GTK-Dateien mit Prüfsummen unter
`backups/desktop-modus.*/`. Bei einem Fehler versucht es, die bereits
geänderten Werte und Dateien zurückzusetzen. Vor einem vollständigen
Projekt-Rollback aus einem hellen Modus zuerst `dark --apply` ausführen,
damit die erwarteten Ausgangswerte für `rollback.sh` wieder vorliegen.

Der helle Hintergrund wurde lokal geladen und ist in GNOME eingestellt.
[Referenz und Prüfsumme](references/README.md#heller-standardhintergrund-für-light-mode)

Die Vorschau für beide Modi und die lokal gespeicherten Light-Mode-Werte
wurden geprüft. Die Prüfsummen der Sicherung
`backups/desktop-modus.1yd6eQyV/` stimmen. Der GNOME-Sitzungsbus
war aus der Sandbox gesperrt. Die visuelle Abnahme des laufenden
Light Mode bleibt **NICHT PRÜFBAR**.

Bei der Fortsetzung waren Yaru, der helle Ubuntu-Hintergrund und
`prefer-light` bereits gespeichert. Beide GTK-Konfigurationen verwenden
Ubuntu Sans 11. Fontconfig löst die Familie auf `UbuntuSans-Regular.ttf`
auf. Der Benutzer bestätigt die sichtbare Ptyxis-Darstellung im Light
Mode. Das Standardprofil steht in diesem Modus auf `Ubuntu`.

Die orangefarbenen Ordnersymbole liegen als separates Benutzertheme
im Projekt bereit. Aus der lokalen GNOME-Sitzung im Projektordner
aktivieren:

```bash
icon_pfad="${XDG_DATA_HOME:-$HOME/.local/share}/icons"
mkdir -p -- "$icon_pfad"
ln -sT -- "$PWD/references/Yaru-Resolute" "$icon_pfad/Yaru-Resolute" &&
    ./scripts/desktop/theme-mode.sh light --apply
```

Für die Rücknahme dieses Teils den oben erzeugten Link mit `unlink`
entfernen und den hellen Modus erneut anwenden. Für das gesamte
Projekt gilt weiterhin der oben beschriebene Ablauf über Dark Mode.

`Yaru-Resolute` ist im Light Mode in GNOME sowie GTK3 und GTK4
gespeichert. Der Link zeigt auf das Projekt-Theme. Die Sicherung
`backups/desktop-modus.PBgwHTLk/` wurde per SHA-256 geprüft.

## Paket-Reparatur am 4. Dezember 2026

Eine umfangreiche Kali-Aktualisierung hinterließ `kali-themes` im Zustand
`triggers-awaited`. Das Maintainer-Skript war während `update-grub` und der
nachfolgenden Initramfs-/Trigger-Verarbeitung unterbrochen worden. Die
Konfiguration wurde als unabhängige systemd-Unit mit `dpkg --configure -a`
fortgesetzt. Sie endete mit Exitstatus 0; `dpkg --audit` ist leer und
`apt-get check` erfolgreich. Es wurden weder PAM/FIDO noch Boot- oder
Netzwerkkonfigurationen manuell verändert.

Der zuvor inkonsistente Zustand (`prefer-dark` zusammen mit Yaru hellen
GTK-/Shell-Werten und heller Ptyxis-Oberfläche) wurde korrigiert. Light und
Dark wurden in beide Richtungen getestet, Dark danach wieder als Standard
gesetzt. Die Sicherungen liegen unter `backups/desktop-modus.*`.

## Brave in beiden Desktop-Modi

Brave verwendet „GTK“ als Theme und „Device“ als Farbmodus.
„Ultra dark theme“ ist ausgeschaltet. Der Benutzer hat die Darstellung
im hellen und dunklen GNOME-Modus geprüft und bestätigt.
Die Prüfsumme der Sicherung `backups/brave-appearance.zm5rg0k7/`
wurde erfolgreich geprüft.

## Übergabe 5. Dezember 2026

Der verbindliche aktuelle Stand steht in [HANDOFF.md](HANDOFF.md). Seit den
historischen Abschnitten oben verwendet das Projekt das editierbare Icon-Theme
`Kalintu`; Light nutzt in beiden Terminalemulatoren die Ubuntu-Bordeaux-Palette
und Dark nutzt `Vs Code`. Die Leiste und das Dock bleiben dunkel.

Der direkte CLI-Moduswechsel wurde bestätigt. Die Dock-Umschaltung bleibt trotz
mehrerer Starteränderungen offen und darf nicht als gelöst gemeldet werden.
Kontextmenüs und der Brave-Systemfarbmodus sind ebenfalls offene Punkte.
