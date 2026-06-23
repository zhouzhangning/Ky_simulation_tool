Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
. (Join-Path $Root "scripts\toolbox_actions.ps1")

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
$status.Text = Get-ToolboxStatusText -Root $Root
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

$actions = Get-ToolboxActions -Root $Root
for ($i = 0; $i -lt $actions.Count; $i++) {
  $action = $actions[$i]
  $x = 28 + (($i % 3) * 240)
  $y = 100 + ([math]::Floor($i / 3) * 66)
  New-Button $action.Label $x $y {
    Invoke-ToolboxAction -Action $action -Root $Root
    $status.Text = Get-ToolboxStatusText -Root $Root
  }.GetNewClosure()
}

[void] $form.ShowDialog()
