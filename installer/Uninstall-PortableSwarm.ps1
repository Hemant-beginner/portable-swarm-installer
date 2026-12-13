<#
.SYNOPSIS
Removes a portable-swarm installation.

.PARAMETER Destination
Install directory. Default: $HOME\.opencode\skills\portable-swarm.

.PARAMETER Force
Skip the confirmation prompt.

.EXAMPLE
.\installer\Uninstall-PortableSwarm.ps1
#>
param(
    [string]$Destination = (Join-Path $HOME ".opencode\skills\portable-swarm"),
    [switch]$Force
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $Destination)) {
    Write-Host "Nothing installed at $Destination"
    exit 0
}

if (-not $Force) {
    $Answer = Read-Host "Remove $Destination ? [y/N]"
    if ($Answer -notin @("y", "Y", "yes")) {
        Write-Host "Cancelled."
        exit 0
    }
}

Remove-Item -LiteralPath $Destination -Recurse -Force
Write-Host "Removed $Destination"
