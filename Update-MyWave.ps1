# MyWave 0.7.0 — opt-in Windows updater for an explicitly trusted GitHub release repository.
# Usage: powershell -NoProfile -File .\Update-MyWave.ps1 -Repository owner/repo [-CheckOnly]
param([string]$Repository, [switch]$CheckOnly)
$ErrorActionPreference = 'Stop'
if (-not $Repository) { $Repository = Read-Host 'Trusted public GitHub repository (owner/repo)' }
$Repository = $Repository.Trim() -replace '^https://github\.com/', '' -replace '/$', ''
if ($Repository -notmatch '^[A-Za-z0-9][A-Za-z0-9-]{0,38}/[A-Za-z0-9_.-]+$' -or ($Repository.Split('/') | Where-Object { $_ -in @('.', '..') })) { throw 'Invalid repository.' }
$target = Join-Path $env:APPDATA 'spicetify\CustomApps\my-wave'
$required = @('index.js','extension.js','style.css','manifest.json')
foreach ($file in $required) { if (-not (Test-Path -LiteralPath (Join-Path $target $file) -PathType Leaf)) { throw "Missing installed file: $file" } }
$localSource = Get-Content -LiteralPath (Join-Path $target 'index.js') -Raw
if ($localSource -notmatch 'BETA\s+(\d+\.\d+\.\d+)') { throw 'Cannot determine installed version.' }
$installed = [version]$Matches[1]
$release = Invoke-RestMethod -Uri "https://api.github.com/repos/$Repository/releases/latest" -Headers @{ Accept='application/vnd.github+json'; 'User-Agent'='MyWave-Updater' }
if ($release.tag_name -notmatch '^v?(\d+\.\d+\.\d+)(?:[-_ ]?beta(?:[.-]?\d+)?)?$') { throw 'Unsupported release tag.' }
$versionString = $Matches[1]; $latest = [version]$versionString
if ($latest -le $installed) { Write-Host "Installed $installed; latest $latest. No update."; exit 0 }
Write-Host "Installed: $installed; available: $latest; source: https://github.com/$Repository"
if ($CheckOnly) { exit 0 }
$expectedNames = @("MyWave_$versionString.zip", "MyWave_${versionString}_Beta.zip", "MyWave_${versionString}_AI_Beta.zip")
$asset = $release.assets | Where-Object { $_.name -in $expectedNames -and $_.browser_download_url.StartsWith("https://github.com/$Repository/releases/download/", [StringComparison]::OrdinalIgnoreCase) } | Select-Object -First 1
if (-not $asset) { throw 'No matching MyWave ZIP in release.' }
if ($asset.digest -notmatch '^sha256:([a-fA-F0-9]{64})$') { throw 'No GitHub SHA-256 digest available. Download and inspect the release manually.' }
$expectedHash = $Matches[1]
if ((Read-Host "Install $latest from $Repository? This will stop Spotify. Type YES to confirm") -cne 'YES') { Write-Host 'Cancelled.'; exit 0 }
$temp = Join-Path $env:TEMP ('MyWave-update-' + [guid]::NewGuid().ToString())
$backup = Join-Path $env:APPDATA ('spicetify\MyWave-backup-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '-' + [guid]::NewGuid().ToString('N').Substring(0,6))
New-Item -ItemType Directory -Path $temp | Out-Null
$zip = Join-Path $temp 'release.zip'; $stage = Join-Path $temp 'stage'; $changed = $false
try {
    Invoke-WebRequest -UseBasicParsing -Uri $asset.browser_download_url -OutFile $zip
    if ((Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash -ine $expectedHash) { throw 'ZIP SHA-256 mismatch.' }
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $archive = [System.IO.Compression.ZipFile]::OpenRead($zip)
    try {
        $allowed = $required + @('Update-MyWave.ps1','README.txt','Install-MyWave.sh')
        $seen = @{}
        foreach ($entry in $archive.Entries) {
            if ($entry.FullName -notin $allowed -or $seen.ContainsKey($entry.FullName) -or $entry.Length -gt 5242880) { throw "Unexpected ZIP entry: $($entry.FullName)" }
            $seen[$entry.FullName] = $true
        }
        foreach ($file in $required) { if (-not $seen.ContainsKey($file)) { throw "ZIP missing $file" } }
    } finally { $archive.Dispose() }
    Expand-Archive -LiteralPath $zip -DestinationPath $stage
    $newSource = Get-Content -LiteralPath (Join-Path $stage 'index.js') -Raw
    if ($newSource -notmatch 'BETA\s+(\d+\.\d+\.\d+)' -or [version]$Matches[1] -ne $latest) { throw 'Release content version mismatch.' }
    Get-Content -LiteralPath (Join-Path $stage 'manifest.json') -Raw | ConvertFrom-Json | Out-Null
    Get-Command spicetify -ErrorAction Stop | Out-Null
    New-Item -ItemType Directory -Path $backup | Out-Null
    $replace = $required + @('Update-MyWave.ps1','README.txt','Install-MyWave.sh') | Where-Object { Test-Path -LiteralPath (Join-Path $stage $_) }
    foreach ($file in $replace) { if (Test-Path -LiteralPath (Join-Path $target $file)) { Copy-Item -LiteralPath (Join-Path $target $file) -Destination (Join-Path $backup $file) } }
    Stop-Process -Name Spotify -Force -ErrorAction SilentlyContinue
    $changed = $true
    foreach ($file in $replace) { Copy-Item -LiteralPath (Join-Path $stage $file) -Destination (Join-Path $target $file) -Force }
    spicetify apply
    if ($LASTEXITCODE -ne 0) { throw "Spicetify apply failed ($LASTEXITCODE)." }
    $changed = $false
    Write-Host "Updated to $latest. Backup: $backup"
    Start-Process spotify.exe
} catch {
    if ($changed) { foreach ($file in $replace) { $old = Join-Path $backup $file; if (Test-Path -LiteralPath $old) { Copy-Item -LiteralPath $old -Destination (Join-Path $target $file) -Force } else { Remove-Item -LiteralPath (Join-Path $target $file) -Force -ErrorAction SilentlyContinue } }; spicetify apply; Write-Warning "Original files restored from $backup" }
    throw
} finally { Remove-Item -LiteralPath $temp -Recurse -Force -ErrorAction SilentlyContinue }
