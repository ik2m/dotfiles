# mise dot apply の pre-dotfiles フックから呼ばれる。
# 開発者モードの無い Windows では symlink が黙ってコピーになり、mise はそれを自分が置いたもの
# と見なさないため、ソース変更時に上書きを拒否して apply が止まる。マシンごとに事情が違うので、
# 初回だけ聞いてリポジトリ管理外の config.local.toml に記録する。

$localConfig = Join-Path $HOME '.config/mise/config.local.toml'

if ($env:MISE_DOTFILES_DEFAULT_MODE) { exit 0 }
if ((Test-Path $localConfig) -and (Select-String -Path $localConfig -Pattern 'default_mode' -Quiet)) { exit 0 }

$mode = 'copy'
if (-not [Console]::IsInputRedirected) {
    Write-Host 'このマシンで dotfiles をどう配置しますか? (初回のみ。config.local.toml に記録します)'
    Write-Host '  [c] copy    (既定。開発者モードが無くても動く)'
    Write-Host '  [s] symlink (開発者モードが有効な場合のみ)'
    $answer = Read-Host '選択 [c/s]'
    if ($answer -match '^\s*s') { $mode = 'symlink' }
}

# mise settings set は本来 ~/.config/mise/config.toml に書くが、そこは dotfiles 管理下なので
# 書き込み先を config.local.toml に差し替える。そのせいで本物の config.toml が
# 非グローバル扱いになり警告が出るので stderr は捨てる
$env:MISE_GLOBAL_CONFIG_FILE = $localConfig
mise settings set dotfiles.default_mode $mode 2>$null
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
if ($mode -eq 'symlink') {
    mise settings set dotfiles.windows_symlinks true 2>$null
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

Write-Host "dotfiles.default_mode = $mode を $localConfig に記録しました"
