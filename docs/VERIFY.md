# Verify a release

Three levels, cheapest first.

## 1. Checksum

```powershell
Get-Content releases\1.0.0\SHA256SUMS.txt
Get-FileHash -Algorithm SHA256 releases\1.0.0\portable-swarm-1.0.0.zip
```

The two hashes must match. The installer performs this check automatically.

## 2. Installed files

```powershell
Get-Content "$HOME\.opencode\skills\portable-swarm\VERSION"
```

Expected: `1.0.0`.

## 3. Smoke run

```powershell
cd "$HOME\.opencode\skills\portable-swarm"
python scripts\swarm.py demo --state-dir "$env:TEMP\swarm-demo"
```

Expected: a board ending with `State: completed` and a `run.completed` event,
then:

```powershell
python scripts\swarm.py status --run-id <run-id> --state-dir "$env:TEMP\swarm-demo" --json
```

## 4. Full test suite (developers)

```powershell
cd "$HOME\.opencode\skills\portable-swarm"
python -m unittest discover -s tests -v
```

Expected: `OK` with one expected POSIX-only skip on Windows. The
`test_case_sensitive_on_posix` test is skipped by design on Windows.
