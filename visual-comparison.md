# Visueller Vergleich

| Komponente | Status | Befund |
| --- | --- | --- |
| GNOME Shell, Dock und Desktop-Symbole | ABWEICHEND | Das durchgehende, deckende linke Dock und die Leistenposition ähneln der Referenz. Bedienelemente, Anzeigen und Startsymbol unterscheiden sich. |
| GTK3, GTK4, Libadwaita und Nautilus | NICHT PRÜFBAR | Gespeicherte Theme-Auswahl ist belegt. Vergleichbare Ansichten fehlen. |
| Typografie | NICHT PRÜFBAR | Fontconfig bestätigt Ubuntu und Ubuntu Mono. Schriftgrößen und Rendering wurden visuell noch nicht verglichen. |
| Historische Terminalaufnahme | ABWEICHEND | Dunkelblauer Inhalt, zweizeiliger Kali-Prompt und graue Titelleiste. Die Aufnahme belegt die Ptyxis-Ansicht noch nicht. [Terminalvergleich](terminal-comparison.md) |
| Ptyxis-Palette „VS Code Style“ | IDENTISCH | Hintergrund, Text und alle 16 dunklen ANSI-Farben stimmen in Aufnahme 05-terminal-02 mit der installierten Palette überein. Auswahlfarbe und heller Modus sind NICHT PRÜFBAR. |
| Ptyxis-Fenster und Bash-Prompt | NICHT PRÜFBAR | Zwei Tabs und der einzeilige Prompt sind in Aufnahme 05-terminal-02 sichtbar. Aufnahme 05-terminal-03 bestätigt die Knöpfe rechts und die Titelleiste ohne Kali-Logo. Der maßstabsgleiche Ubuntu-Vergleich steht aus. |

Geprüfte Quellen und ausstehende Bildmetadaten stehen im
[Referenzverzeichnis](references/README.md). Der erste GNOME-Aufruf und
die technische Einschränkung stehen unter [Screenshots](screenshots/README.md).

## Desktop-Aufnahme 06-iterations-02

Die Aufnahme misst 1920 × 1080 px. Die angehängte Vorschau stimmt
pixelgenau mit dem lokalen PNG überein. Das Dock ist links, etwa 80 px
breit und reicht von der oberen Leiste bis zum unteren Bildschirmrand.
Es zeigt laufende Anwendungen, den Papierkorb und die App-Übersicht.
Die obere Leiste enthält zusätzliche Menüs und Leistungsanzeigen.
Ptyxis zeigt die korrigierten Fensterknöpfe. Nautilus zeigt im
inaktiven Fenster weiterhin runde Knöpfe mit kaum sichtbaren Symbolen.

Die Aufnahme enthält persönliche Dateiansichten und wird für den
Abschlussbericht nicht verlinkt. Die visuelle Einstufung von Dock-Farben,
Shell und Nautilus gegenüber Ubuntu bleibt **NICHT PRÜFBAR**, bis eine
bereinigte Nachher-Aufnahme und die offizielle Vergleichsabbildung
vorliegen. Der Cursor ist im Bild nicht sichtbar. Die gespeicherten
Werte zeigen weiterhin WhiteSur, dynamische Dock-Transparenz und beide
visuellen Erweiterungen in der Aktivierungsliste.

Die Desktop-Korrektur ist inzwischen in den gespeicherten Einstellungen
bestätigt. Der Vorher-Nachher-Vergleich bleibt **NICHT PRÜFBAR**,
solange die Abschlussaufnahme fehlt.

## Desktop-Abschlussvergleich

Die Nachher-Aufnahme 07-final-01 (1920 × 1080 px) wurde mit der
Canonical-Abbildung (3842 × 2158 px) bei gleicher Anzeigebreite betrachtet.
Beide zeigen eine dunkle obere Leiste mit Uhr in der Mitte und ein
dunkles, durchgehendes Dock links mit Papierkorb. Das lokale Dock ist
relativ zur Bildbreite breiter und trägt das GNOME-Punktraster am Fuß.
In der Referenz steht dort das Ubuntu-Logo. Apps, Places, zusätzliche
Statusanzeigen und die sichtbaren Desktop-Dateisymbole unterscheiden
die lokale Ansicht ebenfalls. Das Hintergrundmotiv gehört zur selben
Bildkomposition. Die lokale Variante ist dunkel, die Referenz violett.

