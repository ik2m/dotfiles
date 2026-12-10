# コメントの方針

**コードを読めばわかることはコメントに書かない。**

コメントは「コードから読み取れないこと」だけを書く。具体的には、なぜその実装を選んだのか、
なぜ単純な書き方ではダメなのか、外部仕様やデータ由来の制約、ハマりどころなど。

迷ったら「このコメントを消して困る人がいるか」で判断する。困らないなら消す。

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

# Chrome DevTools MCP

WSL では、chrome-devtools MCP を使う前に `start-chrome-debug` を実行して Windows 側の
Chrome をリモートデバッグ付きで起動しておく。起動していないと MCP が接続できない。

---

# マシン固有の指示

@~/.claude/CLAUDE.local.md
