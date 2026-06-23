param(
  [string] $ProjectName,
  [string] $Template = "inspection_station"
)

$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$TemplatesRoot = Join-Path $Root "templates"
$ProjectsRoot = Join-Path $Root "projects"

if ([string]::IsNullOrWhiteSpace($ProjectName)) {
  $ProjectName = Read-Host "Project name"
}

if ([string]::IsNullOrWhiteSpace($ProjectName)) {
  throw "Project name is required."
}

$safeName = $ProjectName -replace '[\\/:*?"<>|]', '_'
$date = Get-Date -Format "yyyyMMdd_HHmm"
$target = Join-Path $ProjectsRoot "$date`_$safeName"
$templatePath = Join-Path $TemplatesRoot $Template

if (-not (Test-Path -LiteralPath $templatePath)) {
  throw "Template not found: $templatePath"
}

if (Test-Path -LiteralPath $target) {
  throw "Target already exists: $target"
}

New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item -Path (Join-Path $templatePath "*") -Destination $target -Recurse -Force

$createdAt = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$files = Get-ChildItem -LiteralPath $target -Recurse -File -Include *.md,*.csv,*.txt
foreach ($file in $files) {
  $content = Get-Content -LiteralPath $file.FullName -Raw -Encoding UTF8
  $content = $content.Replace("{{PROJECT_NAME}}", $ProjectName)
  $content = $content.Replace("{{CREATED_AT}}", $createdAt)
  Set-Content -LiteralPath $file.FullName -Value $content -Encoding UTF8
}

Write-Host "Created practice project:"
Write-Host $target
try {
  Start-Process -FilePath $target
} catch {
  Write-Host "Project folder was created, but automatic opening was blocked."
}
