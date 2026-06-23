Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$Root = Split-Path -Parent $MyInvocation.MyCommand.Path

function Start-ToolProcess {
  param(
    [Parameter(Mandatory = $true)]
    [string] $Path,
    [string] $WorkingDirectory = $Root,
    [string] $Arguments = ""
  )

  if (-not (Test-Path -LiteralPath $Path)) {
    [System.Windows.Forms.MessageBox]::Show("File not found:`n$Path", "Launch failed", "OK", "Error") | Out-Null
    return
  }

  $psi = New-Object System.Diagnostics.ProcessStartInfo
  $psi.FileName = $Path
  $psi.WorkingDirectory = $WorkingDirectory
  $psi.UseShellExecute = $true
  if ($Arguments) {
    $psi.Arguments = $Arguments
  }
  [System.Diagnostics.Process]::Start($psi) | Out-Null
}

function Open-Path {
  param([Parameter(Mandatory = $true)][string] $Path)
  if (Test-Path -LiteralPath $Path) {
    Start-Process -FilePath $Path
  } else {
    [System.Windows.Forms.MessageBox]::Show("Path not found:`n$Path", "Open failed", "OK", "Error") | Out-Null
  }
}

function Open-FreeCAD {
  $candidates = @(
    (Join-Path $Root "02_FreeCAD\FreeCAD\bin\FreeCAD.exe"),
    "C:\Program Files\FreeCAD 1.1\bin\FreeCAD.exe",
    "C:\Program Files\FreeCAD 1.0\bin\freecad.exe",
    "C:\Program Files\FreeCAD 1.0\bin\FreeCAD.exe"
  )

  foreach ($candidate in $candidates) {
    if (Test-Path -LiteralPath $candidate) {
      Start-ToolProcess -Path $candidate -WorkingDirectory (Split-Path -Parent $candidate)
      return
    }
  }

  $cmd = Get-Command FreeCAD.exe -ErrorAction SilentlyContinue
  if ($cmd) {
    Start-ToolProcess -Path $cmd.Source -WorkingDirectory (Split-Path -Parent $cmd.Source)
    return
  }

  [System.Windows.Forms.MessageBox]::Show("FreeCAD was not found. Use the install button first.", "FreeCAD", "OK", "Information") | Out-Null
}

function Run-Batch {
  param([Parameter(Mandatory = $true)][string] $RelativePath)
  $path = Join-Path $Root $RelativePath
  Start-ToolProcess -Path $path -WorkingDirectory (Split-Path -Parent $path)
}

$form = New-Object System.Windows.Forms.Form
$form.Text = "Optical Mechanical Learning Toolbox"
$form.StartPosition = "CenterScreen"
$form.Size = New-Object System.Drawing.Size(760, 724)
$form.MinimumSize = New-Object System.Drawing.Size(700, 670)
$form.BackColor = [System.Drawing.Color]::FromArgb(246, 247, 249)

$title = New-Object System.Windows.Forms.Label
$title.Text = "Optical Mechanical Learning Toolbox"
$title.Font = New-Object System.Drawing.Font("Microsoft YaHei UI", 18, [System.Drawing.FontStyle]::Bold)
$title.AutoSize = $true
$title.Location = New-Object System.Drawing.Point(24, 20)
$form.Controls.Add($title)

$subtitle = New-Object System.Windows.Forms.Label
$subtitle.Text = "Use this launcher to start tools. Do not launch .bat files from the HTML page; browsers block them."
$subtitle.Font = New-Object System.Drawing.Font("Microsoft YaHei UI", 9)
$subtitle.AutoSize = $true
$subtitle.Location = New-Object System.Drawing.Point(26, 58)
$form.Controls.Add($subtitle)

