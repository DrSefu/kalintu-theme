# Abschlussbericht zur Ubuntu-Desktop-Umstellung

## Ausgangszustand und Pakete

Kali Rolling 2026.3 mit GNOME Shell 50.5 unter Wayland. Ursprünglich
waren Sweet-Dark für GTK und Shell, GnomeShapes für Symbole,
WhiteSur für den Cursor, Cantarell und Fira Code sowie ein Dock am
unteren Bildschirmrand eingestellt. Der ursprüngliche Baseline-Screenshot
fehlt. [Bestandsaufnahme](desktop-status.md)

Im Projektverlauf hinzugekommen sind Ptyxis 50.1-1,
libvte-2.91-gtk4-0 0.84.1-1+b1, yaru-theme-gtk,
yaru-theme-gnome-shell und yaru-theme-icon 25.10.3-3 sowie
fonts-ubuntu 0.83-7. Paketentfernungen sind nicht dokumentiert.

## Aktuelles Profil

- Gespeichert sind Yaru-dark für GTK, Shell und Symbole, Dark Mode,
  ein festes, durchgehendes Dock links mit Symbolgröße 48 und das
  Ubuntu-Hintergrundbild. WhiteSur-Cursor, die GTK-Cursorvorgabe und
  Dock-Transparenzparameter aus dem vorherigen Profil sind noch vorhanden.
- GNOME ist auf Ubuntu 11 und Ubuntu Mono 13 eingestellt. Fontconfig
  bestätigt die Familien Ubuntu und Ubuntu Mono. Die Dokumentenschrift steht noch auf Inter 10.
- Die vier Theme- und Schriftvorgaben in beiden GTK-`settings.ini`
  wurden geändert. Beide GTK-`gtk.css` liegen als
  `gtk.css.before-ubuntu` vor. Die GTK-Konfigurationsdateien enthalten
  weiterhin Vorgaben für Breeze-Cursor und 96 DPI.
- Beide Benutzerlisten für den Terminal-Dispatcher priorisieren
  Ptyxis. Der gespeicherte Strg+Alt+T-Befehl ist `xdg-terminal-exec`.
  Der Dispatcher wählt `org.gnome.Ptyxis.desktop`.
- Die gespeicherte GNOME-Erweiterungsliste enthält Apps Menu, Blur My
  Shell, Dash to Dock, Desktop Icons NG, Drive Menu, Kali VPN IP,
  Places Menu, Rounded Window Corners, System Monitor, Tiling Assistant,
  Ubuntu AppIndicators, User Themes und den veralteten ProxySwitcher-Eintrag.
  Die frühere Laufzeitabfrage zeigte die zwölf installierten Erweiterungen.
  Deaktivierungen oder Entfernungen sind bisher nicht belegt.

## Terminal und Bildprüfung

Ptyxis verwendet laut gespeicherten Werten den dunklen Fensterstil und
die System-Monospace-Schrift. Sein Standardprofil hat keinen
benutzerdefinierten Startbefehl. Die Anmeldeshell ist Zsh. Der
einzeilige Bash-Prompt ist im synthetischen Testfenster vorbereitet.

Die ausdrücklich gewünschte Farbausnahme „VS Code Style“ ist im
Ptyxis-Standardprofil als `Vs Code` gespeichert. Die mitgelieferte
Palette verwendet im Dark Mode `#1E1E1E` für den Hintergrund und
`#CCCCCC` für Text und Cursor. Die kontrollierte Aufnahme 05-terminal-02 bestätigt Hintergrund, Text
und alle 16 dunklen ANSI-Farben anhand der Bildpixel. Die gespeicherte Palette wurde nach dem Neustart erneut geprüft. [Terminalvergleich](terminal-comparison.md)

