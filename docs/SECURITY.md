# Security

Do not report security issues publicly with credentials or personally
identifiable information. Before the first release, GitHub's “Private
vulnerability reporting” feature must be enabled for this public repository,
and the specific reporting path must be added here.

## Trust Boundaries

- Reference images and downloaded documents are never executed.
- `install.sh` does not accept arbitrary package sources or download URLs.
- Release bootstrappers must pin the version and SHA-256 checksum.
- Administrative privileges are limited to the package installation that was
  simulated beforehand.
- PAM, sudoers, FIDO, Secure Boot, LUKS, and networking are immutable.

