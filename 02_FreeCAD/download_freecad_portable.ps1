$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$downloadDir = Join-Path $root "downloads"
$archive = Join-Path $downloadDir "FreeCAD_1.1.1-Windows-x86_64-py311.7z"
$url = "https://github.com/FreeCAD/FreeCAD/releases/download/1.1.1/FreeCAD_1.1.1-Windows-x86_64-py311.7z"

New-Item -ItemType Directory -Force -Path $downloadDir | Out-Null

if (-not (Test-Path $archive)) {
  Write-Host "Downloading FreeCAD portable archive..."
  curl.exe -L $url -o $archive
}

$sevenZip = Get-Command 7z.exe -ErrorAction SilentlyContinue
if (-not $sevenZip) {
  Write-Host ""
  Write-Host "Downloaded:" $archive
  Write-Host "7z.exe was not found. Install 7-Zip, then extract this archive into:"
  Write-Host (Join-Path $root "FreeCAD")
  Write-Host ""
  Write-Host "Quick install command:"
  Write-Host "choco install 7zip -y"
  exit 0
}

$target = Join-Path $root "FreeCAD"
New-Item -ItemType Directory -Force -Path $target | Out-Null
& $sevenZip.Source x $archive "-o$target" -y

Write-Host "FreeCAD portable extracted to:" $target
Write-Host "Run open_freecad.bat"