Die vorhandene [Aufnahme](screenshots/06-iterations/06-iterations-01.png)
zeigt ein Terminal mit zweizeiligem Kali-Prompt und dunkelblauem Hintergrund.
Bewertung **ABWEICHEND**. Die neuere [Ptyxis-Aufnahme](screenshots/05-terminal/05-terminal-02.png)
zeigt den einzeiligen Bash-Prompt mit zwei Tabs. Das GNOME-Knopflayout
ist inzwischen rechts gespeichert und der Ptyxis-Fensterstil installiert.
Die [Nachher-Aufnahme](screenshots/05-terminal/05-terminal-03.png) bestätigt
die drei Knöpfe rechts und die Titelleiste ohne Kali-Logo. Der
Terminalinhaltsausschnitt ist gegenüber Aufnahme 02 pixelidentisch.
Der maßstabsgleiche Ubuntu-Vergleich ist **NICHT PRÜFBAR**. [Bildvergleich](visual-comparison.md) · [Ubuntu-Referenzen](references/README.md)

## Funktionsprüfung und Rollback

Das gespeicherte deutsche Tastaturlayout, die Fontconfig-Auflösung und die
Terminalauswahl des Dispatchers wurden geprüft. Die Sandbox blockiert den
GNOME-Sitzungsbus und den direkten Referenzdownload. Strg+Alt+T,
Ptyxis-Tabs, Nautilus, die GNOME-Oberfläche sowie Internet und DNS in der
grafischen Sitzung sind vor Ort zu überprüfen. Codex konnte die
Projektdateien lesen, ändern und die Rollback-Vorschau ausführen. Die Ergebnisse der Neustartprüfung stehen im letzten Abschnitt.

Geprüft sind die Prüfsummen der ursprünglichen Sicherung
`backups/ubuntu-desktop-backup.3DNhVLt8/` und der Palettenschlüssel-Sicherung
`backups/ptyxis-hintergrund-vorher.U8CDbRbI/`. Für die vom Rollback
verwendeten Dateien in `backups/profile-before.fir9KERE/` wurde ein
neues Prüfsummenmanifest erstellt und erfolgreich geprüft.

`./rollback.sh --dry-run` zeigt den Umfang. `./rollback.sh --apply`
stellt in der lokalen GNOME-Sitzung die belegten Dconf-Schlüssel,
GTK-Dateien und Terminal-Listen wieder her, sofern sie noch den
erwarteten Projektstand haben. Die Vorschau wurde ausgeführt. Der
schreibende Lauf bleibt ungetestet. Paketinstallationen sowie der
Hintergrund- und Palettenbestand unter `~/.local/share` sind außerhalb
des Skriptumfangs. Ihre Entfernung setzt eine Prüfung der Herkunft und
bei Paketen eine APT-Simulation voraus. [Rollback-Skript](rollback.sh)

## Desktop-Korrektur und verbleibende Sichtprüfung

Der gespeicherte GNOME-Cursor wurde von WhiteSur auf Yaru umgestellt.
Das Dock verwendet eine feste Deckkraft von 100 Prozent. Blur My Shell
und Rounded Window Corners wurden aus der gespeicherten
Aktivierungsliste entfernt. Für die vier Einstellungen liegen die
vorherigen Werte in `backups/desktop-optik.json`. Die Rollback-Vorschau
hat sie erkannt. Die tatsächlich gerenderte Desktop-Ansicht ist bis zur
Abschlussaufnahme **NICHT PRÜFBAR**. [Bildvergleich](visual-comparison.md)

Die nachgereichte Abschlussaufnahme und die Canonical-Referenz wurden
visuell verglichen. GNOME und Dock erhalten insgesamt **ABWEICHEND**.
Dock-Position und deckender Hintergrund stimmen im Aufbau überein.
App-Übersichtssymbol, zusätzliche Leistenanzeigen und Dock-Proportionen
weichen ab. Im regulären Ptyxis-Tab ist noch der Kali-Zsh-Prompt
sichtbar. Die Prüfung des synthetischen Bash-Fensters bleibt gültig.
[Bildvergleich](visual-comparison.md)

## Aktueller Abnahmestand

- Der Benutzer hat Ptyxis, obere GNOME-Leiste, Dock-Größe 40, Yaru-Cursor
  und die Nautilus-Fassung mit dunklen Yaru-Flächen und transparenten
  Fensterknöpfen akzeptiert.
