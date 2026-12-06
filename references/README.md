# Ubuntu-Referenzen

| Bild | Quelle und Version | Auflösung und Skalierung | Modus, Anwendung und Vergleichsmerkmale |
| --- | --- | --- | --- |
| [Ubuntu-26.04-LTS-Apps.png](ubuntu-26.04-lts-apps.png) | [Canonical-Veröffentlichung zu Ubuntu 26.04 LTS](https://canonical.com/blog/canonical-releases-ubuntu-26-04-lts-resolute-raccoon) · [Originaldatei](https://ubuntu.com/wp-content/uploads/1c6c/Ubuntu-26.04-LTS-Apps.png) | 3842 × 2158 px. Skalierung unbekannt. | Heller Modus. Nautilus, Ressourcen und geöffnete Schnelleinstellungen. Schwarzes linkes Dock, Ubuntu-Logo für die App-Übersicht, orange Ordnersymbole. |
| [wallpaper-lokaler-bestand.png](wallpaper-lokaler-bestand.png) | Vorhandene lokale Datei namens `ubuntu-26.04-wallpaper-dark.png`. Herkunft und Zuordnung zum Original offen. [Offizielle Ubuntu-26.04-Wallpaper](https://ubuntu.com/blog/unmasking-the-resolute-raccoon) | 3840 × 2160 px. Skalierung für die Bilddatei nicht anwendbar. | Dunkle Variante laut lokalem Dateinamen. Hintergrundmotiv ohne Anwendung. Lokaler Bestand zur Herkunftsprüfung. |

Der Abruf des Canonical-Bildes ist mit `scripts/references/load-image.sh`
vorbereitet. Das Skript prüft das PNG und meldet Maße und SHA-256.

## Konfigurationsquellen

- GNOME 50, Yaru-Änderungen und Ptyxis als Standardterminal. [Ubuntu-Release-Notes](https://documentation.ubuntu.com/release-notes/26.04/summary-for-lts-users/)
- Ubuntu-Ptyxis-Palette mit dunkler und heller Variante ab 50.1-1ubuntu2. [Release-Notes zur Palette](https://documentation.ubuntu.com/release-notes/26.04/changes-since-previous-interim/) · [Paket samt Ubuntu-Quellarchiv](https://packages.ubuntu.com/en/resolute/ptyxis)
- GTK-, Shell- und Icon-Themes. [Yaru-Upstream](https://github.com/ubuntu/yaru)
- Schriftfamilie und Schnitte. Die Designseite belegt keine GNOME-Standardgrößen. [Canonical-Schriftreferenz](https://design.ubuntu.com/font)
- Ubuntu Dock wird in Resolute durch `gnome-shell-ubuntu-extensions` bereitgestellt. [Ubuntu-Paketübersicht](https://packages.ubuntu.com/resolute/gnome-shell-extension-ubuntu-dock)
- Versionsgebundene Desktop-Dokumentation. [Ubuntu Desktop 26.04](https://ubuntu.com/desktop/docs/en/26.04/)

## Heller Standardhintergrund für Light Mode

Die Ubuntu-26.04-Meldung zur Hintergrundkonfiguration nennt
`warty-final-ubuntu.png` als hellen Standardhintergrund. Die Datei ist
im offiziellen Ubuntu-Wallpaper-Projekt aufgeführt. Der Download
`./scripts/references/load-image.sh wallpaper-light` prüft das PNG, meldet
Auflösung und SHA-256 und speichert es unter dem vom Light-Mode-Profil
erwarteten Namen. Die lokal geladene Datei ist ein gültiges PNG mit 3840 × 2160 px.
Sie zeigt das Resolute-Raccoon-Motiv in Auberginetönen. Die Skalierung
ist auf die Bilddatei selbst nicht anwendbar.
SHA-256 `23559fd1eda9783d43c79b9fd7be0b729709745c1c90da4f43c5052a9b6de0f6`.
[Ubuntu-Meldung zur Hintergrundkonfiguration](https://bugs.launchpad.net/ubuntu/+source/ubuntu-wallpapers/+bug/2163393) · [Offizielle PNG-Datei](https://git.launchpad.net/ubuntu-wallpapers/plain/warty-final-ubuntu.png)

## Ordnersymbole für Light Mode

`Yaru-Resolute/` enthält 110 farbige PNG-Dateien aus dem
Ubuntu-Paket `yaru-theme-icon` 26.04.5.1ubuntu und dessen Lizenztext.
SHA-256 des bereitgestellten Pakets lautet
`d0269daa895d85a72948995497a0848ab3bd6138df59b52c21a814ccf4c7b0a6`.
GTK4 löst die geprüften Ordnernamen bei mehreren Größen und
Skalierungen über dieses Theme und übrige Symbole über Yaru auf.
Das Ubuntu-Symbol für die App-Übersicht stammt aus demselben Paket
und liegt unter dem von Dash to Dock für die normale GNOME-Sitzung
verwendeten Symbolnamen vor.
[Ubuntu-Paketarchiv](https://archive.ubuntu.com/ubuntu/pool/main/y/yaru-theme/)