Die Referenz zeigt helle Nautilus- und Ressourcen-Fenster sowie
geöffnete Schnelleinstellungen. Die lokale Aufnahme zeigt dunkles
Ptyxis. GTK-Farben, Textmetriken, Schnelleinstellungen und Cursorform
sind in diesem Bildpaar **NICHT PRÜFBAR**. Der dunkle Modus ist als
Projektvorgabe berücksichtigt. [Referenzdatei](references/ubuntu-26.04-lts-apps.png)

Ptyxis zeigt die korrigierten Fensterknöpfe, im regulären Tab jedoch
einen mehrzeiligen Kali-Prompt. Das Standardprofil hat keinen
benutzerdefinierten Startbefehl. Die Anmeldeshell ist Zsh. Der
Bash-Prompt aus dem synthetischen Test ist damit für reguläre neue
Tabs noch nicht nachgewiesen.

## Brave und Nautilus

Nautilus 51.0.1 ist als Standard für Ordner registriert. Die
Desktop-Aufnahme zeigt bei Nautilus dunkle, schwer erkennbare
Fensterknöpfe. Die Canonical-Abbildung zeigt symbolische Knöpfe rechts.
`scripts/gtk/nautilus-window.sh --apply` ergänzt den vorhandenen
Ptyxis-Stil um auf das Nautilus-Hauptfenster begrenzte CSS-Regeln.
Die Installations- und Rollback-Pfade wurden mit einer Kopie des
vorhandenen GTK-Stands getestet. Die Sicherung liegt bei lokaler
Anwendung unter `backups/nautilus-gtk4-vorher.css`. Die Darstellung
im laufenden Desktop ist bis zur Aufnahme **NICHT PRÜFBAR**.

Die lokal installierte Nautilus-CSS-Datei entspricht den Projektvorlagen.
Die Rollback-Vorschau erkennt die Nautilus-Erweiterung.

Der Benutzer hat Braves Darstellung mit GTK und „Device“ in beiden
GNOME-Modi visuell bestätigt. Der Vergleich mit einer offiziellen
Ubuntu-Referenz bleibt **NICHT PRÜFBAR**. Die bereitgestellten Bilder
zeigen persönliche Tabs und Lesezeichen und wurden nicht ins Projekt
übernommen. Eine kontrollierte Testaufnahme liegt nicht vor.

## Obere GNOME-Leiste

Die Canonical-Abbildung zeigt weder Apps und Places noch die lokalen
Leistungsanzeigen. `./scripts/desktop/appearance.py apply --obere-leiste`
deaktiviert die drei zugehörigen Erweiterungen Apps Menu, Places Menu
und System Monitor. Die bisherige Aktivierungsliste wird in
`backups/obere-leiste.json` gesichert. Das Rollback wendet diese
Sicherung vor der früheren Desktop-Korrektur an, die dieselbe Liste
betrifft. Der Anwendungsversuch aus Codex scheiterte vor dem Schreiben
am Sitzungsbus. Der Live-Vergleich steht aus.

Die lokale Anwendung ist anhand der gespeicherten Aktivierungsliste
bestätigt. Apps Menu, Places Menu und System Monitor sind daraus
entfernt. Die Rollback-Vorschau erkennt die gesicherte Liste.
Für die Sichtprüfung fehlt eine Aufnahme nach dieser Änderung.

Die obere Leiste wurde vom Benutzer visuell akzeptiert. Für die etwas
breitere Dock-Leiste ist eine Verringerung der maximalen Symbolgröße
von 48 auf 40 vorbereitet. Das ist eine Annäherung anhand der
Anzeigebreite, da die Skalierung der Canonical-Abbildung unbekannt ist.
`./scripts/desktop/appearance.py apply --dock-groesse` sichert den bisherigen
Wert. Die Anwendung aus Codex blockierte am Sitzungsbus.

Die maximale Dock-Symbolgröße 40 ist gespeichert. Die Rollback-Vorschau
erkennt den gesicherten Wert 48. Eine Aufnahme nach der Größenänderung
liegt für den visuellen Vergleich noch nicht vor.

Die Dock-Größe 40 wurde vom Benutzer visuell akzeptiert. GNOME hat Yaru
als Cursor gespeichert. Die lokalen GTK3- und GTK4-Dateien nennen noch
Breeze. `scripts/gtk/cursor.sh --apply` richtet diese beiden Cursorwerte
auf Yaru aus und sichert die Originaldateien unter `backups/gtk-cursor/`.
Anwendung und Rücknahme wurden an Dateikopien geprüft. Der Schreibzugriff
auf das Benutzerprofil ist aus Codex gesperrt. Die Schriftgrößen wurden
bei dieser Korrektur beibehalten.

