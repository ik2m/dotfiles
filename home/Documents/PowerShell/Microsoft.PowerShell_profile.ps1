function dotup { mise run dotup }

# 公開リポジトリに載せられないマシン固有の設定
$localProfile = Join-Path (Split-Path $PROFILE) 'Microsoft.PowerShell_profile.local.ps1'
if (Test-Path $localProfile) { . $localProfile }
Remove-Variable localProfile

Invoke-Expression (&starship init powershell)