- Brave verwendet GTK und „Device“. „Ultra dark theme“ ist aus. Der
  Benutzer hat die Darstellung in beiden GNOME-Modi bestätigt. Der
  Vergleich mit einer offiziellen Ubuntu-Referenz bleibt **NICHT PRÜFBAR**.
- GNOME, GTK3 und GTK4 verwenden Ubuntu Sans 11. Installiert wurde
  zusätzlich `fonts-ubuntu-sans` 1.006+ds-1. Fontconfig bestätigt
  `UbuntuSans-Regular.ttf`. Ptyxis verwendet Ubuntu Mono 13, die
  Profilpalette `Vs Code` und den gesicherten Bash-Startbefehl.
- Nautilus ist als Standard für Ordner registriert. `xdg-terminal-exec`
  wählt Ptyxis. Strg+Alt+T ist für den Dispatcher gespeichert. Das
  deutsche XKB-Layout ist bestätigt. Ein tatsächlicher Tastendruck
  wurde aus Codex nicht geprüft.
- Im gespeicherten Profil sind Dash to Dock, Desktop Icons NG, User
  Themes, Ubuntu AppIndicators, Tiling Assistant, Drive Menu und
  Kali VPN IP aufgeführt. ProxySwitcher steht ebenfalls in der Liste.
  Der Laufzeitstatus der Erweiterungen wurde aus Codex nicht geprüft.
  Apps Menu, Places Menu, System Monitor, Blur My Shell und Rounded
  Window Corners wurden deaktiviert. Erweiterungen wurden nicht entfernt.
- Der lokale Paketabruf für Ubuntu Sans und der lokale Download der
  Canonical-Abbildung waren erfolgreich. Codex konnte die Projektdateien
  prüfen und bearbeiten. Die Neustartprüfung ist unten dokumentiert.
- Der offizielle Bildvergleich dokumentiert den Zustand vor den letzten
  Korrekturen. Ein bereinigtes Bild des aktuellen Gesamtstands steht aus.
  [Visueller Vergleich](visual-comparison.md)
- Die ursprüngliche Prüfsummensicherung ist lesbar. `./rollback.sh
  --dry-run` wurde erneut ausgeführt. Die Vorschau arbeitet auf dem
  aktuellen Stand. Bei aufeinanderfolgenden Änderungen desselben
  Werts werden frühere Werte erst im tatsächlichen Rücklauf sichtbar.

Die neueste Desktop-Aufnahme wurde gegen Canonical verglichen. Sie
bestätigt die aufgeräumte obere Leiste und ein auf 72 px verschmälertes
Dock. Leistenanordnung und Dock-Geometrie sind **NAHEZU IDENTISCH**,
die Gesamtansicht bleibt **ABWEICHEND**. Der praktische Strg+Alt+T-Test bleibt offen.
[Bildvergleich](visual-comparison.md)

## Prüfung nach dem Neustart am 26. November 2026

Der Systemstart auf `section31` ist für 03:57 Uhr Ortszeit bestätigt.
Der Benutzer meldet, dass der Desktop nach dem Neustart gut aussieht.

- Gespeichert blieben Dark Mode, Yaru-dark für GTK und Symbole,
  Yaru-Cursor, Ubuntu Sans 11, Ubuntu Mono 13 und das feste,
  durchgehende linke Dock mit Symbolgröße 40. Fontconfig findet
  Ubuntu Sans und Ubuntu Mono jeweils in der Variante Regular.
  Die Dokumentenschrift steht weiterhin auf Inter 10.
- Das Ptyxis-Standardprofil enthält weiterhin `Vs Code` und den
  interaktiven Bash-Startbefehl mit der Projekt-RC-Datei.
  Strg+Alt+T ist für `xdg-terminal-exec` gespeichert. Der Dispatcher
  wählt Ptyxis, der Ordnerstandard ist Nautilus und das gespeicherte
  Tastaturlayout ist Deutsch.
