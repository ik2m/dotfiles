# 何をどこに書くか

- コードには How
- テストコードには What
- コミットログには Why
- コードコメントには Why not

---

# デザインの方針

不要なセカンダリラベルや説明を避ける。レイアウトに説明させる。

---

# JavaScript / TypeScript のツール

新規プロジェクトでは次を使う。

- パッケージマネージャーは pnpm
- lint は oxlint、format は oxfmt
- Vite+ (vite plus)

既存のプロジェクトでは、lockfile (`package-lock.json` / `yarn.lock` / `pnpm-lock.yaml`) と導入済みのツールに合わせる。

---

# GitHub リポジトリの初期設定

GitHub リポジトリを新しく作ったときや、リポジトリの初期セットアップをするときは、
`mise run repo-setup` (マージ後にブランチを自動削除する設定など) を実行するかユーザーに聞く。

---

# Chrome DevTools MCP

WSL では、chrome-devtools MCP を使う前に `start-chrome-debug` を実行して Windows 側の
Chrome をリモートデバッグ付きで起動しておく。起動していないと MCP が接続できない。

---

# マシン固有の指示

@~/.claude/CLAUDE.local.md
