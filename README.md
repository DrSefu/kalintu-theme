# Kalintu Theme - The Ubuntu Look & Feel for Kali Linux

![Rust](https://img.shields.io/badge/Built_with-Rust-DEA584?style=flat-square&logo=rust&logoColor=white)
![Kali Linux](https://img.shields.io/badge/Platform-Kali_Linux-557C94?style=flat-square&logo=kalilinux&logoColor=white)
![GNOME](https://img.shields.io/badge/Desktop-GNOME-4A86CF?style=flat-square&logo=gnome&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)
![Status](https://img.shields.io/badge/Status-Release_Preparation-orange?style=flat-square)
![Release](https://img.shields.io/github/v/release/DrSefu/kalintu-theme?style=flat-square)

**The elegance of Ubuntu. The capabilities of Kali Linux.**

A modern, Rust-first desktop customization framework that brings the Ubuntu desktop experience to Kali Linux - without compromising its underlying operating system, functionality, or security architecture.

[Features](#features) · [Quick Start](#quick-start) · [Architecture](#architecture) · [Security](#security) · [Development](#development) · [Roadmap](#roadmap)

---

## Desktop Experience

Kalintu transforms the visual appearance and desktop behavior of Kali Linux running GNOME into a cohesive, Ubuntu-inspired environment.

From typography and window styling to wallpapers, terminal profiles, and desktop interactions, Kalintu aims to deliver a consistent desktop experience rather than simply applying a collection of themes.

### Light & Dark Mode

| Light Mode | Dark Mode |
|---|---|
| ![Kalintu Light Mode](docs/screenshots/light-mode.png) | ![Kalintu Dark Mode](docs/screenshots/dark-mode.png) |

Both appearance modes feature dedicated wallpapers, coordinated colors, consistent iconography, and integrated desktop styling.

## Features

| Component | Implementation |
|---|---|
| Desktop Environment | GNOME |
| GTK Theme | Yaru |
| GNOME Shell | Ubuntu-inspired styling |
| Typography | Ubuntu font family |
| Iconography | Custom Kalintu icon theme |
| Terminal | Customized Ptyxis profiles |
| Dock | Ubuntu-style desktop integration |
| Appearance | Light, dark, and device modes |
| Wallpapers | Automatic, mode-aware rotation |
| Core Architecture | Rust-first |
| Diagnostics | Structured JSON and stable error codes |
| Configuration | Controlled, transactional changes |
| Recovery | Backup and rollback support |

## Design Philosophy

Kalintu follows five fundamental principles:

- **Consistency:** A coherent visual identity across desktop components.
- **Performance:** Minimal runtime overhead and unnecessary background processes.
- **Safety:** Controlled, transparent, and reversible desktop modifications.
- **Maintainability:** Modular architecture and clearly defined component boundaries.
- **Transparency:** Deterministic behavior and structured, machine-readable diagnostics.

Kalintu changes how Kali Linux looks and feels - not what Kali Linux is.

## System Requirements

| Requirement | Target |
|---|---|
| Operating System | Kali Linux |
| Desktop Environment | GNOME |
| Package Manager | APT |
| Init System | systemd |
| Session | Active GNOME user session |
| Build Environment | Rust and Cargo for Rust development |

Other Linux distributions and desktop environments are outside the currently defined support scope.

## Quick Start

### 1. Clone the Repository

```bash
git clone https://github.com/DrSefu/kalintu-theme.git
cd kalintu-theme
```

### 2. Preview the Installation

```bash
./install.sh
```

By default, the installer operates in preview mode. It displays the planned changes without modifying the system.

### 3. Apply the Desktop Profile

```bash
./install.sh --apply
```

Package installation and desktop configuration require explicit activation.

> Kalintu is currently in release preparation. Installation on production or security-critical systems is not recommended until the first stable release has been validated.

## Command-Line Interface

Kalintu provides a dedicated CLI for managing the desktop experience.

```bash
theme status
theme dark
theme light
theme device
theme toggle
theme rollback
```

| Command | Description |
|---|---|
| `theme status` | Display the current configuration status |
| `theme dark` | Activate dark mode |
| `theme light` | Activate light mode |
| `theme device` | Follow the device appearance preference |
| `theme toggle` | Switch between light and dark mode |
| `theme rollback` | Restore the previous desktop configuration |

## Architecture

Kalintu is built around a modular, Rust-first architecture that separates configuration planning from desktop-specific implementation.

```text
User / CLI / AI Agent
         |
         v
   Rust Orchestrator
         |
         +-- Theme Planning
         +-- Configuration Validation
         +-- Structured Diagnostics
         |
         v
 Transactional Desktop Adapter
         |
         +-- GNOME Shell
         +-- GTK / Yaru
         +-- GSettings
         +-- Desktop Portals
         +-- Wallpapers
         +-- Terminal Profiles
         |
         v
     GNOME Session
```

The Rust core provides:

- Deterministic theme planning
- Stable error codes
- Structured JSON diagnostics
- Controlled orchestration
- Explicit component boundaries

Desktop-specific GNOME and portal integrations remain isolated in dedicated components where native bindings are currently required.

This architecture enables independent testing, predictable behavior, and gradual migration of additional components to Rust.

Further technical details are available in [docs/RUST.md](docs/RUST.md).

## Wallpaper Engine

Kalintu includes four custom wallpapers designed around a consistent visual identity.

- Two light-mode wallpapers
- Two dark-mode wallpapers
- Automatic rotation every ten minutes
- Appearance-aware wallpaper selection
- Native GNOME transitions

A lightweight systemd user timer updates the wallpaper PNG URIs. GNOME handles the visible transitions natively.

No additional persistent background service is required.

Wallpaper assets are located in:

```text
assets/wallpapers/
```

## Security

Security and system integrity are fundamental design requirements.

Kalintu does not attempt to modify or replace the security architecture of Kali Linux.

### Security Boundaries

| Component | Modified by Kalintu |
|---|---|
| GNOME appearance | Yes |
| GTK themes | Yes |
| Desktop icons | Yes |
| Wallpapers | Yes |
| User desktop preferences | Yes |
| Network configuration | No |
| PAM authentication | No |
| FIDO2 authentication | No |
| sudoers configuration | No |
| Bootloader | No |
| Disk encryption | No |
| Ubuntu package repositories | No |
| Automatic system reboot | No |

### Installation Security

- Preview mode is enabled by default.
- Package installation requires explicit activation.
- APT installations are preceded by a simulation.
- Packages are obtained exclusively from configured Kali repositories.
- Configuration backups use restrictive filesystem permissions.
- Rollback restores only settings that still match values applied by Kalintu.
- Existing user modifications are not blindly overwritten.

### Supply Chain Security

The planned release security standard includes:

- Cryptographically signed Git commits
- Signed Git tags
- OpenPGP-signed release artifacts
- SHA-256 integrity verification
- Dependency auditing
- Automated security checks
- Software Bill of Materials (SBOM)
- Version-pinned installation bootstrapper

Unverified remote script execution using `curl | bash` is not recommended.

## Backup & Recovery

Desktop configuration changes are designed to be reversible.

To initiate a rollback:

```bash
theme rollback
```

The rollback mechanism is intended to restore project-managed settings while preserving unrelated modifications made by the user.

Recovery behavior must be validated before the first stable release.

## Development

Kalintu uses a Cargo workspace for its Rust components.

The `kalintu-diagnostics` crate provides deterministic, AI-readable diagnostics without external dependencies.

### Code Formatting

```bash
cargo fmt --check
```

### Compilation

```bash
cargo check --workspace --all-targets --all-features
```

### Automated Tests

```bash
cargo test --workspace --all-features
```

### Static Analysis

```bash
cargo clippy --workspace --all-targets --all-features -- -D warnings
```

### Structured Diagnostics

```bash
cargo run -p kalintu-diagnostics -- --json
```

### Development Standards

The project aims to maintain:

- Consistent Rust coding standards
- Automated unit and integration tests
- Strict compiler and Clippy validation
- Deterministic diagnostic output
- Reproducible development workflows
- Documented architectural decisions
- Security-focused code reviews

## AI-Ready Diagnostics

Kalintu is designed to support both human operators and AI-assisted development workflows.

Structured diagnostics provide a foundation for:

- Automated troubleshooting
- Configuration validation
- AI-assisted debugging
- CI/CD integration
- Machine-readable status reporting
- Future automation interfaces

Diagnostic output is intended to remain deterministic, documented, and independent of presentation-layer formatting.

## Roadmap

### Foundation

- [x] Establish project architecture
- [x] Prepare Cargo workspace
- [x] Implement structured Rust diagnostics
- [x] Implement desktop orchestration
- [x] Integrate Ubuntu-inspired desktop assets
- [x] Implement light and dark appearance modes
- [x] Implement wallpaper rotation

### Release Preparation

- [ ] Validate installation on a clean Kali GNOME system
- [ ] Validate complete rollback behavior
- [ ] Test installation failure recovery
- [ ] Establish automated CI/CD validation
- [ ] Complete dependency and security audits
- [ ] Generate release checksums
- [ ] Sign release artifacts
- [ ] Generate Software Bill of Materials
- [ ] Validate third-party asset licenses
- [ ] Publish the first public release

### Future Development

- [ ] Expand native Rust implementation
- [ ] Improve diagnostic capabilities
- [ ] Expand automated desktop integration tests
- [ ] Improve installation and recovery workflows
- [ ] Evaluate reproducible release builds
- [ ] Expand desktop customization options

## Project Status

**Current stage: Release Preparation**

Kalintu is experimental and under active development.

The Rust orchestrator can generate theme plans and invoke the existing transactional desktop adapter. Actual GNOME configuration changes must be applied within an active user session.

The first stable release requires successful validation on a fresh Kali Linux installation running GNOME.

No production-readiness or complete compatibility claims are made at this stage.

## Documentation

Technical architecture, implementation details, development workflows, and release requirements are available in the [docs/](docs/) directory.

## Contributing

Contributions, bug reports, architectural suggestions, and reproducible test results are welcome.

Security, reversibility, maintainability, and compatibility with Kali Linux take priority over purely visual improvements.

## License

The Kalintu project source code is released under the MIT License.

Third-party trademarks, fonts, themes, screenshots, wallpapers, and external assets remain subject to their respective licenses.

Assets that cannot legally be redistributed are excluded from release archives.

## Disclaimer

Kalintu is an independent open-source project and is not officially affiliated with Kali Linux, OffSec, Ubuntu, or Canonical.

---

**KALINTU THEME**

*Built for Kali. Inspired by Ubuntu. Engineered in Rust.*
