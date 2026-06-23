$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
. (Join-Path $Root "scripts\toolbox_actions.ps1")

while ($true) {
  Clear-Host
  Write-Host "Optical Mechanical Learning Toolbox"
  Write-Host "==================================="
  Write-Host ""

  $actions = Get-ToolboxActions -Root $Root
  for ($i = 0; $i -lt $actions.Count; $i++) {
    "{0,2}. {1}" -f ($i + 1), $actions[$i].Label | Write-Host
  }
  Write-Host " 0. Exit"
  Write-Host ""

  $choice = Read-Host "Select"
  if ($choice -eq "0") {
    break
  }

  $index = 0
  if (-not [int]::TryParse($choice, [ref] $index) -or $index -lt 1 -or $index -gt $actions.Count) {
    Write-Host "Invalid selection."
    Read-Host "Press Enter to continue"
    continue
  }

  try {
    Invoke-ToolboxAction -Action $actions[$index - 1] -Root $Root -Quiet
  } catch {
    Write-Host $_.Exception.Message
  }

  Read-Host "Press Enter to continue"
}
