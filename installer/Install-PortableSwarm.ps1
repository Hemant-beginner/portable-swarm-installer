<#
.SYNOPSIS
Installs portable-swarm from this repository's release payload.

.DESCRIPTION
Verifies the payload checksum, then extracts the versioned payload to a
destination directory. Refuses to overwrite an existing installation unless
-Force is given.

.PARAMETER Version
Release version to install (must exist under releases\<version>). Default: 1.0.0.

.PARAMETER Destination
Install directory. Default: $HOME\.opencode\skills\portable-swarm.

.PARAMETER Force
Replace an existing installation at the destination.

.EXAMPLE
.\installer\Install-PortableSwarm.ps1

.EXAMPLE
.\installer\Install-PortableSwarm.ps1 -Version 1.0.0 -Destination C:\skills\portable-swarm -Force
#>
param(
    [string]$Version = "1.0.0",
    [string]$Destination = (Join-Path $HOME ".opencode\skills\portable-swarm"),
    [switch]$Force
)

$ErrorActionPreference = "Stop"

$RepoRoot = Split-Path -Parent $PSScriptRoot
$Payload = Join-Path $RepoRoot "releases\$Version\portable-swarm-$Version.zip"
$Checksums = Join-Path $RepoRoot "releases\$Version\SHA256SUMS.txt"

if (-not (Test-Path -LiteralPath $Payload)) {
    throw "Release payload not found: $Payload"
}

$ActualHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $Payload).Hash.ToLowerInvariant()
if (Test-Path -LiteralPath $Checksums) {
    $ExpectedHash = $null
    foreach ($Line in Get-Content -LiteralPath $Checksums) {
        $Parts = $Line.Trim() -split "\s+", 2
        if ($Parts.Count -eq 2 -and $Parts[1] -eq "portable-swarm-$Version.zip") {
            $ExpectedHash = $Parts[0].ToLowerInvariant()
            break
        }
    }
    if ($ExpectedHash -and $ExpectedHash -ne $ActualHash) {
        throw "Checksum mismatch for portable-swarm-$Version.zip (expected $ExpectedHash, got $ActualHash). Do not install this payload."
    }
}

if (Test-Path -LiteralPath $Destination) {
    if (-not $Force) {
        throw "Destination already exists: $Destination. Re-run with -Force to replace it."
    }
    Remove-Item -LiteralPath $Destination -Recurse -Force
}

New-Item -ItemType Directory -Path $Destination -Force | Out-Null
Expand-Archive -LiteralPath $Payload -DestinationPath $Destination -Force

$InstalledVersion = (Get-Content -LiteralPath (Join-Path $Destination "VERSION") -Raw).Trim()
Write-Host "portable-swarm $InstalledVersion installed to $Destination"
Write-Host "Smoke test: python `"$Destination\scripts\swarm.py`" demo --state-dir `"$env:TEMP\swarm-demo`""
