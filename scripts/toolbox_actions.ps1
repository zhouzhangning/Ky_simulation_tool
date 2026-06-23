function Get-ToolboxActions {
  param(
    [Parameter(Mandatory = $true)]
    [string] $Root
  )

  return @(
    @{ Label = "Start SolveSpace"; Type = "batch"; Path = "01_SolveSpace\open_solvespace.bat" },
    @{ Label = "Start FreeCAD"; Type = "freecad" },
    @{ Label = "Open Ray Optics"; Type = "batch"; Path = "03_Ray_Optics_Simulation\open_built_simulator.bat" },
    @{ Label = "Ray Optics Dev Server"; Type = "batch"; Path = "03_Ray_Optics_Simulation\start_ray_optics.bat" },
    @{ Label = "Install FreeCAD"; Type = "batch"; Path = "02_FreeCAD\install_freecad_choco.bat" },
    @{ Label = "Download FreeCAD Portable"; Type = "powershell"; Path = "02_FreeCAD\download_freecad_portable.ps1" },
    @{ Label = "Open Projects Folder"; Type = "open"; Path = "projects" },
    @{ Label = "Open Docs Page"; Type = "open"; Path = "00_index\optical_mechanical_toolbox_launcher.html" },
    @{ Label = "Open Toolbox Folder"; Type = "open"; Path = "." },
    @{ Label = "SolveSpace Notes"; Type = "open"; Path = "01_SolveSpace\README.md" },
    @{ Label = "FreeCAD Notes"; Type = "open"; Path = "02_FreeCAD\README.md" },
    @{ Label = "Ray Optics Notes"; Type = "open"; Path = "03_Ray_Optics_Simulation\README.md" },
    @{ Label = "Create Practice Project"; Type = "batch"; Path = "create_practice_project.bat" },
    @{ Label = "Open Workflow Guide"; Type = "open"; Path = "00_index\workflow.md" },
    @{ Label = "Open Templates Folder"; Type = "open"; Path = "templates" },
    @{ Label = "Open FOV Calculator"; Type = "batch"; Path = "04_FOV_Lens_Calculator\open_fov_calculator.bat" },
    @{ Label = "FOV Calculator Notes"; Type = "open"; Path = "04_FOV_Lens_Calculator\README.md" },
    @{ Label = "Create Sample Analysis"; Type = "batch"; Path = "create_sample_analysis_project.bat" },
    @{ Label = "Sample Template Folder"; Type = "open"; Path = "templates\sample_analysis_project" }
  )
}

function Start-ToolProcess {
  param(
    [Parameter(Mandatory = $true)]
    [string] $Path,
    [Parameter(Mandatory = $true)]
    [string] $Root,
    [string] $WorkingDirectory,
    [string[]] $Arguments = @(),
    [switch] $Quiet
  )

  if (-not (Test-Path -LiteralPath $Path)) {
    $command = Get-Command $Path -ErrorAction SilentlyContinue
    if ($command) {
      $Path = $command.Source
    } else {
      $message = "File not found:`n$Path"
      if ($Quiet) {
        throw $message
      }
      [System.Windows.Forms.MessageBox]::Show($message, "Launch failed", "OK", "Error") | Out-Null
      return
    }
  }

  if (-not $WorkingDirectory) {
    $WorkingDirectory = $Root
  }

  $psi = New-Object System.Diagnostics.ProcessStartInfo
  $psi.FileName = $Path
  $psi.WorkingDirectory = $WorkingDirectory
  $psi.UseShellExecute = $true
  if ($Arguments.Count -gt 0) {
    $psi.Arguments = [string]::Join(" ", $Arguments)
  }
  [System.Diagnostics.Process]::Start($psi) | Out-Null
}

function Open-ToolboxPath {
  param(
    [Parameter(Mandatory = $true)]
    [string] $Path,
    [switch] $Quiet
  )

  if (Test-Path -LiteralPath $Path) {
    Start-Process -FilePath $Path
    return
  }

  $message = "Path not found:`n$Path"
  if ($Quiet) {
    throw $message
  }
  [System.Windows.Forms.MessageBox]::Show($message, "Open failed", "OK", "Error") | Out-Null
}

function Get-FreeCADPath {
  param(
    [Parameter(Mandatory = $true)]
    [string] $Root
  )

  $candidates = @(
    (Join-Path $Root "02_FreeCAD\FreeCAD\bin\FreeCAD.exe"),
    "C:\Program Files\FreeCAD 1.1\bin\FreeCAD.exe",
    "C:\Program Files\FreeCAD 1.0\bin\freecad.exe",
    "C:\Program Files\FreeCAD 1.0\bin\FreeCAD.exe"
  )

  foreach ($candidate in $candidates) {
    if (Test-Path -LiteralPath $candidate) {
      return $candidate
    }
  }

  $cmd = Get-Command FreeCAD.exe -ErrorAction SilentlyContinue
  if ($cmd) {
    return $cmd.Source
  }

  return $null
}

function Invoke-ToolboxAction {
  param(
    [Parameter(Mandatory = $true)]
    [hashtable] $Action,
    [Parameter(Mandatory = $true)]
    [string] $Root,
    [switch] $Quiet
  )

  switch ($Action.Type) {
    "batch" {
      $path = Join-Path $Root $Action.Path
      Start-ToolProcess -Path $path -Root $Root -WorkingDirectory (Split-Path -Parent $path) -Quiet:$Quiet
    }
    "open" {
      $path = if ($Action.Path -eq ".") { $Root } else { Join-Path $Root $Action.Path }
      Open-ToolboxPath -Path $path -Quiet:$Quiet
    }
    "powershell" {
      $script = Join-Path $Root $Action.Path
      Start-ToolProcess -Path "powershell.exe" -Root $Root -WorkingDirectory (Split-Path -Parent $script) -Arguments @("-NoProfile", "-ExecutionPolicy", "Bypass", "-File", "`"$script`"") -Quiet:$Quiet
    }
    "freecad" {
      $path = Get-FreeCADPath -Root $Root
      if ($path) {
        Start-ToolProcess -Path $path -Root $Root -WorkingDirectory (Split-Path -Parent $path) -Quiet:$Quiet
        return
      }

      $message = "FreeCAD was not found. Use the install button first."
      if ($Quiet) {
        throw $message
      }
      [System.Windows.Forms.MessageBox]::Show($message, "FreeCAD", "OK", "Information") | Out-Null
    }
    default {
      throw "Unknown toolbox action type: $($Action.Type)"
    }
  }
}

function Get-ToolboxStatusText {
  param(
    [Parameter(Mandatory = $true)]
    [string] $Root
  )

  $freeCadPath = Get-FreeCADPath -Root $Root
  if (-not $freeCadPath) {
    $freeCadPath = "Not found"
  }

  return @"
Root: $Root
SolveSpace: 01_SolveSpace\solvespace_x64.exe
FreeCAD: $freeCadPath
Ray Optics: 03_Ray_Optics_Simulation\ray-optics\dist\simulator\index.html
FOV Calculator: 04_FOV_Lens_Calculator\fov_lens_calculator_zh.html
Project generator: create_practice_project.bat
Sample analysis generator: create_sample_analysis_project.bat
"@
}
