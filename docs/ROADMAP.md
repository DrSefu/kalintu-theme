# Roadmap zum ersten öffentlichen Release

## Erledigt

- [x] Portables XDG-Verzeichnislayout
- [x] Nicht schreibender Standardlauf
- [x] APT-Simulation und Kali-Prüfung
- [x] Persistente, geprüfte Sicherungen
- [x] Portabler Rollback-Marker
- [x] Projekt-, Sicherheits- und Release-Dokumentation
- [x] CI und Issue-/PR-Vorlagen

## Vor `v0.1.0` erforderlich

- [ ] GitHub-Organisation beziehungsweise Besitzer und Repository-URL festlegen
- [ ] Lizenzstatus aller mitgelieferten Referenzbilder und Yaru-Dateien prüfen
- [ ] Installer auf einer frischen Kali-GNOME-VM ausführen
- [ ] Installationsabbruch nach jeder Phase testen
- [ ] Idempotenten zweiten Installationslauf definieren und testen
- [ ] Vollständigen Rollback in einer frischen VM testen
- [ ] GNOME 50 und 51 als getrennte Kompatibilitätsfälle bewerten
- [ ] ShellCheck in der Entwicklungsumgebung ausführen
- [ ] Screenshots ohne private Inhalte erstellen und visuell abnehmen
- [ ] Stabile Version setzen, Archiv bauen, signieren und veröffentlichen
- [ ] Releasegebundenen Bootstrapper mit fester Prüfsumme erstellen

Ein öffentlich beworbener `curl | bash`-Befehl wird erst nach Abschluss dieser
Liste freigegeben.

