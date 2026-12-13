# portable-swarm installer releases

Public release payloads and installers for **portable-swarm**: a portable
multi-agent coding workflow skill with an optional local runtime.

- **Latest release:** 1.0.0
- **This repository ships installers only** - the skill and runtime source live in the main `portable-swarm` project repository.
- **License:** MIT

## Install

Requires PowerShell 5.1+ (Windows) or PowerShell 7+ (macOS/Linux).

```powershell
git clone <this-repository> portable-swarm-installer
cd portable-swarm-installer
.\installer\Install-PortableSwarm.ps1
```

Default destination: `$HOME\.opencode\skills\portable-swarm`.
Use `-Destination <path>` for another host and `-Force` to replace an existing
installation. The installer verifies the payload checksum before extracting.

## Releases

| Version | Date | Payload | Notes |
|---|---|---|---|
| 1.0.0 | 2026-12-13 | `releases/1.0.0/portable-swarm-1.0.0.zip` | [release notes](releases/1.0.0/RELEASE-NOTES.md) |

Releases are batched per `major.minor.patch`: every version gets its own
`releases/<version>/` folder (payload, `SHA256SUMS.txt`, release notes) and a
`v<version>` git tag. Future versions are added as new folders, never by
rewriting an old payload.

## Verify

```powershell
Get-Content releases\1.0.0\SHA256SUMS.txt
Get-FileHash -Algorithm SHA256 releases\1.0.0\portable-swarm-1.0.0.zip
```

See [docs/VERIFY.md](docs/VERIFY.md) for the full check, including a smoke run.

## Uninstall

```powershell
.\installer\Uninstall-PortableSwarm.ps1
```

## Layout

```text
.
├── installer/              # Install and uninstall scripts
├── releases/<version>/     # Versioned release batch: payload, checksums, notes
├── tools/                  # build-payload.py (reproducible packaging)
├── docs/                   # Install, verify and releasing guides
├── CHANGELOG.md
├── VERSION
└── LICENSE
```

## Documentation

- [docs/INSTALL.md](docs/INSTALL.md) - requirements, destinations, upgrade and uninstall
- [docs/VERIFY.md](docs/VERIFY.md) - checksum and smoke verification
- [docs/RELEASING.md](docs/RELEASING.md) - how a new `major.minor.patch` batch is cut
- [CHANGELOG.md](CHANGELOG.md) - release history

## License

MIT - see [LICENSE](LICENSE).
