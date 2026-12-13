# Releasing a new batch

Every release is a self-contained batch named `major.minor.patch`:

```text
releases/<version>/
├── portable-swarm-<version>.zip
├── SHA256SUMS.txt
└── RELEASE-NOTES.md
```

## Steps

1. **Bump the source project.** In the `portable-swarm` project, update
   `VERSION` and `CHANGELOG.md`, and make sure the release gate passes:

   ```powershell
   python scripts\check_release.py
   ```

2. **Build the payload** from this repository:

   ```powershell
   python tools\build-payload.py --source <path-to-portable-swarm> --version <version>
   ```

   The tool writes `releases\<version>\portable-swarm-<version>.zip` with a
   deterministic file order and excludes `.git`, `.swarm`, `release-repo`,
   caches and lock files.

3. **Write the checksums and notes.**

   ```powershell
   Get-FileHash -Algorithm SHA256 releases\<version>\portable-swarm-<version>.zip |
     ForEach-Object { "$($_.Hash.ToLower())  portable-swarm-<version>.zip" } |
     Set-Content releases\<version>\SHA256SUMS.txt
   ```

   Add `RELEASE-NOTES.md` (what changed, who should upgrade, known issues).

4. **Update metadata.** Append a `CHANGELOG.md` entry and set `VERSION` to the
   new version.

5. **Tag and publish.**

   ```powershell
   git add -A
   git commit -m "release: <version>"
   git tag -a "v<version>" -m "portable-swarm installer <version>"
   git push origin main --tags
   ```

Old batches are immutable: never rewrite a published payload or checksum.