GTK3 und GTK4 nennen jetzt beide Yaru. Der Dateivergleich mit den
Sicherungen bestätigt den Austausch von Breeze. Die Cursorform in
der laufenden Oberfläche bleibt ohne Sichtprüfung **NICHT PRÜFBAR**.

GNOME, GTK3 und GTK4 sind auf Ubuntu Sans 11 eingestellt. Fontconfig
findet Ubuntu Sans Regular und Ubuntu Mono Regular. Die globale
Monospace-Einstellung steht weiterhin auf Ubuntu Mono 13. Die
Detailansicht von Text in einem neu geöffneten GTK-Fenster ist
ohne aktuelle Aufnahme **NICHT PRÜFBAR**.

Die Nautilus-Aufnahme nach der Schriftumstellung zeigt weiterhin
Kali-Logo und dunkle beziehungsweise blaue Knopfgrafiken. Die lokale
Nautilus-UI-Ressource weist dem Hauptfenster die GTK-Klasse `view` zu.
Der CSS-Selektor wurde auf `window.view` korrigiert. Der Wechsel von
der installierten alten Fassung und die Rücknahme wurden an Kopien
geprüft. Die erneute Sichtprüfung steht aus. Die Aufnahme zeigt
persönliche Ordner und wurde nicht ins Projekt kopiert.

Der korrigierte Nautilus-Selektor ist in der lokalen GTK4-Datei
installiert. Beide Fensterstile stimmen mit den Projektvorlagen
überein. Die Rollback-Vorschau erkennt die Änderung.

