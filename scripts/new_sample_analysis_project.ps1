param(
  [string] $ProjectName
)

$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$TemplatePath = Join-Path $Root "templates\sample_analysis_project"
$ProjectsRoot = Join-Path $Root "projects"

if ([string]::IsNullOrWhiteSpace($ProjectName)) {
  $ProjectName = Read-Host "Sample project name"
}

if ([string]::IsNullOrWhiteSpace($ProjectName)) {
  throw "Project name is required."
}

$safeName = $ProjectName -replace '[\\/:*?"<>|]', '_'
$date = Get-Date -Format "yyyyMMdd_HHmm"
$target = Join-Path $ProjectsRoot "$date`_$safeName"

if (-not (Test-Path -LiteralPath $TemplatePath)) {
  throw "Template not found: $TemplatePath"
}

if (Test-Path -LiteralPath $target) {
  throw "Target already exists: $target"
}

New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item -Path (Join-Path $TemplatePath "*") -Destination $target -Recurse -Force

$createdAt = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$files = Get-ChildItem -LiteralPath $target -Recurse -File -Include *.md,*.csv,*.txt,*.html,*.ps1,*.bat
foreach ($file in $files) {
  $content = Get-Content -LiteralPath $file.FullName -Raw -Encoding UTF8
  $content = $content.Replace("{{PROJECT_NAME}}", $ProjectName)
  $content = $content.Replace("{{CREATED_AT}}", $createdAt)
  Set-Content -LiteralPath $file.FullName -Value $content -Encoding UTF8
}

Write-Host "Created sample analysis project:"
Write-Host $target
try {
  Start-Process -FilePath $target
} catch {
  Write-Host "Project folder was created, but automatic opening was blocked."
}
