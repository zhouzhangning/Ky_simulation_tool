$ReservedProjectNames = @(
  "CON", "PRN", "AUX", "NUL",
  "COM1", "COM2", "COM3", "COM4", "COM5", "COM6", "COM7", "COM8", "COM9",
  "LPT1", "LPT2", "LPT3", "LPT4", "LPT5", "LPT6", "LPT7", "LPT8", "LPT9"
)

function ConvertTo-SafeProjectName {
  param(
    [Parameter(Mandatory = $true)]
    [string] $ProjectName
  )

  $name = $ProjectName.Trim()
  if ([string]::IsNullOrWhiteSpace($name)) {
    throw "Project name is required."
  }

  $safeName = $name -replace '[\\/:*?"<>|]', '_'
  $safeName = $safeName -replace '\s+', '_'
  $safeName = $safeName.Trim(" ._")

  if ([string]::IsNullOrWhiteSpace($safeName)) {
    throw "Project name must contain at least one valid character."
  }

  if ($ReservedProjectNames -contains $safeName.ToUpperInvariant()) {
    $safeName = "project_$safeName"
  }

  if ($safeName.Length -gt 80) {
    $safeName = $safeName.Substring(0, 80).Trim(" ._")
  }

  return $safeName
}

function New-ToolboxProject {
  param(
    [Parameter(Mandatory = $true)]
    [string] $ProjectName,

    [Parameter(Mandatory = $true)]
    [string] $TemplatePath,

    [Parameter(Mandatory = $true)]
    [string] $ProjectsRoot,

    [string[]] $ReplacementExtensions = @("*.md", "*.csv", "*.txt"),

    [string] $ProjectKind = "project"
  )

  if (-not (Test-Path -LiteralPath $TemplatePath -PathType Container)) {
    throw "Template not found: $TemplatePath"
  }

  New-Item -ItemType Directory -Force -Path $ProjectsRoot | Out-Null

  $safeName = ConvertTo-SafeProjectName -ProjectName $ProjectName
  $date = Get-Date -Format "yyyyMMdd_HHmm"
  $target = Join-Path $ProjectsRoot "$date`_$safeName"

  if (Test-Path -LiteralPath $target) {
    throw "Target already exists: $target"
  }

  New-Item -ItemType Directory -Force -Path $target | Out-Null
  Copy-Item -Path (Join-Path $TemplatePath "*") -Destination $target -Recurse -Force

  $createdAt = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
  $files = Get-ChildItem -LiteralPath $target -Recurse -File -Include $ReplacementExtensions
  foreach ($file in $files) {
    $content = Get-Content -LiteralPath $file.FullName -Raw -Encoding UTF8
    $content = $content.Replace("{{PROJECT_NAME}}", $ProjectName.Trim())
    $content = $content.Replace("{{CREATED_AT}}", $createdAt)
    Set-Content -LiteralPath $file.FullName -Value $content -Encoding UTF8
  }

  Write-Host "Created ${ProjectKind}:"
  Write-Host $target

  return $target
}