$status = New-Object System.Windows.Forms.TextBox
$status.Multiline = $true
$status.ReadOnly = $true
$status.ScrollBars = "Vertical"
$status.Font = New-Object System.Drawing.Font("Consolas", 9)
$status.Location = New-Object System.Drawing.Point(28, 562)
$status.Size = New-Object System.Drawing.Size(690, 88)
$status.Anchor = "Left,Right,Bottom"
$status.Text = @"
Root: $Root
SolveSpace: 01_SolveSpace\solvespace_x64.exe
FreeCAD: C:\Program Files\FreeCAD 1.0\bin\freecad.exe
Ray Optics: 03_Ray_Optics_Simulation\ray-optics\dist\simulator\index.html
FOV Calculator: 04_FOV_Lens_Calculator\fov_lens_calculator_zh.html
Project generator: create_practice_project.bat
Sample analysis generator: create_sample_analysis_project.bat
"@
$form.Controls.Add($status)

function New-Button {
  param(
    [string] $Text,
    [int] $X,
    [int] $Y,
    [scriptblock] $Action
  )

  $button = New-Object System.Windows.Forms.Button
  $button.Text = $Text
  $button.Font = New-Object System.Drawing.Font("Microsoft YaHei UI", 10)
  $button.Location = New-Object System.Drawing.Point($X, $Y)
  $button.Size = New-Object System.Drawing.Size(210, 46)
  $button.Add_Click($Action)
  $form.Controls.Add($button)
}

New-Button "Start SolveSpace" 28 100 {
  Run-Batch "01_SolveSpace\open_solvespace.bat"
}

New-Button "Start FreeCAD" 268 100 {
  Open-FreeCAD
}

New-Button "Open Ray Optics" 508 100 {
  Run-Batch "03_Ray_Optics_Simulation\open_built_simulator.bat"
}

New-Button "Ray Optics Dev Server" 28 166 {
  Run-Batch "03_Ray_Optics_Simulation\start_ray_optics.bat"
}

New-Button "Install FreeCAD" 268 166 {
  Run-Batch "02_FreeCAD\install_freecad_choco.bat"
}

New-Button "Download FreeCAD Portable" 508 166 {
  $script = Join-Path $Root "02_FreeCAD\download_freecad_portable.ps1"
  Start-Process -FilePath "powershell.exe" -ArgumentList @("-NoProfile", "-ExecutionPolicy", "Bypass", "-File", "`"$script`"") -WorkingDirectory (Split-Path -Parent $script)
}

New-Button "Open Projects Folder" 28 232 {
  Open-Path (Join-Path $Root "projects")
}

New-Button "Open Docs Page" 268 232 {
  Open-Path (Join-Path $Root "00_index\optical_mechanical_toolbox_launcher.html")
}

New-Button "Open Toolbox Folder" 508 232 {
  Open-Path $Root
}

New-Button "SolveSpace Notes" 28 298 {
  Open-Path (Join-Path $Root "01_SolveSpace\README.md")
}

New-Button "FreeCAD Notes" 268 298 {
  Open-Path (Join-Path $Root "02_FreeCAD\README.md")
}

New-Button "Ray Optics Notes" 508 298 {
  Open-Path (Join-Path $Root "03_Ray_Optics_Simulation\README.md")
}

New-Button "Create Practice Project" 28 364 {
  Run-Batch "create_practice_project.bat"
}

New-Button "Open Workflow Guide" 268 364 {
  Open-Path (Join-Path $Root "00_index\workflow.md")
}

New-Button "Open Templates Folder" 508 364 {
  Open-Path (Join-Path $Root "templates")
}

New-Button "Open FOV Calculator" 28 430 {
  Run-Batch "04_FOV_Lens_Calculator\open_fov_calculator.bat"
}

New-Button "FOV Calculator Notes" 268 430 {
  Open-Path (Join-Path $Root "04_FOV_Lens_Calculator\README.md")
}

New-Button "Create Sample Analysis" 508 430 {
  Run-Batch "create_sample_analysis_project.bat"
}

New-Button "Sample Template Folder" 28 496 {
  Open-Path (Join-Path $Root "templates\sample_analysis_project")
}

[void] $form.ShowDialog()
