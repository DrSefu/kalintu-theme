# Terminalvergleich

## Aufnahme 01 – ABWEICHEND

Die [Aufnahme aus der laufenden GNOME-Sitzung](screenshots/06-iterations/06-iterations-01.png)
ist 1000 × 1088 px groß. Zu sehen sind eine graue Titelleiste,
Fensterknöpfe links, ein zweizeiliger Kali-Prompt und keine Tableiste.
Der häufigste Farbwert im Innenbereich ist `#030827` (Pillow, RGB).
Canonical beschreibt für Ubuntu Ptyxis eine violette Titelleiste und
Ubuntu Mono im Terminalbereich. Der Screenshot zeigt ein vorhandenes
Terminal mit Shell-Verlauf. Der Emulator ist aus diesem Bild allein
nicht eindeutig bestimmbar. [Canonical-Terminaltestplan](https://ubuntu.com/project/docs/maintainers/test-plans/desktop-team/Terminal/)

## Standardprofil und Farbpalette

„VS Code Style“ ist die gewünschte Farbausnahme. Ptyxis 50.1-1 zeigt
die mitgelieferte Palette als **VS Code** an. Das gespeicherte
Standardprofil meldet bereits `palette='Vs Code'`. Die Profilprüfung
hat den Wert bestätigt. Ein erneuter Profilauftrag übernimmt die
Auswahl. [Ptyxis-Quellcode zur Palettenkennung](https://sources.debian.org/src/ptyxis/50.1-1/src/ptyxis-palette.c/#L983)

Die Sollwerte stammen aus der im installierten Programm eingebetteten
Datei `Vs Code.palette`.

| Farbe | Dunkel | Hell |
| --- | --- | --- |
| Hintergrund | `#1E1E1E` | `#F9F9F9` |
| Text | `#CCCCCC` | `#020202` |
| Cursor | `#CCCCCC` | `#020202` |
| ANSI 0 | `#6A787A` | `#020202` |
| ANSI 1 | `#E9653B` | `#CD3232` |
| ANSI 2 | `#39E9A8` | `#00BC00` |
| ANSI 3 | `#E5B684` | `#A5A900` |
| ANSI 4 | `#44AAE6` | `#0752A8` |
| ANSI 5 | `#E17599` | `#BC05BC` |
| ANSI 6 | `#3DD5E7` | `#0598BC` |
| ANSI 7 | `#C3DDE1` | `#343434` |
| ANSI 8 | `#598489` | `#5E5E5E` |
| ANSI 9 | `#E65029` | `#CD3333` |
| ANSI 10 | `#00FF9A` | `#1BCE1A` |
| ANSI 11 | `#E89440` | `#ADBB5B` |
| ANSI 12 | `#009AFB` | `#0752A8` |
| ANSI 13 | `#FF578F` | `#C451CE` |
| ANSI 14 | `#5FFFFF` | `#52A8C7` |
| ANSI 15 | `#D9FBFF` | `#A6A3A6` |

Die Datei enthält keine explizite Auswahlfarbe. Auswahl, Deckkraft und
die Darstellung des Kontrasts sind im kontrollierten Fenster zu prüfen.

## Kontrolliertes Ptyxis-Fenster – NICHT PRÜFBAR

Die Abnahme prüft Hintergrund, Text, Cursor, Auswahl und ANSI-Ausgabe
gegen die gewählte Palette. Fensteraufbau, Tabs, Menü, Schrift,
Zeilenabstand, Innenabstände und Bash-Prompt werden anhand der
Ubuntu-Referenz geprüft. Gezeichnete Farben, die Ptyxis aus der Palette
ableitet, gehören zur Farbausnahme. Die Persistenzprüfung erfolgt nach
einem ausdrücklich genehmigten Neustart.

Aus einem separaten Steuerterminal im Projektverzeichnis das
Testfenster öffnen. Danach kann ein zweiter Testtab geöffnet werden,
solange das Testfenster das zuletzt verwendete Ptyxis-Fenster ist.

```bash
./scripts/ptyxis/test-window.sh
./scripts/ptyxis/test-window.sh --tab
./scripts/testing/screenshot.py 05-terminal 1
```

Im Portal das Ptyxis-Fenster „Ptyxis-Sichtprüfung“ auswählen und die Vorschau prüfen. Es enthält synthetischen Text,
Umlaute, unterschiedliche Zeilenlängen, 16 ANSI-Farben, eine farbige
Verzeichnisauflistung und den einzeiligen Bash-Prompt. Der Start aus
Codex scheitert am Zugriff auf das GTK-Display.
Der Screenshot-Aufruf scheitert am Zugriff auf den Sitzungsbus.

Der Start der synthetischen Bash-Testdatei in einem Pseudoterminal
bestätigte den Prompt, Umlaute, die 16 ANSI-Escapesequenzen und
die Verzeichnisauflistung. Die gerenderte Ptyxis-Ansicht steht aus.

## Aufnahme 05-terminal-01 – NICHT PRÜFBAR

Das PNG misst 1840 × 1048 px. Sichtbar sind ausschließlich
Desktop-Symbole. Die übrige Fläche hat überwiegend den RGBA-Wert
`(0, 0, 0, 1)` bei maximaler Deckkraft 255. Das Bild ist somit kein
Beleg für einen schwarzen Desktop-Hintergrund. Ptyxis, Prompt, Tabs
und ANSI-Farben sind im Bild nicht sichtbar.

Die ältere Aufnahme zeigt Fensterknöpfe links. GNOME hat weiterhin
`close,minimize,maximize:` gespeichert. Die gezielte Korrektur
`scripts/desktop/window-buttons.sh --apply` sichert den bisherigen Wert und
ordnet die Knöpfe rechts an. Die Codex-Sitzung konnte den Sitzungsbus
nicht öffnen und die Korrektur daher nicht anwenden. Das
Ptyxis-Standardprofil meldet weiterhin `Vs Code`.

Für Aufnahme 02 in der lokalen GNOME-Sitzung aus dem Projektordner starten.

```bash
./scripts/desktop/window-buttons.sh --apply
./scripts/ptyxis/test-window.sh
./scripts/ptyxis/test-window.sh --tab
./scripts/testing/screenshot.py 05-terminal 2
```

In der Vorschau müssen Titel, Tabs und der synthetische Text sichtbar
sein. Alternativ über die Druck-Taste den Fenster- oder Bereichsmodus
der GNOME-Aufnahme verwenden und das PNG als
`screenshots/05-terminal/05-terminal-02.png` ablegen.

## Aufnahme 05-terminal-02 – ABWEICHEND

Die [kontrollierte Aufnahme](screenshots/05-terminal/05-terminal-02.png)
misst 782 × 579 px. Sichtbar sind zwei Tabs, Umlaute, eine farbige
Verzeichnisauflistung und der einzeilige Prompt `drsefu@section31:~$`.
Die Zeilenabstände wirken gleichmäßig. Die Schriftgröße wurde mangels
maßstabsgleicher Ubuntu-Aufnahme beibehalten. Im Ptyxis-Profil gilt die
System-Monospace-Schrift Ubuntu Mono 13.

**VS-Code-Palette – IDENTISCH für die gemessenen Farbwerte.** Im
Terminalbereich sind `#1E1E1E`, `#CCCCCC` und alle 16 dunklen ANSI-Werte
der installierten Palette exakt als RGB-Pixel vorhanden. Cursor und
Prompt sind sichtbar. Auswahlfarbe, heller Modus, geöffnetes Menü
und Verhalten nach Neustart sind mit dieser Aufnahme NICHT PRÜFBAR.

Die Fensterknöpfe stehen links, der Schließen-Knopf ist blau und die
beiden anderen Knöpfe verwenden im Ruhezustand kaum sichtbare Symbole.
Links in der Titelleiste liegt das Kali-Drachenlogo. Das installierte
`libadwaita-1-0` enthält das Logo und die Knopfgrafiken. Die CSS-Regeln
in `scripts/ptyxis/window.css` zielen auf die bestätigte Fensterklasse
`ptyxis-window`. Sie blenden das Logo aus und geben den Knöpfen
symbolische Icons mit neutraler Darstellung. Terminalfarben, Tabs
und Schrift werden durch die Regeln nicht gesetzt.

## Korrektur installiert

Der gespeicherte GNOME-Wert ist `:minimize,maximize,close`. Die Datei
`~/.config/gtk-4.0/gtk.css` entspricht der Projektvorlage. Das
Ptyxis-Standardprofil meldet weiterhin `Vs Code`.

## Aufnahme 05-terminal-03 – visuelle Abnahme

In der [Nachher-Aufnahme](screenshots/05-terminal/05-terminal-03.png)
(782 × 579 px) sind Minimieren, Maximieren und Schließen rechts als
helle Symbole sichtbar. Das Kali-Logo ist verschwunden. Zwei Tabs,
Menüknopf, einzeiliger Bash-Prompt, Umlaute und farbige
Verzeichnisauflistung sind sichtbar. Unten rechts zeigt die Aufnahme
die vorübergehende Größenanzeige 80 × 24.

**Dunkle VS-Code-Palette – IDENTISCH für die gemessenen Werte.**
Hintergrund, Text und alle 16 ANSI-Werte sind als exakte RGB-Werte
vorhanden. Der Ausschnitt mit Text, Prompt und Cursor
(x = 25–755, y = 112–339) ist gegenüber Aufnahme 02 pixelidentisch.

Die Sichtprüfung der lokalen Titelleistenkorrektur ist abgeschlossen.
Maßstabsgleiche Ubuntu-Referenz für die Typografie und das Fenster,
geöffnetes Menü, Auswahlfarbe, heller Modus und Neustartpersistenz
bleiben **NICHT PRÜFBAR**.

## Bash in regulären Ptyxis-Tabs

Die Desktop-Aufnahme zeigt den Kali-Prompt im regulären Ptyxis-Tab.
Das Standardprofil hat bisher keinen eigenen Startbefehl.
`scripts/desktop/appearance.py apply --ptyxis-bash` setzt den Startbefehl für
dieses Profil und sichert beide betroffenen Schlüssel unter
`backups/ptyxis-bash-<Profil-ID>.json`. Das Rollback berücksichtigt
diese Sicherung. Die Startdatei lädt die vorhandene Bash-Konfiguration
und setzt anschließend den einzeiligen Prompt. Im Pseudoterminal
wurden der einzeilige Prompt und seine Grün- und Blau-Sequenzen
bestätigt. Der Start eines neuen regulären Tabs steht aus. Codex
konnte den Profilwert aufgrund der Sitzungsbus-Sperre nicht schreiben.

Die lokale Anwendung ist bestätigt. Im Standardprofil sind der
Bash-Startbefehl, `use-custom-command=true` und `Vs Code` gespeichert.
Die Rollback-Vorschau erkennt beide gesicherten Profilwerte. Für die
Sichtprüfung des regulären Starts einen neuen Tab öffnen und nur das
kontrollierte Fenster als Aufnahme 05-terminal-04 erfassen.

## Nach dem Neustart

Das ausgelesene Standardprofil enthält weiterhin die Palette `Vs Code`
und den interaktiven Bash-Startbefehl mit `ptyxis-bashrc.sh`. Die
gespeicherte Persistenz ist bestätigt. Die erneute Bildprüfung ist ohne
Aufnahme **NICHT PRÜFBAR**.

## Terminal im Light Mode

Das Light-Mode-Profil wählt die mit Ptyxis ausgelieferte Palette
`Ubuntu` mit auberginefarbenem Hintergrund (`#300A24`), weißem Text
und klassischer ANSI-Farbfolge. Der Wechsel zu Dark Mode setzt
`Vs Code` erneut im Standardprofil. Beide Paletten sind als Ressourcen
der installierten Ptyxis-Version bestätigt. Die Darstellung des
Light Mode wurde in der laufenden Sitzung noch nicht geprüft.
