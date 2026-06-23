param(
  [string] $ProjectName,
  [switch] $NoOpen
)

$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$TemplatePath = Join-Path $Root "templates\sample_analysis_project"
$ProjectsRoot = Join-Path $Root "projects"
. (Join-Path $Root "scripts\lib\project_factory.ps1")

if ([string]::IsNullOrWhiteSpace($ProjectName)) {
  $ProjectName = Read-Host "Sample project name"
}

$target = New-ToolboxProject `
  -ProjectName $ProjectName `
  -TemplatePath $TemplatePath `
  -ProjectsRoot $ProjectsRoot `
  -ReplacementExtensions @("*.md", "*.csv", "*.txt", "*.html", "*.ps1", "*.bat") `
  -ProjectKind "sample analysis project"

try {
  if (-not $NoOpen) {
    Start-Process -FilePath $target
  }
} catch {
  Write-Host "Project folder was created, but automatic opening was blocked."
}
