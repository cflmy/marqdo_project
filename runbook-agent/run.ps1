# Set MARQDO_LIB to sibling language repo lib/, then run marqdo.
# Layout expected:
#   <parent>/marqdo/           language + lib/
#   <parent>/marqdo_project/runbook-agent/   this project
# Usage (from runbook-agent/):
#   .\run.ps1 run index.mq.md
#   .\run.ps1 view .
#   .\run.ps1 debug .
param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$MarqdoArgs
)

$ErrorActionPreference = "Stop"
$here = $PSScriptRoot
Set-Location $here

if ($env:MARQDO_ROOT -and (Test-Path $env:MARQDO_ROOT)) {
    $marqdoRoot = (Resolve-Path $env:MARQDO_ROOT).Path
} else {
    # runbook-agent -> marqdo_project -> parent -> marqdo
    $candidate = [System.IO.Path]::GetFullPath((Join-Path $here "..\..\marqdo"))
    if (-not (Test-Path $candidate)) {
        throw "Cannot find language repo at $candidate. Set MARQDO_ROOT to the marqdo checkout."
    }
    $marqdoRoot = $candidate
}

$lib = Join-Path $marqdoRoot "lib"
if (-not (Test-Path $lib)) {
    throw "MARQDO_LIB not found: $lib"
}
$env:MARQDO_LIB = $lib

$cli = Get-Command marqdo -ErrorAction SilentlyContinue
if (-not $cli) {
    $cand = Join-Path $marqdoRoot "target\release\marqdo.exe"
    if (Test-Path $cand) {
        $marqdoExe = $cand
    } else {
        throw "marqdo CLI not on PATH and missing $cand"
    }
} else {
    $marqdoExe = "marqdo"
}

Write-Host "MARQDO_ROOT=$marqdoRoot"
Write-Host "MARQDO_LIB=$env:MARQDO_LIB"
Write-Host "$marqdoExe $($MarqdoArgs -join ' ')"
& $marqdoExe @MarqdoArgs
exit $LASTEXITCODE
