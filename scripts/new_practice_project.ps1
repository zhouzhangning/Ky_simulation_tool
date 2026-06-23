param(
  [string] $ProjectName,
  [string] $Template = "inspection_station",
  [switch] $NoOpen
)

$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$TemplatesRoot = Join-Path $Root "templates"
$ProjectsRoot = Join-Path $Root "projects"
. (Join-Path $Root "scripts\lib\project_factory.ps1")

if ([string]::IsNullOrWhiteSpace($ProjectName)) {
  $ProjectName = Read-Host "Project name"
}

$templatePath = Join-Path $TemplatesRoot $Template
$target = New-ToolboxProject `
  -ProjectName $ProjectName `
  -TemplatePath $templatePath `
  -ProjectsRoot $ProjectsRoot `
  -ReplacementExtensions @("*.md", "*.csv", "*.txt") `
  -ProjectKind "practice project"

try {
  if (-not $NoOpen) {
    Start-Process -FilePath $target
  }
} catch {
  Write-Host "Project folder was created, but automatic opening was blocked."
}
