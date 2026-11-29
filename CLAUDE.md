# CLAUDE.md

Guidance for Claude Code when working in this repository.

## What this is

Scott's personal Neovim configuration, a fork of kickstart-modular.nvim. This directory **is** `~/.config/nvim`. It targets **Neovim 0.12+** on macOS (Apple Silicon) and uses **lazy.nvim** for plugins and **Mason** for language servers and tools. There is no build step or test suite.

## Layout

- `init.lua` — options that must load first (leader keys, `have_nerd_font`), then `lua/options.lua`, `lua/keymaps.lua`, `lua/lazy-plugins.lua`.
- `lua/kickstart/plugins/*.lua` — the kickstart core plugins (lspconfig, cmp, conform, lint, treesitter, telescope, mini, debug, …), each listed explicitly in `lua/lazy-plugins.lua`.
- `lua/plugins/*.lua` — Scott's own additions, **one plugin per file**, all loaded by `{ import = 'plugins' }`. A new file here needs no other registration.
- `selene.toml` + `neovim.yml` — selene config (the `neovim` std knows about the `vim` global).
- `yamllint.yaml` — default yamllint rules; `lint.lua` points `YAMLLINT_CONFIG_FILE` at it.
- `.stylua.toml` — formatting: 2-space indent, single quotes, no call parentheses, 160 columns.

## Checks to run after every Lua edit

```zsh
stylua --check lua/ init.lua    # formatting; run `stylua <file>` to fix
selene lua/ init.lua            # lint; must report 0 errors and 0 warnings
```

Both are installed by Mason (`~/.local/share/nvim/mason/bin/`). Then load the config headless to catch runtime errors:

```zsh
nvim --headless "+Lazy! sync" +qa
nvim --headless -c 'checkhealth kickstart' -c 'qa'
```

## Conventions

- **No Node.js.** Don't add tools or language servers that Mason installs through npm (yamlls, jsonls, prettier, copilot, …). Prefer native binaries or Python packages.
- **nvim-treesitter is on the `main` branch** (the rewrite). Plugins that depend on it must use their `main`-compatible branch, e.g. nvim-treesitter-textobjects `branch = 'main'`. Parsers to install up front are listed in `ts.install { … }` in `treesitter.lua`.
- **LSP servers** go in the `servers` table in `lspconfig.lua`. They are applied with `vim.lsp.config` + `vim.lsp.enable` (mason-lspconfig v2 no longer has `handlers`). Extra Mason tools (formatters, linters, debugpy) go in the `ensure_installed` list next to it.
- **Formatters** go in `conform.lua` (`formatters_by_ft`); anything without one falls back to its language server. **Linters** go in `lint.lua` (`linters_by_ft`); linters whose program is not installed are skipped.
- **Lazy-load** new plugins with `cmd`, `keys`, `ft` or `event` where possible.
- Add a short comment at the top of each new plugin file saying what it does and any requirement (e.g. "needs `luajit`").
- Write keymap descriptions in the kickstart style: `'[T]est: run [F]ile'`.

## Leader-key prefixes already in use

Check before adding a keymap (`:Telescope keymaps` lists them all). Register new groups in `which-key.lua`.

| Prefix | Used for |
|---|---|
| `<leader>s` | Telescope search (`<leader>sy` = yank history) |
| `<leader>t` | Toggles (`<leader>tt` terminal, …) |
| `<leader>T` | Tests (neotest) |
| `<leader>d` | Debug helpers for Python tests (`dm`, `dc`) |
| `<leader>b` / `<leader>B` | Breakpoints (and `bq`/`bQ`/`bc` buffer/quit commands) |
| `<leader>c` | Claude Code (claudecode.nvim) |
| `<leader>r` | REPL (iron.nvim) |
| `<leader>n` | New docstring (neogen) |
| `<leader>a` / `<leader>A` | Swap parameter with next / previous |
| `<leader>g` | Git: lazygit, diffview |
| `<leader>h` | Git hunks (gitsigns) |
| `<leader>x` | Trouble lists |
| `<leader>u` | Built-in undo tree |
| `<leader>f` | Format buffer |
| `<leader>q` | Diagnostics to quickfix |

Bracket motions in use: `]f` `[f` `]F` `[F` (functions), `]]` `[[` (classes), `]T` `[T` (failed tests), `]c` `[c` (git hunks), plus Neovim's defaults (`]d`, `]q`, …).

Text objects come from **mini.ai**: `af`/`if` = function definition and `ac`/`ic` = class (Treesitter, linewise), `aF`/`iF` = function call, `aa`/`ia` = argument.

## Git

Scott pulls this repo onto his Mac with `git pull`. Commit with a clear subject and a body that says why. Ask before force-pushing or rewriting history.
