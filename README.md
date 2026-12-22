# dotfiles

Personal configuration managed with [stow](https://www.gnu.org/software/stow/).

## Structure

```
dotfiles/
├── KEYMAPS.md                # Neovim keymap reference
├── claude/
│   └── .claude/
│       ├── CLAUDE.md             # global Claude Code rules
│       └── skills/
│           └── commit/SKILL.md   # /commit skill
├── fish/
│   └── .config/
│       └── fish/
│           └── config.fish
├── fzf/
│   └── .local/
│       └── bin/
│           └── fzf-preview  # preview for Ctrl+T and yazi `z`: images, PDFs, text, folders
├── fontconfig/
│   └── .config/
│       └── fontconfig/
│           └── fonts.conf   # Noto CJK JP for Japanese text
├── foot/
│   └── .config/
│       └── foot/
│           └── foot.ini
├── kitty/
│   └── .config/
│       └── kitty/
│           └── kitty.conf      # default terminal; renders herdr pane images (yazi previews)
├── git/
│   └── git/
│       └── ignore                 # global gitignore (`.pi/hindsight/*`)
├── hypr/
│   └── .config/
│       └── hypr/
│           ├── hyprland.lua      # Hyprland entry point
│           ├── user-config.lua   # User settings & variables
│           ├── user-keybinds.lua # User keybinds
│           └── user-rule.lua     # Window rules
├── lazygit/
│   └── .config/
│       └── lazygit/
│           └── config.yml
├── nvim/
│   └── .config/
│       └── nvim/
│           ├── init.lua
│           └── lua/
│               ├── config/
│               │   ├── autocmds.lua
│               │   ├── keymaps.lua
│               │   └── options.lua
│               └── plugins/       # one file per concern, lazy.nvim auto-imports the dir
│                   ├── colorscheme.lua
│                   ├── completion.lua
│                   ├── dap.lua
│                   ├── editor.lua
│                   ├── formatting.lua
│                   ├── fzf.lua
│                   ├── lsp.lua
│                   ├── lualine.lua
│                   ├── markdown.lua
│                   ├── neo-tree.lua
│                   ├── neotest.lua
│                   ├── snacks.lua
│                   └── treesitter.lua
├── pi/
│   └── .pi/
│       └── agent/
│           ├── APPEND_SYSTEM.md        # extra system-prompt rules
│           ├── hindsight.json          # pi-hindsight memory endpoint & banks
│           ├── settings.json           # models, packages, subagent models
│           ├── themes/
│           │   └── dark-noborder.json  # borderless dark theme
│           └── extensions/
│               ├── commit.ts           # /commit command + validating commit tool
│               ├── herdr-agent-state.ts # installed by herdr: reports pi state to herdr
│               ├── learning-mode.ts    # /learn Socratic tutor mode
│               ├── minimal-editor.ts   # borderless `>` input editor
│               └── pi-permission-system/
│                   └── config.json    # tool/permission rules (rm ask/deny, sudo ask, .env ask)
├── noctalia/
│   └── .config/
│       └── noctalia/
│           ├── config.toml      # Noctalia shell config (bar, launcher, screenshots via satty)
├── herdr/
│   └── .config/
│       ├── herdr/
│       │   ├── config.toml          # tmux-like keys and look
│       │   ├── workspace-picker.sh  # prefix+t zoxide/fd workspace picker
│       │   └── plugins/config/herdr-bar/config.json  # herdr-bar options
│       └── herdr-automatic-rename/
│           └── config.sh            # tab naming style
├── tmux/
│   └── .tmux.conf
├── xdg/
│   └── .config/
│       └── mimeapps.list    # default apps: zen for web and PDF, yazi for folders
└── yazi/
    ├── .config/
    │   └── yazi/
    │       ├── keymap.toml  # `z` runs the fzf-preview plugin
    │       ├── plugins/
    │       │   └── fzf-preview.yazi/main.lua  # built-in fzf plugin plus a preview
    │       ├── theme.toml   # catppuccin on black, same as herdr and fzf
    │       └── yazi.toml    # open files in nvim in the same pane
    └── .local/share/applications/
        └── yazi.desktop     # opens yazi in kitty, so it can be the folder handler
```

## Prerequisites

| Tool | Purpose | Install |
|------|---------|---------|
| [fish](https://fishshell.com/) | Shell | `sudo pacman -S fish` |
| [stow](https://www.gnu.org/software/stow/) | Symlink manager | `sudo pacman -S stow` |
| [neovim](https://neovim.io/) >= 0.10 | Editor | `sudo pacman -S neovim` |
| [kitty](https://sw.kovidgoyal.net/kitty/) | Terminal (Kitty graphics, so herdr can show images) | `sudo pacman -S kitty` |
| [foot](https://codeberg.org/dnkl/foot) | Previous terminal, config kept | `sudo pacman -S foot` |
| [Sarasa Gothic](https://github.com/be5invis/Sarasa-Gothic) | Japanese font (fontconfig) | `sudo pacman -S ttf-sarasa-gothic` |
| [Noto](https://fonts.google.com/noto) | Latin font, Japanese backup (fontconfig) | `sudo pacman -S noto-fonts noto-fonts-cjk` |
| [tmux](https://github.com/tmux/tmux) | Terminal multiplexer | `sudo pacman -S tmux` |
| [herdr](https://herdr.dev) | Terminal workspace manager for agents | see herdr.dev |
| [fzf](https://github.com/junegunn/fzf) | Fuzzy finder | `sudo pacman -S fzf` |
| [sesh](https://github.com/joshmedeski/sesh) | Session manager (tmux `prefix + T`) | `paru -S sesh-bin` |
| [fd](https://github.com/sharkdp/fd) | Directory search (sesh find fallback) | `sudo pacman -S fd` |
| [zoxide](https://github.com/ajeetdsouza/zoxide) | Smarter `cd` in fish | `sudo pacman -S zoxide` |
| [eza](https://github.com/eza-community/eza) | herdr workspace picker preview | `sudo pacman -S eza` |
| [poppler](https://poppler.freedesktop.org/) | PDF page previews in fzf (`pdftoppm`) | `sudo pacman -S poppler` |
| [jq](https://jqlang.org/) | JSON parsing in herdr scripts | `sudo pacman -S jq` |
| [tree](http://mama.indstate.edu/users/ice/tree/) | fzf directory preview | `sudo pacman -S tree` |
| [direnv](https://direnv.net/) | Per-directory env | `sudo pacman -S direnv` |
| [starship](https://starship.rs/) | Shell prompt | `sudo pacman -S starship` |
| [mise](https://mise.jdx.dev/) | Runtime version manager | `sudo pacman -S mise` |
| [JetBrainsMono Nerd Font](https://www.nerdfonts.com/) | Terminal font | `sudo pacman -S ttf-jetbrains-mono-nerd` |
| [paru](https://github.com/Morganamilo/paru) | AUR helper | `sudo pacman -S --needed base-devel && git clone https://aur.archlinux.org/paru.git && cd paru && makepkg -si` |
| [tree-sitter](https://github.com/tree-sitter/tree-sitter) | CLI for Treesitter parser compilation | `sudo pacman -S tree-sitter tree-sitter-cli` |
| [cargo-nextest](https://nexte.st/) | Rust test runner (required by neotest-rust) | `sudo pacman -S cargo-nextest` |
| [lazygit](https://github.com/jesseduffield/lazygit) | Git TUI | `sudo pacman -S lazygit` |
| [yazi](https://yazi-rs.github.io/) | File manager (herdr `C-a y`) | `sudo pacman -S yazi` |
| [lazydocker](https://github.com/jesseduffield/lazydocker) | Docker TUI | `paru -S lazydocker` |
| [unimatrix](https://github.com/will8211/unimatrix) | Matrix terminal effect | `paru -S unimatrix-git` |

## Installation

```bash
git clone https://github.com/<you>/dotfiles ~/dotfiles
cd ~/dotfiles
stow claude
stow fish
stow fontconfig
stow foot
stow fzf
stow git
stow kitty
stow nvim
stow lazygit
stow noctalia
stow tmux
stow herdr
stow pi
stow hypr
stow xdg
stow yazi
```

Tools that change default apps (`xdg-mime`, a browser's "make default") replace the `mimeapps.list` symlink with a plain file. Run `stow --adopt xdg` to pull the change into the repo and restore the link.

## File refs to the clipboard

`<leader>ca` copies an `@path:line` ref to the system clipboard – `@path:12` in normal mode, `@path:12-18` in visual mode. Paths are relative to the cwd when possible. No socket, no running agent required: paste the ref into pi, claude, or any terminal. In LSP-attached buffers, normal mode keeps LSP code actions; visual mode still copies the ref.

## pi agent

`pi/.pi/agent/` (stowed to `~/.pi/agent/`) configures the [pi coding agent](https://github.com/earendil-works/pi):

- **`settings.json`** – default, commit and subagent model (`deepseek/deepseek-flash`), default and commit thinking level, pi packages (`pi-web-access`, `pi-subagents`, `rpiv-ask-user-question`, `rpiv-todo`, `pi-lens`, `pi-fff`, `pi-permission-system`, `pi-notify`, `ponytail`), built-in MCP and `codemode`, subagent watchdog, and the `dark-noborder` theme
- **`extensions/commit.ts`** – `/commit` switches to the commit model, has the agent write a Conventional Commits message, then a `commit` tool validates it, stages everything and commits; tests in `extensions/tests/`
- **`extensions/pi-permission-system/`** – permission rules: everything allowed by default, `rm -rf` denied, `rm`/`sudo`/`.env` writes ask (audit log gitignored)
- **`extensions/minimal-editor.ts`** – replaces pi's bordered input editor with a `>` prompt
- **`extensions/learning-mode.ts`** – `/learn` toggles Socratic tutor mode: you write all the code, pi guides (edit/write tools blocked), `learning` shown in the footer; state resets each session
- **`APPEND_SYSTEM.md`** – extra system-prompt rules (read local files first, ask before destructive commands and commits, write simply, en dashes, no line wrapping)
- **`hindsight.json`** – points pi-hindsight at the memory server and the `memories` project bank (pi-hindsight is not in `packages` right now)

## Claude Code

`claude/.claude/` (stowed to `~/.claude/`) configures [Claude Code](https://claude.com/claude-code):

- **`CLAUDE.md`** – global rules (ask before destructive commands and commits, write simply, en dashes, grilling skill asks via the `AskUserQuestion` picker)
- **`settings.json`** – model, plugins, tmux-assistant-resurrect hooks, and agent teams with teammates in tmux split panes (`teammateMode: tmux`)
- **`skills/commit/`** – `/commit` skill with Conventional Commits rules

## fish

`fish/.config/fish/config.fish` sources the CachyOS fish config, then adds:

- zoxide init and `alias cd z`
- `alias vim nvim` / `alias vi nvim` / `alias yay paru`
- `herdr` with no args opens (or focuses) a workspace for the current dir, then attaches
- sources the herdr-automatic-rename shell hook, so tabs rename as soon as a command starts
- `FZF_CTRL_T_COMMAND` backed by `fd` (hidden files, node_modules/target/.git/.venv/dist excluded), previewed with `fzf-preview`

## tmux

`tmux/.tmux.conf` is managed by [tpm](https://github.com/tmux-plugins/tpm) (install with `git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm`, then `prefix + I`):

| Plugin | Purpose |
|--------|---------|
| [tmux-sensible](https://github.com/tmux-plugins/tmux-sensible) | Sane defaults |
| [tmux-window-name](https://github.com/ofirgall/tmux-window-name) | Automatic window names |
| [tmux-resurrect](https://github.com/tmux-plugins/tmux-resurrect) + [tmux-continuum](https://github.com/tmux-plugins/tmux-continuum) | Session save/restore (`@continuum-restore on`) |
| [vim-tmux-navigator](https://github.com/christoomey/vim-tmux-navigator) | Vim-aware pane navigation |
| [tmux-copycat](https://github.com/tmux-plugins/tmux-copycat) | Search pane content |

Keybinds (prefix is `C-a`):

- `C-a S` / `C-a V` – main-horizontal / main-vertical layout
- `C-a x` – kill pane; sessions survive destruction (`detach-on-destroy off`)
- `C-a T` – sesh session picker (tmux, configs, zoxide dirs, directory find, kill session)
- `C-a r` – reload config
- vi copy mode: `v` to select, `y` to copy-and-cancel

Status bar: `· PREFIX` indicator on `C-a`, session/host/time on the right, heavy pane borders with gruvbox colors.

## herdr

`herdr/.config/herdr/config.toml` mirrors the tmux setup: catppuccin on a black background, tab bar at the bottom with host and time, no outer pane frame. Plain `herdr` in fish starts the server if needed; herdr saves and restores sessions itself. Remove `~/.config/herdr/config.toml` before the first `stow herdr`.

Keybinds (prefix is `C-a`):

- `C-a v` / `C-a s` – split side by side / stacked
- `C-h/j/k/l` – move between nvim splits and herdr panes ([nvim-herdr-navigation](https://github.com/bojackduy/nvim-herdr-navigation); install the herdr side with `herdr plugin install bojackduy/nvim-herdr-navigation/herdr-vim-navigator`). `C-a h/j/l` also works.
- `C-a k` – herdr-bar command bar: fuzzy jump to an agent, tab, pane or workspace
- `C-a a` – hand the tab's name back to automatic naming
- `C-a x` – close pane
- `C-a d` – detach
- `C-a t` – pick a zoxide dir (`ctrl-f` for fd search, `ctrl-o` toggles the file preview), styled like the herdr-bar command bar and open or focus its workspace
- `C-a g` – lazygit in a split to the right; the pane closes when lazygit quits
- `C-a y` – yazi in a split to the right, same as lazygit
- `C-a w` – goto (session navigator); `C-a M-w` – built-in workspace picker
- `C-a r` – reload config; `C-a R` – resize mode
- `C-a ,` – settings
- `C-a e` – open scrollback in editor

Plugins (installed outside dotfiles, so install them on a new machine):

- [herdr-bar](https://github.com/jeffarese/herdr-bar) – `herdr plugin install --yes jeffarese/herdr-bar`. Only the command bar is used; its auto titles are off so they don't fight herdr-automatic-rename.
- [herdr-automatic-rename](https://github.com/qu8n/herdr-automatic-rename) – `herdr plugin install --yes qu8n/herdr-automatic-rename`. Names tabs like `[1] claude:login bug` or `[2] nvim`, lowercased. Tabs that already have a name are left alone until `C-a a`.
- [herdr-vim-navigator](https://github.com/bojackduy/nvim-herdr-navigation) – `herdr plugin install --yes bojackduy/nvim-herdr-navigation/herdr-vim-navigator`. herdr side of `C-h/j/k/l`.
- [herdr-mirror](https://github.com/nikok6/herdr-mirror) – `herdr plugin install --yes nikok6/herdr-mirror`. Shows workspaces from the SSH hosts in `~/.config/herdr-mirror/hosts.toml` (not in this repo) in the local list. Needs key login and a running herdr on the remote. Keep `AUTO_INDEX_WORKSPACES=0` in the herdr-automatic-rename config, or the two plugins rename the remote workspaces in a loop.

On a new machine, install the plugins first, then run `stow --no-folding herdr` and `herdr server reload-config`, and open a new fish shell so the rename hook loads. Without `--no-folding`, stow links all of `~/.config/herdr` into the repo when it doesn't exist yet, so plugins, logs and sessions end up in `~/dotfiles`. Update plugins with `herdr plugin update`.

Uninstalling a plugin leaves its open panes running; close them with `herdr pane close <id>`.

## git

`git/git/ignore` is installed as the global gitignore via `core.excludesFile` and excludes `.pi/hindsight/*` (pi-hindsight runtime state).

## Neovim Plugins

| Plugin | Purpose |
|--------|---------|
| [catppuccin/nvim](https://github.com/catppuccin/nvim) | Colorscheme (mocha, pure black bg – palette overrides inline in `colorscheme.lua`) |
| [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim) | File explorer |
| [fzf-lua](https://github.com/ibhagwan/fzf-lua) | Fuzzy finder (fzf-powered) |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Syntax highlighting & indent |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) + [mason.nvim](https://github.com/williamboman/mason.nvim) | LSP support |
| [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) | Autocompletion |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | Statusline |
| [nvim-autopairs](https://github.com/windwp/nvim-autopairs) | Auto bracket pairs |
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | Git decorations |
| [which-key.nvim](https://github.com/folke/which-key.nvim) | Keybinding hints |
| [nvim-dap](https://github.com/mfussenegger/nvim-dap) + [nvim-dap-ui](https://github.com/rcarriga/nvim-dap-ui) | Debugger (DAP) |
| [nvim-dap-go](https://github.com/leoluz/nvim-dap-go) | Go DAP adapter |
| [nvim-dap-python](https://github.com/mfussenegger/nvim-dap-python) | Python DAP adapter |
| [nvim-dap-virtual-text](https://github.com/theHamsta/nvim-dap-virtual-text) | Inline variable values while debugging |
| [neotest](https://github.com/nvim-neotest/neotest) + [neotest-rust](https://github.com/rouge8/neotest-rust), [neotest-golang](https://github.com/fredrikaverpil/neotest-golang), [neotest-python](https://github.com/nvim-neotest/neotest-python) | Test runner (Rust, Go, Python). Rust needs `cargo-nextest`. Output panel opens as 20% horizontal split |
| [flash.nvim](https://github.com/folke/flash.nvim) | Jump navigation with labels |
| [nvim-surround](https://github.com/kylechui/nvim-surround) | Surround motions |
| [snacks.nvim](https://github.com/folke/snacks.nvim) | Lazygit integration |
| [nvim-dap-envfile](https://github.com/ravsii/nvim-dap-envfile) | Auto-load `.env` into DAP configs |
| [markdown-preview.nvim](https://github.com/selimacerbas/markdown-preview.nvim) | Live browser markdown preview |
| [conform.nvim](https://github.com/stevearc/conform.nvim) | Code formatter (Python via ruff_format, SQL, JS/TS via eslint_d + prettier) |
| [auto-session](https://github.com/rmagatti/auto-session) | Automatic session management |
| [mini.bufremove](https://github.com/echasnovski/mini.bufremove) | Smart buffer deletion (retain splits) |

## LSP / Treesitter

Mason auto-installs the following language servers:

- `lua_ls` – Lua
- `pyright` – Python (auto-detects `.venv`/`venv` and sets `pythonPath`)
- `ts_ls` – TypeScript / JavaScript
- `eslint` – JavaScript / TypeScript linting
- `rust_analyzer` – Rust
- `gopls` – Go

Treesitter parsers: `lua`, `python`, `typescript`, `javascript`, `rust`, `go`, `sql`, `markdown`, `markdown_inline`

## LSP / Debug servers

Mason auto-installs:

- `codelldb` – Rust debugger
- `delve` – Go debugger
- `debugpy` – Python debugger

## Neovim Keymaps

See [KEYMAPS.md](KEYMAPS.md).
