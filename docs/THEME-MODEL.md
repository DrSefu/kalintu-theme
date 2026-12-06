# Theme-Modell

## Verbindliche Zuordnung

GTK, GNOME Shell und Icon-Themes werden über ihre konfigurierten Namen
aufgelöst. Verzeichnisnamen allein stellen keine Beziehung zwischen Light und
Dark her.

| Komponente | Light | Dark | Verknüpfung |
|---|---|---|---|
| GTK | `Yaru` | `Yaru-dark` | Zwei getrennte GTK-Theme-Namen |
| GNOME Shell | `Yaru` | `Yaru-dark` | Shell-Theme-Setting |
| Icons | `Kalintu` | `Kalintu` | Ein Theme für beide Modi |
| Icon-Fallback | `Yaru` | `Yaru` | `Inherits=Yaru` in `index.theme` |
| Cursor | `Yaru` | `Yaru` | Kein eigener `Kalintu-dark`-Cursor |

## GTK-Auflösung

GTK verwendet den konfigurierten `gtk-theme-name` und sucht darunter die
passende GTK-Version. Der Dark-Modus wird bei Yaru über den separaten Namen
`Yaru-dark` abgebildet. Eine künstliche Umbenennung in `Kalintu-dark` wäre
deshalb falsch und würde die Ubuntu-Kompatibilität verschlechtern.

## Icon-Auflösung

`assets/icons/Kalintu/index.theme` ist die relevante Manifest-Datei. Sie
enthält:

```ini
[Icon Theme]
Name=Kalintu
Inherits=Yaru
```

Kalintu überschreibt damit nur die projektspezifischen Ordnersymbole. Alle
anderen Symbole werden über den XDG-Icon-Theme-Fallback aus Yaru geladen. Der
Icon-Name bleibt in beiden Modi exakt `Kalintu`.

## Rust-Vertrag

`ThemePlan::for_mode` muss diese Zuordnung als einzige Quelle der Moduslogik
verwenden. Der spätere GNOME-Adapter darf keine Ordnernamen ableiten und keine
zweite Dark-Icon-Variante erzeugen. Vor dem Schreiben soll er prüfen, dass
`Kalintu/index.theme` vorhanden ist und `Inherits=Yaru` enthält.

## Quellen

- [GTK Settings: `gtk-theme-name`](https://docs.gtk.org/gtk4/class.Settings.html)
- [GTK theme lookup and variants](https://gnome.pages.gitlab.gnome.org/gtk/gtk4/class.CssProvider.html)
- [GTK dark-theme behavior](https://gnome.pages.gitlab.gnome.org/gtk/gtk4/property.Settings.gtk-application-prefer-dark-theme.html)
- [Ubuntu Yaru upstream](https://github.com/ubuntu/yaru)

