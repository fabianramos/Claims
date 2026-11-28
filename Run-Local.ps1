# Refreshes the settlement list from the listing sites and opens it in the default browser.
# Output goes to .\out (git-ignored locally). Windows PowerShell 5.1 compatible.
# Usage:  .\Run-Local.ps1            (refresh, then open)
#         .\Run-Local.ps1 -NoRefresh (open the last run)

param([switch]$NoRefresh)

$ErrorActionPreference = 'Stop'
Set-Location -Path $PSScriptRoot

if (-not $NoRefresh) {
    if (-not (Get-Command uv -ErrorAction SilentlyContinue)) {
        throw "uv is not installed. Install it with: winget install astral-sh.uv"
    }
    Write-Host "Refreshing settlements (about 30-40 seconds)..."
    uv run python -m claims_agg --out out
    if ($LASTEXITCODE -ne 0) { throw "Scraper failed (exit $LASTEXITCODE)." }
}

$page = Join-Path $PSScriptRoot 'out\index.html'
if (-not (Test-Path $page)) { throw "No local run yet. Run without -NoRefresh first." }
Start-Process $page
