# portable-swarm 1.0.0 - installer release notes

- **Release date:** 2026-12-13
- **Project version:** 1.0.0
- **Payload:** `portable-swarm-1.0.0.zip` (verified by `SHA256SUMS.txt`)

## What is included

- The portable-swarm skill contract (`SKILL.md`) with 9 role presets.
- The stdlib-only runtime: manifest validator, path-ownership guard,
  append-only event log with redaction, deterministic board, run store,
  replay engine, keyboard-only TUI and the stdio MCP server.
- Adapters: OpenCode (verified capability profile) and Claude Code
  (documented profile, unverified on a live install), plus the host
  capability matrix and compatibility policy.
- Static webview board and graph view.
- Documentation (`README.md`, `references/`, `DECISIONS.md`) and the full
  test suite (604 tests).

## Requirements

- PowerShell 5.1+ for the installer.
- Python 3.10+ only if you want the local runtime; the skill itself is
  Markdown.

## Install

```powershell
.\installer\Install-PortableSwarm.ps1
```

## Verification

See `docs/VERIFY.md`. The payload hash is in `SHA256SUMS.txt` next to this file.

## Known limitations

- Claude Code capabilities are unverified (reported as `unknown (false)`).
- Approvals are scoped but replayable until a dispatcher enforces
  consumption (tracked for 1.0.1).
- The POSIX file-locking branch is implemented but untested on this
  Windows-built release.

## License

MIT - see the repository `LICENSE`.
