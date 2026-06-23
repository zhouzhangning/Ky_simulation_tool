Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$Script = Join-Path $Root "scripts\new_sample_analysis_project.ps1"

$form = New-Object System.Windows.Forms.Form
$form.Text = "Create Sample Analysis Project"
$form.StartPosition = "CenterScreen"
$form.Size = New-Object System.Drawing.Size(520, 210)
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false

$labelName = New-Object System.Windows.Forms.Label
$labelName.Text = "Project name"
$labelName.Location = New-Object System.Drawing.Point(24, 28)
$labelName.Size = New-Object System.Drawing.Size(120, 24)
$form.Controls.Add($labelName)

$nameBox = New-Object System.Windows.Forms.TextBox
$nameBox.Location = New-Object System.Drawing.Point(150, 26)
$nameBox.Size = New-Object System.Drawing.Size(320, 24)
$nameBox.Text = "sample_analysis_project"
$form.Controls.Add($nameBox)

$hint = New-Object System.Windows.Forms.Label
$hint.Text = "Creates a project for sample analysis, lighting design, mechanical layout, risk review, and proposal generation."
$hint.Location = New-Object System.Drawing.Point(24, 70)
$hint.Size = New-Object System.Drawing.Size(450, 42)
$form.Controls.Add($hint)

$create = New-Object System.Windows.Forms.Button
$create.Text = "Create"
$create.Location = New-Object System.Drawing.Point(150, 126)
$create.Size = New-Object System.Drawing.Size(120, 36)
$create.Add_Click({
  $projectName = $nameBox.Text.Trim()
  if (-not $projectName) {
    [System.Windows.Forms.MessageBox]::Show("Project name is required.", "Create Sample Analysis Project", "OK", "Warning") | Out-Null
    return
  }

  $args = @(
    "-NoProfile",
    "-ExecutionPolicy", "Bypass",
    "-File", "`"$Script`"",
    "-ProjectName", "`"$projectName`""
  )
  Start-Process -FilePath "powershell.exe" -ArgumentList $args -WorkingDirectory $Root
  $form.Close()
})
$form.Controls.Add($create)

$cancel = New-Object System.Windows.Forms.Button
$cancel.Text = "Cancel"
$cancel.Location = New-Object System.Drawing.Point(292, 126)
$cancel.Size = New-Object System.Drawing.Size(120, 36)
$cancel.Add_Click({ $form.Close() })
$form.Controls.Add($cancel)

[void] $form.ShowDialog()
