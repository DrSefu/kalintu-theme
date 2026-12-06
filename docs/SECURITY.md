# Sicherheit

Sicherheitsprobleme bitte nicht als öffentliches Issue mit Zugangsdaten oder
personenbezogenen Informationen melden. Für ein öffentliches Repository muss
vor dem ersten Release die GitHub-Funktion „Private vulnerability reporting“
aktiviert und hier der konkrete Meldeweg ergänzt werden.

## Vertrauensgrenzen

- Referenzbilder und heruntergeladene Dokumente werden niemals ausgeführt.
- `install.sh` akzeptiert keine beliebigen Paketquellen oder Download-URLs.
- Release-Bootstrapper müssen Version und SHA-256 fest vorgeben.
- Administrative Rechte gelten ausschließlich für die vorab simulierte
  Paketinstallation.
- PAM, sudoers, FIDO, Secure Boot, LUKS und Netzwerk sind unveränderlich.

