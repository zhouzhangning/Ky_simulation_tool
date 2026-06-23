Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$Script = Join-Path $Root "scripts\new_practice_project.ps1"

$form = New-Object System.Windows.Forms.Form
$form.Text = "Create Practice Project"
$form.StartPosition = "CenterScreen"
$form.Size = New-Object System.Drawing.Size(520, 260)
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false

$labelName = New-Object System.Windows.Forms.Label
$labelName.Text = "Project name"
$labelName.Location = New-Object System.Drawing.Point(24, 24)
$labelName.Size = New-Object System.Drawing.Size(120, 24)
$form.Controls.Add($labelName)

$nameBox = New-Object System.Windows.Forms.TextBox
$nameBox.Location = New-Object System.Drawing.Point(150, 22)
$nameBox.Size = New-Object System.Drawing.Size(320, 24)
$nameBox.Text = "inspection_station_practice"
$form.Controls.Add($nameBox)

$labelTemplate = New-Object System.Windows.Forms.Label
$labelTemplate.Text = "Template"
$labelTemplate.Location = New-Object System.Drawing.Point(24, 70)
$labelTemplate.Size = New-Object System.Drawing.Size(120, 24)
$form.Controls.Add($labelTemplate)

$templateBox = New-Object System.Windows.Forms.ComboBox
$templateBox.Location = New-Object System.Drawing.Point(150, 68)
$templateBox.Size = New-Object System.Drawing.Size(320, 24)
$templateBox.DropDownStyle = "DropDownList"
[void] $templateBox.Items.Add("inspection_station")
[void] $templateBox.Items.Add("backlight_inspection")
[void] $templateBox.Items.Add("low_angle_surface_defect")
$templateBox.SelectedIndex = 0
$form.Controls.Add($templateBox)

$hint = New-Object System.Windows.Forms.Label
$hint.Text = "The project will be created under the toolbox projects folder."
$hint.Location = New-Object System.Drawing.Point(24, 112)
$hint.Size = New-Object System.Drawing.Size(450, 24)
$form.Controls.Add($hint)

$create = New-Object System.Windows.Forms.Button
$create.Text = "Create"
$create.Location = New-Object System.Drawing.Point(150, 154)
$create.Size = New-Object System.Drawing.Size(120, 36)
$create.Add_Click({
  $projectName = $nameBox.Text.Trim()
  if (-not $projectName) {
    [System.Windows.Forms.MessageBox]::Show("Project name is required.", "Create Practice Project", "OK", "Warning") | Out-Null
    return
  }

  $template = [string] $templateBox.SelectedItem
  $args = @(
    "-NoProfile",
    "-ExecutionPolicy", "Bypass",
    "-File", "`"$Script`"",
    "-ProjectName", "`"$projectName`"",
    "-Template", "`"$template`""
  )
  Start-Process -FilePath "powershell.exe" -ArgumentList $args -WorkingDirectory $Root
  $form.Close()
})
$form.Controls.Add($create)

$cancel = New-Object System.Windows.Forms.Button
$cancel.Text = "Cancel"
$cancel.Location = New-Object System.Drawing.Point(292, 154)
$cancel.Size = New-Object System.Drawing.Size(120, 36)
$cancel.Add_Click({ $form.Close() })
$form.Controls.Add($cancel)

[void] $form.ShowDialog()
