# Änderungsprotokoll

## 5. Dezember 2026 – GDM-Hintergrund vorbereitet

- Aus dem aktuell aktiven Dark-Wallpaper `dark-02.png` eine statische, stark
  weichgezeichnete GDM-Fassung erzeugt.
- Abgesicherte Installations- und Rollback-Skripte für ein separates
  GDM-dconf-Overlay ergänzt. Die Benutzer- und Lock-Screen-Konfiguration wird
  dabei nicht verändert.
- Die Aktivierung benötigt Administratorrechte und wird erst nach erfolgreichem
  Lauf von `scripts/system/install-gdm-background.sh --apply` als umgesetzt gewertet.

## 5. Dezember 2026 – Übergabestand

- Aktuelle Palette, Icon-Theme-Benennung und bestätigte CLI-Funktion in
  `HANDOFF.md` festgehalten.
- Nicht bestätigte Dock-Umschaltung, Kontextmenüs und Browser-Systemfarbmodus
  mit konkreten Diagnosepunkten übergeben.
- Dock-Starter um einen privaten Frühmarker unter
  `~/.local/state/kalintu-theme/dock-switcher.log` ergänzt. Der Marker wird
  vor dem Ptyxis-Aufruf geschrieben und unterscheidet damit eine falsche
  Favorite-/Desktop-ID von einem Fehler im eigentlichen Moduswechsel.
- Für die Diagnose kann `KALINTU_THEME_TARGET=light` oder `dark` ein festes
  Ziel wählen; ohne Variable bleibt das Verhalten `toggle`.

## 0.1.0-dev – GitHub- und Installer-Vorbereitung

- Portablen, standardmäßig nicht schreibenden Installer und eine getrennte
  Deinstallation mit Rollback-Vorschau ergänzt.
- Programmdateien, Benutzerzustand und Sicherungen auf XDG-Verzeichnisse
  aufgeteilt; persönliche Pfade aus ausführbarem Code entfernt.
- Fest verdrahteten Rollback-Sicherungsnamen durch einen validierten Marker
  mit kompatiblem Fallback für ältere Projektsicherungen ersetzt.
- README, MIT-Lizenz, Architektur-, Sicherheits-, Beitrags-, Kommentar- und
  Release-Dokumentation angelegt.
- GitHub-CI, Pull-Request-Vorlage, strukturierte Issue-Formulare sowie lokale
  Syntax-, Portabilitäts- und Strukturprüfungen ergänzt.
- APT-Simulation bleibt zwingend vor der Installation; automatische Neustarts,
  fremde Paketquellen und Änderungen an Sicherheitsbereichen bleiben verboten.
- Kurzen Einstiegspunkt `theme light|dark|status|rollback` ergänzt und bei
  fehlendem GNOME-Sitzungszugriff eine verständliche Fehlermeldung eingebaut.
- Alten GTK4-only-Dock-Schalter durch eine Kalintu-App ersetzt, die denselben
  vollständigen Moduswechsel wie die Kommandozeile verwendet und damit auch
  Ptyxis, Shell, Symbole und Hintergrund umschaltet.
- Pfadauflösung des separat installierten Dock-Launchers korrigiert: Der
  Launcher übergibt nun explizit den vollständigen `theme`-Befehl, statt ihn
  fälschlich relativ zu `~/.local/bin` zu suchen.
- Terminalumschaltung auf beide installierten GNOME-Terminals erweitert:
  Ptyxis `interface-style` und GNOME Terminal `theme-variant` werden nun
  gemeinsam auf `light` beziehungsweise `dark` gesetzt; Paletten bleiben
  unverändert.
- Codex-Desktopintegration automatisiert: Der Installer sichert einen
  vorhandenen Appearance-Wert und setzt Codex einmalig auf den dokumentierten
  Systemmodus. Dadurch folgt auch das integrierte Codex-Terminal künftigen
  Dock-Umschaltungen ohne manuelle Konfiguration.
