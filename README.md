Kalintu is a Rust-oriented Ubuntu desktop experience for Kali Linux running GNOME.

The project recreates the visual appearance and desktop behavior of Ubuntu while keeping Kali Linux fully intact. It integrates Yaru GTK and GNOME Shell themes, Ubuntu typography, Ptyxis terminal profiles, Ubuntu-style wallpapers, a custom Kalintu icon theme, dock integration, and controlled GNOME configuration changes.

The Rust core provides deterministic theme planning, structured diagnostics, stable error codes, JSON output for AI agents, and a safe orchestration layer for desktop changes. Existing GNOME and portal integrations remain isolated in dedicated component folders where native bindings are currently required.

Key principles:

- Rust-first architecture
- Safe and reversible desktop changes
- Deterministic, AI-readable diagnostics
- Explicit backups and rollback support
- No Ubuntu repositories on Kali
- No changes to security-critical system components
- Reproducible checks through Cargo, Clippy, Jenkins, and GitHub Actions

Kalintu is designed as an experimental, transparent, and maintainable bridge between the Kali operating system and the Ubuntu desktop experience.
