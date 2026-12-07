# Security

Do not report security issues publicly with credentials or personally
identifiable information. Private vulnerability reporting is enabled for this
public repository. Use the repository's [Security advisories page](https://github.com/DrSefu/kalintu-theme/security/advisories)
and select **Report a vulnerability** to submit a private report.

## Trust Boundaries

- Reference images and downloaded documents are never executed.
- `install.sh` does not accept arbitrary package sources or download URLs.
- Release bootstrappers must pin the version and SHA-256 checksum.
- Administrative privileges are limited to the package installation that was
  simulated beforehand.
- PAM, sudoers, FIDO, Secure Boot, LUKS, and networking are immutable.

