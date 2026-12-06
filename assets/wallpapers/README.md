# Kalintu-Wallpaper

Dieses Verzeichnis enthält die portablen Quelldateien der dynamischen
Hintergründe:

- `light-01.png` und `light-02.png`: heller Desktopmodus
- `dark-01.png` und `dark-02.png`: dunkler Desktopmodus

Alle vier Dateien wurden am 4. Dezember 2026 vom Projektinhaber lokal
bereitgestellt. Sie sind sRGB-PNGs mit 1672 × 941 Pixeln. Vor einer
öffentlichen Veröffentlichung muss der Projektinhaber die Lizenz- und
Weitergaberechte bestätigen.

`scripts/wallpapers/playlist.sh --generate` erzeugt aus diesen Dateien zwei
GNOME-XML-Playlists. Die generierten XML-Dateien werden nicht versioniert, da
sie den absoluten Installationspfad enthalten. Pro Bild gelten 570 Sekunden
Standzeit und 30 Sekunden native Überblendung; ein Wechsel beginnt damit alle
zehn Minuten.
