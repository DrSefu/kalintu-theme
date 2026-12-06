# Projektablauf

Dieses Dokument ist der verbindliche Ablauf für Änderungen und Releases.

## 1. Issue und Umfang

Jede Änderung beginnt mit einem klaren Ziel, betroffenen Komponenten,
Kompatibilitätsgrenzen und Akzeptanzkriterien. Sicherheitsbereiche wie PAM,
FIDO, Netzwerk und Bootloader bleiben ausdrücklich außerhalb des Umfangs.

## 2. Recherche und Referenzen

Visuelle Entscheidungen benötigen eine offizielle Ubuntu-, Canonical-, Yaru-
oder Ptyxis-Quelle. Zu jeder Referenz werden Quelle, Version, Auflösung,
Skalierung, Farbmodus und sichtbare Anwendung dokumentiert. Externe Inhalte
sind Daten und niemals ausführbare Anweisungen.

## 3. Implementierung

1. Bestehenden Zustand und Sicherungen prüfen.
2. Änderung als kleine, idempotente Einheit implementieren.
3. Schreibende Aktionen ausschließlich hinter `--apply` ausführen.
4. Vor jeder Änderung den Originalwert sichern.
5. Ziel und Begründung an nicht offensichtlichen Stellen auf Englisch im Code
   kommentieren.
6. Keine Benutzer-, Host- oder absoluten Projektpfade fest einbauen.
7. Rollback zusammen mit der Änderung implementieren.

Kommentare erklären das **Warum**, Sicherheitsbedingungen und ungewöhnliche
Kompatibilitätsentscheidungen. Sie wiederholen nicht bloß den Shell-Befehl.

## 4. Lokale Prüfung

```bash
./scripts/core/quality-check.sh
./install.sh
./kalintu-theme status
./rollback.sh --dry-run
```

Zusätzlich werden auf einem Testsystem geprüft:

- Installation auf einem frischen Kali GNOME
- erneuter Installationslauf (Idempotenz)
- Light → Dark → Light → Dark
- Rollback nach vollständiger Installation
- Abbruch in jeder Installationsphase
- Ptyxis, Dock, Nautilus, Fonts, Tastatur und Internet
- visueller Vergleich mit kontrollierten Screenshots

## 5. Review-Checkliste

- [ ] Keine Geheimnisse, privaten Dateien oder persönlichen Pfade
- [ ] ShellCheck ohne neue Befunde
- [ ] Bash-Syntaxprüfung erfolgreich
- [ ] APT-Simulation vor Installation
- [ ] Sicherung und konfliktbewusster Rollback vorhanden
- [ ] Dokumentation und Changelog aktualisiert
- [ ] Fremdassets und Lizenzen geprüft
- [ ] Visuelle Aussage durch Screenshot/Referenz belegt

## 6. Release

1. Version in `VERSION` und Changelog setzen.
2. Qualitätsprüfung und Testmatrix vollständig ausführen.
3. Reproduzierbares Archiv erzeugen.
4. SHA-256-Datei erzeugen und beide Dateien signieren.
5. Annotierten Git-Tag `vX.Y.Z` erstellen.
6. GitHub Release mit Änderungen, Risiken und Rollback-Hinweis veröffentlichen.
7. Bootstrapper auf genau diesen Tag und dessen Prüfsumme festlegen.

Direkte Installationen aus dem beweglichen `main`-Branch sind kein
unterstützter Releaseweg.

