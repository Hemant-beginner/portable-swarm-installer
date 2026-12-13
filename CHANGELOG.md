# Changelog

All notable changes to the installer releases are documented here.
Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
versioning: [Semantic Versioning](https://semver.org/).

## [1.0.0] - 2026-12-13

### Added
- Initial public installer release for portable-swarm 1.0.0.
- `installer/Install-PortableSwarm.ps1` with checksum verification, custom
  destination and explicit `-Force` replacement.
- `installer/Uninstall-PortableSwarm.ps1` with confirmation.
- Versioned payload batch `releases/1.0.0/`: `portable-swarm-1.0.0.zip`,
  `SHA256SUMS.txt` and release notes.
- `tools/build-payload.py` for reproducible packaging.
- Install, verify and releasing documentation.