- Je zwei Light- und Dark-Wallpaper als geordnete Projekt-Assets ergänzt.
  Ein systemd-Benutzertimer wechselt alle zehn Minuten echte PNG-URIs und
  umgeht damit unzuverlässiges XML-Slideshow-Rendering unter GNOME/Wayland.
- Optionale bewusste Abweichung vom Ubuntu-Standard umgesetzt: Das lokale
  `Kalintu-Light`-Shell-Theme lässt im Light Mode auch obere Leiste und Dock
  hell erscheinen; Dark verwendet weiterhin unverändertes Yaru-dark.
- Die bisherige lokale Ordnersymbolsammlung als eigenständiges, editierbares
  Icon-Theme `Kalintu` nach `assets/icons/Kalintu/` übernommen. Light und Dark
  verwenden nun diesen Namen; nicht enthaltene Symbole werden von Yaru geerbt.
- Helle Shell-Flächen von reinem Weiß auf das dezente Grau der
  Nautilus-Adresszeile abgestimmt; erneutes Anwenden lädt die Shell-CSS neu.
- Ptyxis-Palette modusabhängig gemacht: Light verwendet die mitgelieferte
  Ubuntu-Palette (`#300A24`), Dark behält die gewünschte VS-Code-Palette.
- Die experimentelle helle Shell-Fläche nach visueller Prüfung zurückgenommen:
  obere Leiste und Dock bleiben auch im Light Mode im dunklen Yaru-Stil.
- `theme device` und eine passende Dock-Schaltfläche ergänzen: Das aktuelle
  GNOME-Systemfarbschema bestimmt das anzuwendende vollständige Profil.


## 26. November 2026

- Projektstatus gegen installierte Pakete, gespeicherte GNOME-Werte,
  Fontconfig und Terminal-Dispatcher abgeglichen.
- Ursprüngliche Projektsicherung erneut anhand SHA-256 geprüft.
- Offizielle Ubuntu-Referenzquellen recherchiert und Bildbeschaffung
  vorbereitet. Das lokal vorhandene Hintergrundbild zur Herkunftsprüfung
  ins Referenzverzeichnis kopiert.
- Interaktives GNOME-Screenshot-Skript, Aufnahmeverzeichnisse und
  reproduzierbare Ptyxis-Testdaten erstellt.
- Vergleichsprotokolle mit technischen Einschränkungen begonnen.

- Erste lokale GNOME-Aufnahme visuell ausgewertet und Terminalfarbe
  aus den Bildpixeln ermittelt. Abweichungen im Terminalvergleich
  festgehalten und Startskript für ein kontrolliertes Ptyxis-Testfenster
  ergänzt.
- Ptyxis-Palettenschlüssel separat gesichert. Auswahl der vorhandenen
  Ubuntu-Palette und anschließende Screenshot-Prüfung dokumentiert.
- Gespeicherte Dock-, GTK- und Ptyxis-Werte erneut geprüft. Den Rollback
  der belegten Konfigurationsänderungen mit Prüfsummen und einer
  geprüften Vorschau ergänzt. Den Zwischenbericht in FINAL-REPORT.md
  angelegt.

- „VS Code Style“ als dauerhafte Ptyxis-Farbausnahme festgelegt.
  Vorhandene Auswahl geprüft, Sollfarben und visuelle Abnahme dokumentiert.
  Profilanwendung und Rollback berücksichtigen die Palettenauswahl.

- Aufnahme 05-terminal-01 geprüft. Das Bild zeigt die transparente
  Desktop-Symbol-Ebene. Eine Korrektur der Fensterknöpfe mit Sicherung
  und Rollback vorbereitet. Die Anwendung erfordert die lokale
  GNOME-Sitzung. Der gespeicherte Palettenwert `Vs Code` wurde bestätigt.

- Kontrollierte Ptyxis-Aufnahme 05-terminal-02 abgelegt und die RGB-Werte
  von Hintergrund, Text und allen 16 dunklen ANSI-Farben verglichen.
  Kali-Logo und Knopfgrafiken auf die Libadwaita-Ressourcen zurückgeführt.
  Auf Ptyxis begrenzte CSS-Korrektur und Rollback vorbereitet.

