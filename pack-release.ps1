param(
    [switch]$Restore
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$manifestPath = Join-Path $root "thunderstore\manifest.json"
$iconPath = Join-Path $root "thunderstore\icon.png"
$readmePath = Join-Path $root "README.md"
$changelogPath = Join-Path $root "CHANGELOG.md"
$csprojPath = Join-Path $root "AchievementHelper.csproj"

if (-not (Test-Path $manifestPath)) { throw "Missing $manifestPath" }
if (-not (Test-Path $iconPath)) { throw "Missing $iconPath (must be 256x256 PNG)" }
if (-not (Test-Path $readmePath)) { throw "Missing $readmePath" }
if (-not (Test-Path $changelogPath)) { throw "Missing $changelogPath" }

# Validate icon dimensions (Thunderstore requires exact 256x256 PNG)
Add-Type -AssemblyName System.Drawing
$iconImg = [System.Drawing.Image]::FromFile($iconPath)
try {
    if ($iconImg.Width -ne 256 -or $iconImg.Height -ne 256) {
        throw "thunderstore\icon.png must be exactly 256x256 px (found $($iconImg.Width)x$($iconImg.Height))."
    }
}
finally {
    $iconImg.Dispose()
}

$manifest = Get-Content $manifestPath -Raw | ConvertFrom-Json
$version = $manifest.version_number
if ([string]::IsNullOrWhiteSpace($version)) { throw "version_number is missing in manifest.json" }

# Build Release DLL
$buildArgs = @("build", $csprojPath, "-c", "Release")
if (-not $Restore) { $buildArgs += "--no-restore" }
Write-Host "Building Release ($version)..."
& dotnet @buildArgs
if ($LASTEXITCODE -ne 0) { throw "Release build failed." }

$dllPath = Join-Path $root "bin\Release\net48\AchievementHelper.dll"
if (-not (Test-Path $dllPath)) { throw "Release DLL not found at $dllPath" }

# Stage Thunderstore package layout
$distDir = Join-Path $root "dist"
$stageDir = Join-Path $distDir "_stage"
$pluginStageDir = Join-Path $stageDir "plugins\AchievementHelper"
$zipPath = Join-Path $distDir "AchievementHelper-$version.zip"

if (Test-Path $stageDir) { Remove-Item $stageDir -Recurse -Force }
if (Test-Path $zipPath) { Remove-Item $zipPath -Force }
New-Item -ItemType Directory -Force -Path $pluginStageDir | Out-Null

Copy-Item $manifestPath (Join-Path $stageDir "manifest.json")
Copy-Item $iconPath (Join-Path $stageDir "icon.png")
Copy-Item $readmePath (Join-Path $stageDir "README.md")
Copy-Item $changelogPath (Join-Path $stageDir "CHANGELOG.md")
Copy-Item $dllPath (Join-Path $pluginStageDir "AchievementHelper.dll")

Compress-Archive -Path (Join-Path $stageDir "*") -DestinationPath $zipPath -CompressionLevel Optimal
Remove-Item $stageDir -Recurse -Force

Write-Host "Created Thunderstore package: $zipPath" -ForegroundColor Green
