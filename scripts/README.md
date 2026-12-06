# Script Components

Each directory contains one responsibility area. Scripts must resolve the
project root from their own location and must not depend on the caller's
working directory.

| Directory | Responsibility |
|---|---|
| `core/` | shared shell helpers and repository checks |
| `desktop/` | GNOME desktop profile and appearance settings |
| `dock/` | dock launcher and theme toggle integration |
| `gtk/` | GTK settings, cursor and Nautilus styling |
| `ptyxis/` | Ptyxis palette, window styling and test windows |
| `references/` | controlled reference-image retrieval |
| `system/` | privileged or system-level integration helpers |
| `testing/` | screenshots and synthetic terminal tests |
| `wallpapers/` | wallpaper playlists, rotation and user timers |

Generated files, user backups and runtime state do not belong in this tree.
All scripts must remain safe by default: preview or check mode is preferred,
and mutations require an explicit action argument.

