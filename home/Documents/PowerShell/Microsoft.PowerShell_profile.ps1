# Windows ではコピーで配置するのでリンク先からは辿れない。
# dotfiles の置き場所はマシンごとに違うため、適用時にリポジトリのパスを埋め込む
function dotup {
    mise -C '{{ vars.dotfiles_root }}' run update
}

# 公開リポジトリに載せられないマシン固有の設定
$localProfile = Join-Path (Split-Path $PROFILE) 'Microsoft.PowerShell_profile.local.ps1'
if (Test-Path $localProfile) { . $localProfile }
Remove-Variable localProfile

Invoke-Expression (&starship init powershell)
