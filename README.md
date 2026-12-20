# nvim

個人用の Neovim 設定です。プラグインは [lazy.nvim](https://github.com/folke/lazy.nvim) で管理し、LSP は Neovim 本体の `vim.lsp.config` / `vim.lsp.enable` で設定しています。

## 概要

| 項目 | 内容 |
| --- | --- |
| プラグイン管理 | lazy.nvim（初回起動時に自動で clone） |
| カラースキーム | cyberdream.nvim（背景透過） |
| 補完 | blink.cmp（`super-tab` プリセット）、LuaSnip + friendly-snippets |
| AI | GitHub Copilot（LSP のインライン補完）、CodeCompanion（Kiro / Claude Code を ACP で接続） |
| フォーマット | conform.nvim（保存時に自動整形） |
| ファイル操作 | oil.nvim、snacks.nvim（explorer / picker） |
| Git | gitsigns、vim-fugitive、diffview、gitgraph、blame.nvim |
| UI | lualine、bufferline（タブ表示）、noice + nvim-notify、nvim-scrollbar、tiny-inline-diagnostic、trouble.nvim |
| その他 | flash.nvim、nvim-surround、nvim-autopairs、emmet-vim、undo-glow、no-neck-pain、tagbar、nvim-dap-ui |

### ディレクトリ構成

```
.
├── init.lua               # エントリポイント
└── lua/
    ├── settings.lua       # 基本オプション
    ├── keymaps.lua        # 共通キーマップ
    ├── plugins/
    │   ├── init.lua       # lazy.nvim のブートストラップ
    │   ├── general.lua    # 一般プラグイン
    │   └── lsp.lua        # LSP・補完・フォーマッタ
    └── snippets/          # LuaSnip 用の自作スニペット
```

## 依存関係

### 必須

| ツール | 用途 |
| --- | --- |
| Neovim 0.12 以降 | `vim.lsp.config` / `vim.lsp.inline_completion` を使用 |
| git | lazy.nvim とプラグインの取得、Git 連携 |
| Nerd Font | アイコン表示 |
| tree-sitter CLI | tree-sitter-manager.nvim によるパーサのビルド |
| cargo (Rust) | blink.cmp の fuzzy matcher と blink.nvim のビルド |
| make / C コンパイラ | LuaSnip の `install_jsregexp` |
| ripgrep / fd | snacks.nvim の grep・ファイル検索 |

### LSP サーバー

使う言語のものだけ入れれば動きます。

| 言語 | サーバー | 実行ファイル / 導入例 |
| --- | --- | --- |
| Lua | lua_ls | `lua-language-server` |
| Python | pylsp | `pip install python-lsp-server` |
| Rust | rust_analyzer | `rustup component add rust-analyzer`（`clippy` も使用） |
| Go | gopls | `go install golang.org/x/tools/gopls@latest` |
| C / C++ | clangd | `clangd` |
| HTML | html | `npm i -g vscode-langservers-extracted` |
| Bash / Zsh | bashls | `npm i -g bash-language-server` |
| YAML | yamlls | `npm i -g yaml-language-server` |
| Terraform / OpenTofu | terraformls | `terraform-ls` |
| Protobuf | buf_ls | `buf` |
| Markdown | markdown_oxide | `markdown-oxide` |
| TypeScript / JavaScript | typescript-tools.nvim | `npm i -g typescript` |
| Scala / Java | nvim-metals | Java + Coursier（`:MetalsInstall`） |
| Lean | lean.nvim | `elan` |
| Copilot | copilot | `npm i -g @github/copilot-language-server`、初回は `:LspCopilotSignIn` |

### フォーマッタ（conform.nvim）

保存時に実行されます。見つからない場合は LSP のフォーマットにフォールバックします。

| 言語 | フォーマッタ |
| --- | --- |
| Lua | stylua |
| C / C++ / CMake | clang-format、cmake-format |
| Python | isort、black |
| Go | gofmt、goimports |
| Rust | rustfmt |
| YAML | yamlfmt |
| TOML | tombi |
| Protobuf | buf |
| Dockerfile | dockerfmt |
| Terraform | terraform fmt |
| Ansible | ansible-lint |
| HTML / CSS | js-beautify（html-beautify / css-beautify） |
| JS / TS / JSON / Astro | biome、prettierd、prettier |
| Markdown | markdownlint-cli2 |
| SQL | sqlfmt、sqruff |
| PostgreSQL | pg_format |
| CockroachDB | crlfmt |

### AI（CodeCompanion）

| アダプタ | 必要なもの |
| --- | --- |
| kiro（デフォルト） | `kiro-cli`（事前に `kiro-cli login`） |
| claude_code | `npm i -g @agentclientprotocol/claude-agent-acp`、`claude` CLI でログイン済みであること |

## キーマップ

Leader キーは `<Space>` です。

### 基本操作

| モード | キー | 動作 |
| --- | --- | --- |
| Insert | `jj` / `jJ` | Normal モードに戻る |
| Normal | `sv` | ウィンドウを垂直分割 |
| Normal | `ss` | ウィンドウを水平分割 |
| Normal | `sh` / `sj` / `sk` / `sl` | 左 / 下 / 上 / 右のウィンドウへ移動 |
| Normal | `sH` / `sJ` / `sK` / `sL` | ウィンドウを左 / 下 / 上 / 右端へ移動 |
| Normal | `<Leader>n` | 新しいタブを開く |
| Normal | `<Leader>h` | 検索ハイライトを消す（`:nohlsearch`） |
| Normal | `<Leader>w` | ウィンドウサイズ変更モード（winresizer） |
| Normal / Visual / Op | `<Leader>z` | NoNeckPain（中央寄せ表示）の切り替え |
| Normal / Visual / Op | `<Leader>ff` | Flash でジャンプ |
| Normal | `<Leader>s` | Tagbar の表示切り替え |

### LSP・補完

| モード | キー | 動作 |
| --- | --- | --- |
| Normal | `<Leader>ld` | 定義へ移動 |
| Normal | `<Leader>ly` | 型定義へ移動 |
| Normal | `<Leader>lr` | 参照一覧 |
| Normal | `<Leader>li` | 実装へ移動 |
| Normal | `<Leader>e` | カーソル下の診断を表示 |
| Normal | `<Leader>xx` / `<Leader>xX` | Trouble で全診断 / 現在のバッファの診断一覧 |
| Normal | `<Leader>xl` / `<Leader>xq` | Trouble で location list / quickfix list |
| Normal | `<Leader>cs` / `<Leader>cl` | Trouble でドキュメントシンボル / LSP 定義・参照など |
| Insert | `<Tab>` | 補完メニューの確定（blink `super-tab`）、メニューが無ければ Copilot の候補を確定 |
| Insert | `<M-]>` / `<M-[>` | Copilot の次 / 前の候補 |
| Insert | `<C-e>` | Emmet の展開 |

### ファイル・検索

| モード | キー | 動作 |
| --- | --- | --- |
| Normal | `<C-a>` | Snacks explorer を開く |
| Normal | `<Leader>pp` | Snacks picker を開く |
| Normal | `<Leader>pf` | ファイル検索 |
| Normal | `<Leader>pg` | grep |
| Normal | `<Leader>pr` | 最近開いたファイル |
| Normal | `<Leader>pn` | 直前の通知を表示（Noice） |
| Normal | `<Leader>oi` | Oil で親ディレクトリを開く（フロート） |
| Normal | `<Leader>oo` | Oil でカレントディレクトリを開く（フロート） |
| Normal | `<Leader>@` | LuaSnip のスニペットファイルを編集 |

### Git

| モード | キー | 動作 |
| --- | --- | --- |
| Normal | `<Leader>gd` | Diffview で `HEAD~1` との差分を開く |
| Normal | `<Leader>gD` | Diffview を閉じる |
| Normal | `<Leader>gf` | 現在のファイルの履歴を表示 |
| Normal | `<Leader>gl` | コミットグラフ（現在のブランチ） |
| Normal | `<Leader>gL` | コミットグラフ（全ブランチ） |
| Normal | `<Leader>gb` | Blame の表示切り替え |

### AI（CodeCompanion）

| モード | キー | 動作 |
| --- | --- | --- |
| Normal / Visual | `<Leader>cc` | `:CodeCompanion`（インライン） |
| Normal / Visual | `<Leader>ca` | アクション一覧 |
| Normal / Visual | `<Leader>cd` | チャットの表示切り替え |
| Command | `cc` | `CodeCompanion` に展開 |

### ハイライト付きの既定操作（undo-glow）

既定のキーを上書きし、操作した範囲をハイライトします。

| モード | キー | 動作 |
| --- | --- | --- |
| Normal | `u` / `U` | Undo / Redo |
| Normal | `p` / `P` | 下 / 上にペースト |
| Normal | `n` / `N` | 次 / 前の検索結果 |
| Normal | `*` / `#` | カーソル下の単語で前方 / 後方検索 |
| Normal / Visual | `gc` | コメント切り替え |
| Normal | `gcc` | 行コメント切り替え |

## スニペット

`lua/snippets/` に置いた Lua ファイルを LuaSnip が読み込みます。

| ファイル | トリガー | 展開内容 |
| --- | --- | --- |
| `all.lua` | `hello` | `Hello, world!` |
| `all.lua` | `todo` | `// TODO: ` |
| `javascript.lua` | `log` | `console.log();` |

## ライセンス

[MIT No Attribution](LICENSE)
