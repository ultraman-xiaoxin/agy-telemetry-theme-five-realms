# UTF-8 PowerShell script
$ErrorActionPreference = 'Stop'
$SourceRoot = Split-Path -Parent $PSScriptRoot
$TargetDir = Join-Path $env:USERPROFILE ".gemini\antigravity\plugin_data\agy-telemetry-monitor\themes\five-realms"

New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $TargetDir "assets") | Out-Null

foreach ($f in @("theme.json", "index.html", "styles.css", "app.js")) {
  Copy-Item -Force (Join-Path $SourceRoot $f) (Join-Path $TargetDir $f)
}
Copy-Item -Force -Recurse (Join-Path $SourceRoot "assets\*") (Join-Path $TargetDir "assets")

Write-Host "已安装主题包 [五境观测录] 至: $TargetDir" -ForegroundColor Green
Write-Host "请在 AGY 监测面板侧边栏「界面皮肤」点击刷新并一键切换。"
