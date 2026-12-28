# Install MoonOceans as a standalone command on Windows.
#
# Usage (PowerShell):
#   irm https://nikolairozanov.com/install.ps1 | iex
param(
  [string]$Version = $env:MOONOCEANS_VERSION,
  [string]$InstallDir = $(if ($env:MOONOCEANS_INSTALL_DIR) { $env:MOONOCEANS_INSTALL_DIR } else { Join-Path $env:LOCALAPPDATA "Programs\MoonOceans" })
)

$ErrorActionPreference = "Stop"
$repo = "ai-nikolai/MoonOceansAgent"
$asset = "moonoceans-windows-x64.exe"
if ($Version) {
  $cleanVersion = $Version.TrimStart("v")
  $url = "https://github.com/$repo/releases/download/v$cleanVersion/$asset"
} else {
  $url = "https://github.com/$repo/releases/latest/download/$asset"
}

Write-Host "Downloading MoonOceans (windows/x64)..."
New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
$target = Join-Path $InstallDir "moonoceans.exe"
$temp = Join-Path $InstallDir (".moonoceans-download-" + [guid]::NewGuid().ToString("N") + ".exe")
try {
  Invoke-WebRequest -Uri $url -OutFile $temp -UseBasicParsing
  Move-Item -Force -Path $temp -Destination $target
} finally {
  if (Test-Path $temp) { Remove-Item -Force $temp -ErrorAction SilentlyContinue }
}

& $target --version
$userPath = [Environment]::GetEnvironmentVariable("Path", "User")
if (-not (($userPath -split ";") -contains $InstallDir)) {
  [Environment]::SetEnvironmentVariable("Path", ($userPath.TrimEnd(";") + ";" + $InstallDir).TrimStart(";"), "User")
  Write-Host "Added $InstallDir to your user PATH (open a new terminal to use 'moonoceans')."
}
Write-Host "Installed $target"
Write-Host "Run 'moonoceans' to start."
