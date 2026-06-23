$ErrorActionPreference = "Stop"
$ProjectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path

function Read-Part {
  param([string] $Name)
  $path = Join-Path $ProjectRoot $Name
  if (Test-Path -LiteralPath $path) {
    return (Get-Content -LiteralPath $path -Raw -Encoding UTF8)
  }
  return ""
}

function Html-Escape {
  param([string] $Text)
  return [System.Net.WebUtility]::HtmlEncode($Text)
}

$projectName = "{{PROJECT_NAME}}"
$generatedAt = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

$files = @(
  "01_sample_input.md",
  "02_lighting_recommendation.md",
  "03_fov_lens_result.md",
  "04_mechanical_layout.md",
  "05_test_plan.md",
  "06_risk_review.md"
)

$md = "# Technical Proposal`r`n`r`n"
$md += "Project: $projectName`r`n`r`n"
$md += "Generated at: $generatedAt`r`n`r`n"
$md += "## Summary`r`n`r`n"
$md += "- This is an early technical proposal for sample analysis and verification planning.`r`n"
$md += "- First verify stable visibility, then discuss algorithm, speed, and rejection mechanism.`r`n"
$md += "- Representative samples, borderline samples, site dimensions, and acceptance criteria are required.`r`n`r`n"

foreach ($file in $files) {
  $md += "`r`n---`r`n`r`n"
  $md += (Read-Part $file)
  $md += "`r`n"
}

$md += "`r`n---`r`n`r`n"
$md += "## Next Actions`r`n`r`n"
$md += "1. Collect representative good, bad, borderline, and difficult samples.`r`n"
$md += "2. Test multiple lighting methods and confirm the most stable imaging condition.`r`n"
$md += "3. Confirm FOV, working distance, lens focal length, and camera resolution.`r`n"
$md += "4. Finish mechanical layout and adjustment mechanism planning.`r`n"
$md += "5. Evaluate algorithm and control timing only after visibility is confirmed.`r`n"

$mdPath = Join-Path $ProjectRoot "07_technical_proposal.md"
Set-Content -LiteralPath $mdPath -Value $md -Encoding UTF8

$htmlBody = Html-Escape $md
$htmlBody = $htmlBody -replace "`r`n", "`n"
$htmlBody = $htmlBody -replace "`n", "<br>`n"

$html = @"
<!doctype html>
<html lang="zh-CN">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Technical Proposal - $projectName</title>
  <style>
    body { font-family: "Microsoft YaHei UI", "Segoe UI", Arial, sans-serif; margin: 0; background: #f5f7fa; color: #1f2933; }
    header { background: #203040; color: white; padding: 24px 32px; }
    main { max-width: 1050px; margin: 0 auto; padding: 24px; }
    article { background: white; border: 1px solid #d8dee8; border-radius: 8px; padding: 24px; line-height: 1.75; }
  </style>
</head>
<body>
  <header>
    <h1>Technical Proposal</h1>
    <p>$projectName</p>
  </header>
  <main>
    <article>$htmlBody</article>
  </main>
</body>
</html>
"@

$htmlPath = Join-Path $ProjectRoot "07_technical_proposal.html"
Set-Content -LiteralPath $htmlPath -Value $html -Encoding UTF8

Write-Host "Generated:"
Write-Host $mdPath
Write-Host $htmlPath
try {
  Start-Process -FilePath $htmlPath
} catch {
  Write-Host "HTML generated, but automatic opening was blocked."
}