- Die gespeicherte Erweiterungsliste stimmt mit dem letzten Abnahmestand
  überein. Der GNOME-Sitzungsbus ist aus der Codex-Sandbox gesperrt.
  Aktive Erweiterungen und die praktische Tastenkombination konnten
  deshalb hier nicht verifiziert werden.
- Der interaktive Screenshot-Aufruf scheiterte am Zugriff auf den
  Sitzungsbus. Ein Bildvergleich vor und nach dem Neustart bleibt
  **NICHT PRÜFBAR**. DNS und HTTPS ließen sich in der netzwerkbeschränkten
  Sandbox nicht bestätigen. Über die Verbindung der grafischen Sitzung
  lässt sich daraus nichts ableiten.
- Die Rollback-Vorschau lief erfolgreich. Die in der aktuellen Vorschau
  wegen abweichender Zwischenstände übersprungenen Werte und Dateien
  werden im schreibenden Ablauf erst nach den vorgelagerten Rücknahmen
  erneut geprüft. Der schreibende Ablauf wurde nicht ausgeführt.

Für die noch offene Bilddokumentation kann das vorhandene Skript aus
der lokalen GNOME-Sitzung mit `./scripts/testing/screenshot.py 08-post-reboot 1`
aufgerufen werden. Für die Aufnahme den aufgeräumten Desktop oder ein
kontrolliertes Ptyxis-Testfenster im Portal auswählen.
[Anleitung](screenshots/README.md)

## Abgenommener Modus

Der Benutzer hat die Funktion nach dem Neustart bestätigt. Der
abgenommene Projektstand ist **Dark Mode**. Der **Light Mode** (`light`) wurde anschließend lokal aktiviert. GNOME,
GTK3 und GTK4 verwenden Yaru, der offizielle Hintergrund ist eingetragen
und Ptyxis verwendete in diesem historischen Test die klassische Palette
`Ubuntu`. Seit der Korrektur vom 4. Dezember 2026 bleibt die ausdrücklich
gewünschte Palette `Vs Code` in beiden Desktop-Modi aktiv. Die Sicherung
`backups/desktop-modus.1yd6eQyV/` wurde per SHA-256 geprüft. Die
Terminaldarstellung im Light Mode wurde vom Benutzer bestätigt. Die
erste Nautilus-Aufnahme zeigte abweichende Ordnersymbole und
Fensterknöpfe. Die anschließende Aufnahme bestätigt die orangefarbenen
Ubuntu-Ordnersymbole und hellen Kreisflächen hinter den Fensterknöpfen.
Die verglichenen Nautilus-Elemente sind **NAHEZU IDENTISCH**. Für den übrigen hellen Desktop fehlt eine aktuelle
Aufnahme, weil das Screenshot-Portal aus Codex den Sitzungsbus nicht
erreicht.
[Desktop-Modi](desktop-status.md#desktop-modi)

Im Light Mode sind das Ubuntu-Symbol für die App-Übersicht und der
orangefarbene GNOME-Akzent eingerichtet. Der Benutzer bestätigte das
Symbol im Dock. Die Dock-Geometrie wurde anhand der Aufnahme geprüft
und als **NAHEZU IDENTISCH** bewertet. Für die Schnelleinstellungen
liegt kein geöffneter Menüausschnitt vor.

Die Konfigurationsprüfung bestätigt deutsches XKB-Layout, Nautilus
als Ordnerstandard und Ptyxis als Terminalstandard. Strg+Alt+T ist
für `xdg-terminal-exec` eingetragen. Der Benutzer hat QWERTZ und den
Terminalstart bestätigt. Fontconfig liefert `UbuntuSans-Regular.ttf`.
Der DNS-Test aus der Sandbox lieferte kein Ergebnis.

Die Rollback-Vorschau lief im Light Mode erfolgreich und erkennt die
Akzent-Sicherung. Sie überspringt Werte, die vom dunklen Projektprofil
abweichen. Vor dem vollständigen Rollback ist daher zuerst der im
Abschnitt Desktop-Modi dokumentierte Wechsel zu `dark` erforderlich.