Nach der Selektorkorrektur meldete der Benutzer weiterhin abweichende
Fensterfarben. Die GTK4-Ressource des installierten Yaru-dark enthält
neutrale Grautöne für Fenster und Inhaltsflächen. Für den Dunkelmodus
sind entsprechende Libadwaita-Farbvariablen am Nautilus-Fenster
vorbereitet. Die Aktualisierung und das Rollback wurden an Kopien
geprüft. Die gerenderte Darstellung steht aus.
[Yaru-Farbdefinitionen](https://github.com/ubuntu/yaru/blob/master/gtk/src/default/gtk-4.0/_colors.scss)

Die Nautilus-Farbkorrektur wurde lokal installiert. Die kombinierte
GTK4-Datei entspricht den Projektvorlagen. Die Rollback-Vorschau
erkennt die Änderung. Die Farben im neu geöffneten Fenster sind
ohne Aufnahme weiterhin **NICHT PRÜFBAR**.

Der Benutzer hat die dunklen Nautilus-Flächen visuell bestätigt.
Für die Fensterknöpfe übernimmt die nächste Fassung die Kreisgröße,
Abstände und Zustandskontraste aus dem installierten Yaru-GTK4-Stil.
Die Kali-Grafiken werden auch beim Überfahren mit der Maus
überschrieben. Der lokale GTK4-Parser hat die kombinierte Datei
akzeptiert. Die visuelle Prüfung der Knöpfe steht aus.

Die direkte Gegenüberstellung zeigt bei Nautilus Kreisflächen um alle
drei Symbole im Ruhezustand. Im aktiven Ptyxis-Fenster sind nur die
Symbole sichtbar. Nautilus war inaktiv, daher lässt sich der
Symbolkontrast nicht direkt vergleichen. Die nächste Korrektur
entfernt die Ruheflächen in Nautilus und behält die Rückmeldung bei
Mauskontakt. CSS-Parsing, Update und Rollback wurden an Kopien geprüft.
Die Aufnahme wurde wegen persönlicher Inhalte nicht übernommen.

Die Fassung mit transparenten Ruheflächen ist lokal installiert.
Nautilus- und Ptyxis-Regeln stimmen mit den Vorlagen überein.
Die Sichtprüfung nach dem erneuten Öffnen von Nautilus steht aus.

## Desktop nach den letzten Korrekturen

Die vom Benutzer bereitgestellte Aufnahme misst 1920 × 1080 px und
zeigt den Desktop ohne offene Fenster. Apps, Places und die
Leistungsanzeigen fehlen nun in der oberen Leiste. Uhr, Arbeitsplatz-
Anzeige und Systemstatus stehen an ähnlichen Positionen wie in der
Canonical-Abbildung. Ein zusätzliches Statussymbol bleibt sichtbar.

Der linke Dock-Rand wurde über die Farbänderung an mehreren
Bildzeilen bestimmt. Das Dock misst jetzt 72 px bzw. 3,75 % der
Bildbreite. Zuvor waren es 80 px bzw. 4,17 %. Die Referenz misst
134 px bzw. 3,49 % bei 3842 px Bildbreite. Die unbekannte
Referenzskalierung begrenzt den Vergleich auf die Bildproportionen.

**Leistenanordnung und Dock-Geometrie – NAHEZU IDENTISCH.**
**Gesamtansicht – ABWEICHEND.** GNOME-Punktraster, App-Auswahl,
Desktop-Symbole und die dunkle Variante des Hintergrunds unterscheiden
sich sichtbar. Die Aufnahme zeigt keine laufende Fensteraktion und
belegt daher weder den Tastaturstart von Ptyxis noch die Funktion
der Fenstersteuerung. Sie wurde wegen sichtbarer persönlicher
Dateinamen nicht in den Projektordner kopiert. [Canonical-Abbildung](references/ubuntu-26.04-lts-apps.png)

## Nach dem Neustart

Der Benutzer bestätigt den guten visuellen Zustand nach dem Neustart.
Das GNOME-Screenshot-Portal war aus Codex wegen des gesperrten
Sitzungsbusses nicht erreichbar. Ohne neue Aufnahme bleibt der
Vorher-Nachher-Bildvergleich **NICHT PRÜFBAR**.

## Light Mode

Die offizielle Hintergrunddatei wurde als Bild geprüft. Sie zeigt das
Resolute-Raccoon-Motiv in Auberginetönen und ist in GNOME für Light Mode
eingetragen. Der Screenshot-Aufruf aus der Sandbox scheiterte am Zugriff
auf den Sitzungsbus. Die laufende Light-Mode-Oberfläche und das gerenderte
Ptyxis-Terminal bleiben im Bildvergleich **NICHT PRÜFBAR**.

Der Benutzer bestätigt die sichtbare Terminaldarstellung im laufenden
Light Mode. Der nächste Vergleich betrifft die helle GNOME-Oberfläche
und ein frisch geöffnetes Nautilus-Fenster. Der erneute Portalaufruf
aus Codex scheiterte mit `Operation not permitted` am Sitzungsbus.

### Nautilus im Light Mode

Die Benutzeraufnahme zeigt eine Zweispaltenansicht mit weißem
Dateibereich, hellgrauer Seitenleiste und einer abgerundeten Pfadleiste.
Die Anordnung entspricht der Canonical-Referenz. Die Ordner sind hier
grau mit aubergine- bis orangefarbenem Rand. In der Referenz sind sie
vollflächig orange, und „Desktop“ trägt ein Monitor-Piktogramm. Auch
die Fensterknöpfe weichen ab. In der Referenz haben sie helle runde
Hintergründe. Die Benutzeraufnahme zeigt freie Symbole. Der Abschnitt
der Fensterkante und der gedämpfte Kontrast der Kopfleiste lassen
keinen belastbaren Vergleich von Schatten, Rundungen oder aktivem
Fensterzustand zu.

**Nautilus im Light Mode – ABWEICHEND.** Symbolgrößen und Spaltenzahl
wurden wegen unterschiedlicher Fensterbreiten und unbekannter
Referenzskalierung nicht als Abweichung gewertet. Die Benutzeraufnahme
enthält persönliche Dateinamen und wurde nicht ins Projekt übernommen.
Die Kali-Paketquellen bieten nur das bereits installierte
`yaru-theme-icon` 25.10.3-3. Die APT-Simulation fand kein Update.
Ein Direktabruf aus dem Ubuntu-Archiv scheiterte an der DNS-Auflösung
in der Sandbox. Es wurde keine Theme-Änderung angewendet.
[Canonical-Abbildung](references/ubuntu-26.04-lts-apps.png) · [Yaru-Upstream](https://github.com/ubuntu/yaru/issues/4419)

Für Nautilus sind dezente kreisförmige Ruheflächen im hellen Modus
vorbereitet. Die Regel verwendet die vorhandenen Yaru-Abmessungen
und lässt die Interaktionsfarben beim Überfahren und Drücken greifen.
Update, erneute Anwendung und bytegenaues Rollback wurden an einer
Kopie der aktiven GTK4-Datei geprüft. Die Sandbox sperrt Schreibzugriffe
auf die aktive Datei. Der Benutzer hat die Aktualisierung lokal
ausgeführt. `--check` bestätigte die aktive CSS-Datei bytegenau und
die Rollback-Vorschau erkennt sie. Aufnahme 03 entstand vor der
Änderung. Der Portalaufruf für Aufnahme 04 war aus Codex gesperrt.
Die danach bereitgestellte Aufnahme 04 zeigt weiterhin Fensterknöpfe
ohne Kreisflächen. Der Transparenz-Selektor für den inaktiven
Fensterzustand (`:backdrop`) hatte Vorrang vor der ersten hellen Regel.
Die zweite Fassung deckt beide Fensterzustände ab. Aktualisierung und
Rollback wurden an einer Kopie der ersten Fassung geprüft. Die
zweite Fassung ist lokal installiert und wurde vom Benutzer visuell
bestätigt. Die Wirkung ist auch in der unten beschriebenen Aufnahme sichtbar.
Das offizielle Archiv führt das Iconpaket 26.04.5.1ubuntu. Der Benutzer
hat das Paket lokal heruntergeladen.
[Ubuntu-Paketarchiv](https://archive.ubuntu.com/ubuntu/pool/main/y/yaru-theme/)

Die orangefarbenen Symbole aus dem Ubuntu-Paket sind im hellen Modus
aktiviert. GTK4-Auflösung und gespeicherte Symboltheme-Werte sind
geprüft. Die anschließende Benutzeraufnahme zeigt die orangefarbenen
Ordner mit den passenden Piktogrammen für Desktop, Dokumente,
Downloads, Musik und Bilder. In repräsentativen Ausschnitten der
einfarbigen Ordnerfront ist `#DA5B2A` in beiden Original-PNGs die
häufigste Farbe. Die Titelleiste zeigt alle drei hellen Kreisflächen
und das Fenster hat abgerundete Ecken. Unterschiede bleiben bei der
hellgrauen Seitenleiste und beim Kontrast der Titelleiste. Der
Aufnahmezustand und die Referenzskalierung sind teilweise unbekannt.

**Nautilus im Light Mode – NAHEZU IDENTISCH** für die verglichenen
Elemente. Die Benutzeraufnahme wurde wegen sichtbarer persönlicher
Inhalte nicht im Projekt abgelegt. Dock, Shell und Schnelleinstellungen
sind in dieser Aufnahme **NICHT PRÜFBAR**.

### Shell und Dock im Light Mode

Gespeichert sind ein festes, durchgehendes linkes Dock mit 40 px
Symbolgröße, voller Deckkraft, Papierkorb und App-Übersicht. Die
Canonical-Aufnahme zeigt orange aktive Schalter. GNOME meldet lokal
den Akzent `blue`. `desktop-optik.py --akzentfarbe` bereitet den
Wechsel auf GNOMEs `orange` samt Rücknahme im Projekt-Rollback vor.
Der Benutzer hat den Akzent lokal angewendet. Der gespeicherte Wert
`orange` und die Rücknahme-Vorschau wurden geprüft. Die Anzeige in
den Schnelleinstellungen bleibt ohne neue Aufnahme **NICHT PRÜFBAR**.

Die bereitgestellte Light-Mode-Aufnahme bestätigt das durchgehende,
deckende linke Dock. Es misst 72 px bei 1920 px Bildbreite, gegenüber
134 px bei 3842 px in der Canonical-Referenz. Papierkorb und laufende
Anwendungen sind sichtbar. Das Startsymbol zeigt das GNOME-Raster.
Die Referenz zeigt das Ubuntu-Logo. **Dock-Geometrie – NAHEZU
IDENTISCH.** Die Aufnahme enthält persönliche Bildschirminhalte und
wird nicht als Abschlussbeleg verlinkt. Das Menü der Schnelleinstellungen
ist nicht geöffnet.

Dash to Dock fragt in der normalen Benutzersitzung
`view-app-grid-user-symbolic` ab. Das helle Benutzertheme enthält unter
diesem Namen das originale Ubuntu-Symbol aus dem Resolute-Yaru-Paket.
GTK löst den neuen Namen bei 40 px über das Benutzertheme auf. Der
allgemeine GNOME-Rastername kommt weiterhin aus Yaru. Die Darstellung
im laufenden Dock wurde anschließend vom Benutzer bestätigt.
