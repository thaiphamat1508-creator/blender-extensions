# Build an add-on into docs\ and regenerate the repository listing.
# Usage: powershell -ExecutionPolicy Bypass -File update.ps1 -Source ..\GeoNodeToolkit
param(
    [Parameter(Mandatory = $true)][string]$Source,
    [string]$Blender = "C:\Program Files\Blender Foundation\Blender 5.3\blender.exe"
)
$ErrorActionPreference = "Stop"
$docs = Join-Path $PSScriptRoot "docs"

foreach ($dir in @($Source)) {
    $dir = (Resolve-Path -LiteralPath $dir).Path
    $manifest = Get-Content -LiteralPath (Join-Path $dir "blender_manifest.toml") -Raw
    $id = [regex]::Match($manifest, '(?m)^id\s*=\s*"([a-z0-9_]+)"').Groups[1].Value
    $version = [regex]::Match($manifest, '(?m)^version\s*=\s*"([^"]+)"').Groups[1].Value
    if (-not $id -or -not $version) { throw "No id/version in the manifest of $dir" }

    & $Blender --factory-startup --command extension build --source-dir $dir --output-dir $docs
    if ($LASTEXITCODE -ne 0) { throw "Build failed: $dir" }

    # Keep only the newest package of this add-on; older ones stay in git history.
    Get-ChildItem -LiteralPath $docs -Filter "$id-*.zip" |
        Where-Object { $_.Name -ne "$id-$version.zip" } |
        Remove-Item
}

& $Blender --factory-startup --command extension server-generate --repo-dir $docs --html
if ($LASTEXITCODE -ne 0) { throw "Generating the listing failed" }
