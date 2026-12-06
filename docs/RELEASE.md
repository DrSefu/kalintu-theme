# Release-Anleitung

## Voraussetzungen

- Alle Punkte aus der Testmatrix in `PROJECT-WORKFLOW.md` sind erfüllt.
- `VERSION` enthält eine stabile SemVer-Version ohne `-dev`.
- `CHANGELOG.md` beschreibt Änderungen, bekannte Grenzen und Migration.
- Fremdassets wurden auf Redistribuierbarkeit geprüft.

## Archiv erzeugen

Vom übergeordneten Verzeichnis aus:

```bash
version=$(<kalintu-theme/VERSION)
tar --sort=name --owner=0 --group=0 --numeric-owner \
  --mtime="@$SOURCE_DATE_EPOCH" \
  --exclude='.git' --exclude='backups' --exclude='screenshots' \
  -czf "kalintu-theme-$version.tar.gz" kalintu-theme
sha256sum "kalintu-theme-$version.tar.gz" \
  > "kalintu-theme-$version.tar.gz.sha256"
```

Das Archiv wird anschließend erneut entpackt und in einer frischen
Kali-GNOME-VM mit `./install.sh` sowie `./install.sh --apply` geprüft.

## GitHub

1. Annotierten Tag `v$version` erstellen.
2. Archiv und SHA-256-Datei an ein GitHub Release anhängen.
3. Release Notes mit unterstützten Kali-/GNOME-Versionen veröffentlichen.
4. Bootstrapper erst danach auf die unveränderliche Release-URL und Prüfsumme
   aktualisieren.

