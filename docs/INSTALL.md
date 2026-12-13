# Install guide

## Requirements

| Requirement | Needed for | Notes |
|---|---|---|
| PowerShell 5.1+ | Installer scripts | Windows; PowerShell 7+ on macOS/Linux |
| Python 3.10+ | Optional local runtime (validator, board, store, replay, TUI, MCP) | The skill itself is plain Markdown and works without Python |
| Git | Cloning this repository | Not needed after install |

## Default destination

The installer copies the skill to:

```text
$HOME\.opencode\skills\portable-swarm
```

Use `-Destination` for another host, for example a Claude Code or VS Code skills
directory:

```powershell
.\installer\Install-PortableSwarm.ps1 -Destination "C:\path\to\skills\portable-swarm"
```

## Install a specific version

```powershell
.\installer\Install-PortableSwarm.ps1 -Version 1.0.0
```

The version must exist under `releases\<version>\` in this repository. The
installer refuses to overwrite an existing installation unless `-Force` is
given, and it verifies the SHA-256 checksum before extracting anything.

## Upgrade

```powershell
.\installer\Install-PortableSwarm.ps1 -Version <new-version> -Force
```

`-Force` removes the previous installation at that destination first. Back up
any local changes you made inside the installed folder.

## Uninstall

```powershell
.\installer\Uninstall-PortableSwarm.ps1
```

It asks for confirmation; `-Force` skips the prompt and `-Destination` targets a
non-default location.

## Manual install (no script)

```powershell
Expand-Archive releases\1.0.0\portable-swarm-1.0.0.zip C:\path\to\portable-swarm
```

Then point your host's skill settings at that folder.

## Troubleshooting

- **"Destination already exists"**: pass `-Force` (this replaces the folder) or
  choose another `-Destination`.
- **"Checksum mismatch"**: re-download or re-clone; do not install a corrupted
  payload.
- **Execution policy blocks the script**: run
  `powershell -ExecutionPolicy Bypass -File .\installer\Install-PortableSwarm.ps1`.
