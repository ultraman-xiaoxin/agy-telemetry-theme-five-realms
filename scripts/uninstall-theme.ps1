# UTF-8 PowerShell script
$ErrorActionPreference = 'Stop'
$TargetDir = Join-Path $env:USERPROFILE ".gemini\antigravity\plugin_data\agy-telemetry-monitor\themes\five-realms"
if (Test-Path $TargetDir) {
  Remove-Item -Recurse -Force $TargetDir
  Write-Host "已卸载主题包 [五境观测录]，监测面板将自动使用默认 Crisp Bento 主题。" -ForegroundColor Yellow
} else {
  Write-Host "未检测到已安装的 five-realms 主题包。"
}
