# Code-Anmerkungen und Nachvollziehbarkeit

## Kommentarstandard

Kommentare, Docstrings, Linter-Anmerkungen und andere Annotationen im Code
werden ausschließlich auf Englisch geschrieben. Benutzeroberfläche und
Projektdokumentation bleiben deutsch.

Kommentare werden für folgende Fälle erwartet:

- Sicherheits- und Vertrauensgrenzen
- bewusst von Ubuntu abweichende Entscheidungen
- Kompatibilitätsbehandlung verschiedener GNOME-/Ptyxis-Versionen
- atomare Dateioperationen und Konflikterkennung
- Gründe für eine ungewöhnliche Reihenfolge

Selbsterklärende Zuweisungen und einfache Befehle benötigen keinen Kommentar.
Funktionsnamen und Variablen sollen den Ablauf bereits verständlich machen.

## Änderungsnachweis

Jede nutzerwirksame Änderung wird an vier Stellen nachvollziehbar:

1. Issue oder Aufgabenbeschreibung: Warum?
2. Code und gezielte Kommentare: Wie?
3. Test beziehungsweise Screenshot: Funktioniert es?
4. Changelog: Was ändert sich für Benutzer?

Für visuelle Bewertungen gelten ausschließlich `IDENTISCH`,
`NAHEZU IDENTISCH`, `ABWEICHEND` und `NICHT PRÜFBAR`.

