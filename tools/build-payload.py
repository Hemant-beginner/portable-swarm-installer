#!/usr/bin/env python3
"""Build a deterministic release payload for portable-swarm.

Usage (from the installer repository root):
    python tools/build-payload.py --source <portable-swarm project> --version 1.0.0

Writes releases/<version>/portable-swarm-<version>.zip with sorted entries,
excluding version-control, coordination, cache and lock files.
"""
from __future__ import annotations

import argparse
import re
import sys
import zipfile
from pathlib import Path

EXCLUDED_DIRS = {
    ".git", ".swarm", "release-repo", "__pycache__", ".venv", "venv",
    "dist", "build", ".pytest_cache",
}
EXCLUDED_SUFFIXES = {".pyc", ".pyo", ".lock"}
EXCLUDED_NAMES = {".gitignore", ".gitattributes"}
# Internal working documents (audit and integration reports) are not part of
# the public installer payload: they contain machine-specific paths and
# internal build notes. They stay in the private project repository.
EXCLUDED_RELATIVE = {
    "references/review-v05.md",
    "references/security-audit-v05.md",
    "references/review-v1.md",
    "references/security-audit-v1.md",
    "references/integration-report-v1.md",
}
VERSION_RE = re.compile(r"^\d+\.\d+\.\d+$")


def collect(source: Path) -> list[Path]:
    files: list[Path] = []
    for path in source.rglob("*"):
        if not path.is_file():
            continue
        rel = path.relative_to(source)
        if any(part in EXCLUDED_DIRS for part in rel.parts):
            continue
        if path.suffix in EXCLUDED_SUFFIXES or rel.name in EXCLUDED_NAMES:
            continue
        if rel.as_posix() in EXCLUDED_RELATIVE:
            continue
        files.append(rel)
    return sorted(files, key=lambda p: p.as_posix())


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", required=True, help="portable-swarm project root")
    parser.add_argument("--version", required=True, help="major.minor.patch")
    parser.add_argument("--out", default=None, help="output dir (default: releases/<version>)")
    args = parser.parse_args(argv)

    if not VERSION_RE.match(args.version):
        print(f"error: invalid version {args.version!r} (expected major.minor.patch)", file=sys.stderr)
        return 2
    source = Path(args.source).resolve()
    if not (source / "SKILL.md").is_file():
        print(f"error: {source} does not look like the portable-swarm project (no SKILL.md)", file=sys.stderr)
        return 1

    repo_root = Path(__file__).resolve().parents[1]
    out_dir = Path(args.out) if args.out else repo_root / "releases" / args.version
    out_dir.mkdir(parents=True, exist_ok=True)
    zip_path = out_dir / f"portable-swarm-{args.version}.zip"

    files = collect(source)
    with zipfile.ZipFile(zip_path, "w", compression=zipfile.ZIP_DEFLATED) as archive:
        for rel in files:
            archive.write(source / rel, rel.as_posix())

    print(f"wrote {zip_path} ({len(files)} files)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