- Gespeichertes Fensterknopflayout rechts, installierten Ptyxis-Fensterstil
  und die Palette `Vs Code` bestätigt. Terminalvergleich, visuelle
  Übersicht und Abschlussbericht auf den Stand vor der Nachher-Aufnahme
  gebracht.

- Aufnahme 05-terminal-03 visuell und per Pixelvergleich geprüft.
  Die lokale Titelleistenkorrektur ist abgenommen.
- Yaru-Cursor und gezielte Deaktivierung zweier visueller
  GNOME-Erweiterungen mit Sicherung und Rollback vorbereitet.
  Die Anwendung benötigt die lokale GNOME-Sitzung.

- Den nächsten Desktop-Schritt um einen deckenden Dock-Hintergrund
  ergänzt. Die lokal verfügbaren Werte `FIXED` und `1.0` geprüft.
  Der Sitzungsbus verweigerte die Anwendung erneut vor jeder Änderung.

- Desktop-Aufnahme 06-iterations-02 gesichtet und mit dem gespeicherten
  Profil abgeglichen. Dock-Geometrie und sichtbare Abweichungen dokumentiert.

- Lokal angewendete Cursor-, Dock- und Erweiterungswerte ausgelesen.
  Die Rollback-Vorschau erkennt alle vier Werte. Abschlussaufnahme und
  Ubuntu-Referenzdatei stehen aus.

- Abschlussaufnahme mit der lokalen Canonical-Abbildung verglichen.
  Dock-, Leisten- und Prompt-Abweichungen dokumentiert.

- Nautilus-spezifische Titelleistenkorrektur mit Sicherung und
  Rollback vorbereitet. Brave-Systemfarbwert gelesen und den
  GTK-Stil als Anpassung dokumentiert.

- Bash-Startbefehl für das Ptyxis-Standardprofil mit Sicherung und
  Rollback vorbereitet. Bash-Prompt im Pseudoterminal geprüft.

- Lokal angewendeten Ptyxis-Bash-Startbefehl, Palettenwert und
  Rollback-Sicherung bestätigt.

- Gezielte Anpassung der oberen GNOME-Leiste mit Sicherung und
  Rollback vorbereitet.

- Lokal angewendete Änderung der GNOME-Leiste und ihre
  Rollback-Sicherung bestätigt.

- Obere Leiste vom Benutzer visuell akzeptiert. Eine gezielte
  Anpassung der Dock-Symbolgröße mit Rollback vorbereitet.

- Dock-Symbolgröße 40 und die Rollback-Sicherung bestätigt.

- Dock-Größe vom Benutzer visuell akzeptiert. GTK3- und GTK4-Cursorwechsel
  zu Yaru mit Sicherung und Rücknahme vorbereitet und an Kopien geprüft.

- Lokal angewendeten Yaru-Cursor für GTK3 und GTK4 bestätigt.
  Die Rollback-Vorschau erkennt beide Originaldateien.

- Kali-Paket für Ubuntu Sans identifiziert und Installation simuliert.
  Die GNOME-Schriftumstellung mit Fontconfig-Prüfung und Rollback
  vorbereitet.

- Installation von Ubuntu Sans und GNOME-Schriftwert verifiziert.
  GTK3- und GTK4-Schriftwechsel mit Sicherung und Rollback vorbereitet.

- Ubuntu Sans 11 für GTK3 und GTK4 verifiziert. Der Vergleich mit
  den Sicherungen bestätigt ausschließlich die Schriftänderung.

- Nautilus-Titelleiste anhand der Aufnahme geprüft und den CSS-Selektor
  anhand der installierten GTK-UI-Ressource korrigiert.

- Dunkle Yaru-Oberflächenfarben für Nautilus vorbereitet und
  Aktualisierung sowie Rollback an Dateikopien geprüft.

- Transparente Ruheflächen der Nautilus-Fensterknöpfe nach dem
  direkten Vergleich mit Ptyxis lokal bestätigt.

- Nautilus vom Benutzer akzeptiert. Gespeicherte Desktop-Werte,
  Standardanwendungen, Tastaturlayout und Rollback-Vorschau für
  den aktualisierten Abschlussbericht geprüft.

