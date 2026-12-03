# Quinault Mackey's NeoVim Configuration

A [LazyVim](https://github.com/LazyVim/LazyVim)-based Neovim setup for Python, Rust and C/C++ work, with
first-class testing, git review, task running, Claude Code integration and nicely rendered Markdown.

Requires **Neovim 0.11+** (developed on 0.12), `git`, a [Nerd Font](https://www.nerdfonts.com/) and `node`/`npm`
(for the Markdown preview).

## Install

```sh
git clone <this-repo> ~/.config/nvim
nvim   # lazy.nvim bootstraps itself and installs every plugin on first launch
```

Mason installs language servers and tools on first launch, so give it a minute. Run `:checkhealth` if
something looks off.

## Layout

```text
init.lua                  -- loads config.lazy, sets *.mmd to markdown
lazyvim.json              -- enabled LazyVim extras
lua/config/
  lazy.lua                -- lazy.nvim bootstrap + spec
  options.lua             -- editor options (4-space indent, rounded borders, ...)
  keymaps.lua             -- (empty) personal keymaps
  autocmds.lua            -- CMake format-on-save, markdown prose settings
lua/plugins/              -- one file per concern, merged over LazyVim's defaults
  claude.lua  clangd.lua  cmake.lua  crates.lua  diffview.lua  markdown.lua
  markdown-preview.lua  mermaid.lua  neotest.lua  snacks.lua  ui.lua  venv-selector.lua
```

## Plugins

### Enabled LazyVim extras (`lazyvim.json`)

| Extra | What it gives you |
|---|---|
| `dap.core` | Debugging with nvim-dap and its UI |
| `editor.harpoon2` | Pin files and jump between them |
| `editor.overseer` | Task runner (build, test, scripts) |
| `lang.clangd` | C/C++ LSP and tooling |
| `lang.markdown` | Markdown LSP (marksman), formatting and in-buffer rendering |
| `lang.python` | Python LSP, formatting, debugging and pytest |
| `lang.rust` | rustaceanvim, rust-analyzer and cargo integration |
| `test.core` | neotest with a test summary and output panel |

### Added by this config

| Plugin | Purpose |
|---|---|
| [claudecode.nvim](https://github.com/coder/claudecode.nvim) | Claude Code in a Neovim terminal, with diff review |
| [diffview.nvim](https://github.com/sindrets/diffview.nvim) | Side-by-side diffs, merge conflicts and file history |
| [neotest-ctest](https://github.com/orjangj/neotest-ctest) | CTest adapter (GoogleTest, Catch2, doctest) for neotest |
| [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim) | Renders Markdown in the buffer (tables, headings, code, checkboxes) |
| [markdown-preview.nvim](https://github.com/iamcco/markdown-preview.nvim) | Live browser preview with tables, Mermaid and KaTeX |
| [mermaid.nvim](https://github.com/kevalin/mermaid.nvim) | Mermaid syntax support (`*.mmd` opens as markdown) |
| [crates.nvim](https://github.com/saecki/crates.nvim) | Dependency versions and upgrades in `Cargo.toml` |
| [venv-selector.nvim](https://github.com/linux-cultist/venv-selector.nvim) | Pick a Python virtualenv |
| [tiny-inline-diagnostic.nvim](https://github.com/rachartier/tiny-inline-diagnostic.nvim) | Tidy inline diagnostics |
| [nvim-treesitter-context](https://github.com/nvim-treesitter/nvim-treesitter-context) | Sticky function/class header |
| [smear-cursor.nvim](https://github.com/sphamba/smear-cursor.nvim) | Smooth cursor trail |
| neocmakelsp (via Mason) | CMake language server, formatting on save |

Everything else (snacks.nvim, telescope, blink.cmp, noice, which-key, lualine, bufferline, gitsigns, trouble,
flash, conform, nvim-lint, ...) comes from LazyVim itself.

## Keybindings

`<leader>` is `Space`. Press it and wait, and which-key shows what is available.

### Testing (neotest: pytest, `cargo test`, CTest)

| Key | Action |
|---|---|
| `<leader>tt` | Run nearest test |
| `<leader>tf` | Run tests in the current file |
| `<leader>tv` | Run nearest test with extra args (prompts; defaults `-s -v` for Python, `--output-on-failure` for C/C++) |
| `<leader>to` | Show test output |
| `<leader>ts` | Toggle test summary |
| `<leader>tS` | Stop running tests |

`<leader>tv` args are ignored for Rust, which already runs with `--nocapture`. LazyVim's `test.core` also
provides more keys, such as `<leader>tT` (run all test files), `<leader>tl` (run last), `<leader>tw` (watch)
and `<leader>td` (debug nearest).

### Git (Diffview)

| Key | Action |
|---|---|
| `<leader>gv` | Diff the working tree |
| `<leader>gV` | History of the current file |
| `<leader>gH` | History of the branch |
| `<leader>gq` | Close Diffview |

LazyVim's own git keys still work, for example `<leader>gg` for lazygit.

### Harpoon

| Key | Action |
|---|---|
| `<leader>H` | Pin the current file |
| `<leader>h` | Open the pinned-files menu |
| `<leader>1` to `<leader>5` | Jump to pinned file 1 to 5 |

### Overseer (tasks)

| Key | Action |
|---|---|
| `<leader>oo` | Run a task |
| `<leader>ow` | Toggle the task list |
| `<leader>ot` | Task action |

### Claude Code

| Key | Action |
|---|---|
| `<leader>ac` | Toggle Claude |
| `<leader>af` | Focus Claude |
| `<leader>ar` / `<leader>aC` | Resume / continue a session |
| `<leader>am` | Select model |
| `<leader>ab` | Add the current buffer |
| `<leader>as` | Send the selection (visual mode), or add the file in a file tree |
| `<leader>aa` / `<leader>ad` | Accept / deny a diff |

### Markdown and Python

| Key | Action |
|---|---|
| `<leader>cp` | Toggle browser Markdown preview |
| `<leader>um` | Toggle in-buffer Markdown rendering |
| `<leader>vs` | Select Python virtualenv |

### Handy LazyVim defaults

| Key | Action |
|---|---|
| `<leader><space>` / `<leader>/` | Find files / grep the project |
| `<leader>e` | File explorer (docked on the right in this config) |
| `<leader>ca` / `<leader>cr` / `<leader>cf` | Code action / rename / format |
| `<leader>xx` | Diagnostics list (Trouble) |
| `<leader>uf` | Toggle format-on-save |
| `<leader>l` | Lazy plugin manager |
| `<leader>cm` | Mason |

## Notes and tips

- **Markdown:** `<leader>um` renders tables and headings inside Neovim. `<leader>cp` opens a browser preview,
  which is the place to see Mermaid diagrams. Markdown linting (markdownlint) is disabled on purpose.
- **Diagnostics:** shown inline by tiny-inline-diagnostic, so the default virtual text is turned off.
- **Indent:** 4 spaces everywhere. clangd's fallback style is also set to 4 spaces so format-on-save agrees.
- **CMake files** always format on save, even if autoformat is toggled off with `<leader>uf`.
- **Terminal and explorer:** floating terminals are 80% of the screen, and the snacks explorer opens on the right.
- **C/C++ tests** need a CMake project with CTest tests registered (`enable_testing()` and `add_test()`).
- **Updating:** `:Lazy sync` updates plugins and rewrites `lazy-lock.json`. Commit the lockfile to keep
  installs reproducible. Plugin update checks run in the background without notifications.
- **Cursor trail:** delete the `smear-cursor.nvim` block in `lua/plugins/ui.lua` if you don't like it.
- **Colors:** tokyonight "night" is the colorscheme.

## Credits

Built on [LazyVim](https://github.com/LazyVim/LazyVim) and [lazy.nvim](https://github.com/folke/lazy.nvim) by
Folke Lemaitre.