- Aktuelle Desktop-Aufnahme mit dem vorherigen Zustand und der
  Canonical-Abbildung verglichen. Dock-Messwerte und abschließende
  visuelle Bewertung dokumentiert.

- Nach dem Neustart die gespeicherten Desktop- und Ptyxis-Einstellungen
  sowie Anwendungsstandards, Fontconfig und die Rollback-Vorschau geprüft.
  Die Sichtbestätigung des Benutzers und die aus der Sandbox nicht
  durchführbaren Laufzeitprüfungen sind im Abschlussbericht dokumentiert.

- Abgenommenen Projektstand als Dark Mode dokumentiert. Vorschau und
  gesicherten Wechsel für die Modi `dark` und `light` vorbereitet.

- Abruf des hellen Ubuntu-Standardhintergrunds in den vorhandenen
  Referenzbild-Downloader integriert. Der lokale Abruf aus der Sandbox
  scheitert an der DNS-Auflösung.

- Light Mode lokal aktiviert. Hintergrunddatei und Sicherung per
  SHA-256 geprüft. Gespeicherte GNOME-, GTK- und Ptyxis-Werte bestätigt.

- Benutzerbestätigung für die Ptyxis-Darstellung im Light Mode
  dokumentiert. Ubuntu Sans in beiden GTK-Dateien und die tatsächliche
  Fontconfig-Auflösung geprüft. Der GNOME-Sitzungsbus blockiert die
  Screenshot-Aufnahme aus Codex weiterhin.

- Helle Nautilus-Ansicht mit der Canonical-Referenz verglichen.
  Abweichungen bei Ordnersymbolen und Fensterknöpfen dokumentiert und
  die verfügbare Kali-Paketversion per APT geprüft.

- Helle Nautilus-Fensterknöpfe mit runden Ruheflächen vorbereitet.
  Update und Rollback an einer Kopie geprüft. Die lokale GTK4-Datei
  war aus Codex schreibgeschützt.

- Lokal installierte Light-Mode-Regel für Nautilus-Fensterknöpfe
  und deren Rollback-Erkennung bestätigt. Sichtprüfung steht aus.

- Zweite Fassung der hellen Nautilus-Fensterknöpfe vom Benutzer
  bestätigt. Ordner-PNGs aus dem offiziellen Ubuntu-26.04-Yaru-Paket
  als separates Symboltheme vorbereitet. GTK4-Auflösung und Vorschau
  für beide Desktop-Modi geprüft.

- Ordnersymboltheme lokal im hellen Modus aktiviert. Gespeicherte
  Werte, Themenlink und Prüfsummen der Sicherung verifiziert.

- GNOME-Akzentfarbe lokal auf Orange gesetzt. Gespeicherten Wert,
  Sicherung `backups/akzentfarbe.json` und Rücknahme-Vorschau geprüft.

- Brave auf GTK und „Device“ eingestellt. Der Benutzer hat die
  Darstellung im hellen und dunklen GNOME-Modus bestätigt.

- Unterbrochene Kali-Paketkonfiguration als unabhängige systemd-Unit
  fortgesetzt. `kali-themes` und alle Trigger wurden mit Exitstatus 0
  konfiguriert; `dpkg --audit` und `apt-get check` sind sauber.
- Inkonsistente Light-/Dark-Werte zwischen GNOME, GTK3, GTK4, Shell und
  Ptyxis behoben. Beide Wechselrichtungen getestet und Dark als Standard
  wiederhergestellt.
- Ptyxis behält nun in beiden Desktop-Modi ausdrücklich die Palette
  `Vs Code`. Neuen ausführbaren Einstiegspunkt `./kalintu-theme` für
  `light`, `dark`, `status` und `rollback` ergänzt.
# Rust-Grundlage

- Cargo-Workspace und `kalintu-diagnostics` vorbereitet.
- Deterministische menschen- und KI-lesbare JSON-Diagnosen ohne externe Crates ergänzt.
- Rust-Format-, Check-, Test- und Clippy-Kommandos dokumentiert.

