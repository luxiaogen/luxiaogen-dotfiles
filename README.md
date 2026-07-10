# luxiaogen-dotfiles

**Language / 语言:** [English](README.md) | [简体中文](README.zh-CN.md)

Personal macOS dotfiles from `~/.config`, curated for version control.

This repository tracks **configuration only** (no secrets, no caches, no `node_modules`).  
Machine-local tools such as proxy clients, Raycast extensions, and AI agent runtimes stay on disk and are intentionally **not** synced here.

```
~/.config  →  this repo (.config/)
```

---

## Overview

| Category | Tools |
| --- | --- |
| **Window management** | AeroSpace (primary), yabai + skhd (legacy), Nehir, OmniWM, SketchyBar |
| **Terminal** | Kitty (primary), WezTerm, Ghostty |
| **Shell & prompt** | Fish, Starship |
| **Multiplexer** | tmux (primary), Zellij |
| **Editor** | Neovim (lazy.nvim), Helix, Zed |
| **File manager** | Yazi |
| **System / media** | btop, cava, fastfetch, neofetch, Karabiner-Elements |
| **Git** | global ignore patterns |

---

## Repository layout

```text
.config/
├── aerospace/          # Tiling WM (primary) + README
├── yabai/              # Legacy BSP tiling WM
├── skhd/               # Hotkeys for yabai
├── nehir/              # Alternative tiling WM settings
├── omniwm/             # OmniWM settings
├── sketchybar/         # Menu bar (items + plugins)
├── kitty/              # Modular terminal config + control panel
├── wezterm/            # WezTerm Lua config
├── ghostty/            # Ghostty config
├── fish/               # Fish shell
├── starship.toml       # Prompt (active)
├── starship/           # Prompt variants
├── tmux/               # tmux + scripts + shortcut README
├── zellij/             # Zellij KDL config
├── nvim/               # Neovim (lazy.nvim)
├── helix/              # Helix editor
├── zed/                # Zed settings.json
├── yazi/               # Yazi + plugins
├── btop/               # System monitor
├── cava/               # Audio visualizer
├── fastfetch/          # Fastfetch configs / sprites
├── neofetch/           # Neofetch
├── karabiner/          # Keyboard remapping
└── git/                # Global gitignore patterns
```

Sub-docs already present in some tool folders:

- [`.config/aerospace/README.md`](.config/aerospace/README.md) — workspace layout, dual-monitor rules, keybindings
- [`.config/kitty/README.md`](.config/kitty/README.md) — modular includes, theme/font switching, F1 control panel
- [`.config/tmux/README.md`](.config/tmux/README.md) — prefix `Ctrl+Space` and custom shortcuts

---

## Highlights

### AeroSpace (window manager)

- Dual-monitor layout: workspaces `1–5` on the main display, `6–0` on the secondary
- Default tiling (`tiles`) with gaps; JankyBorders for active-window highlight
- Floating rules for chat / settings / meeting / utility apps
- Details: [`.config/aerospace/README.md`](.config/aerospace/README.md)

### Kitty (terminal)

- Config is split by responsibility; `kitty.conf` only `include`s other files
- Fonts under `fonts/`, appearance under `appearance/`, keymaps under `keymaps/`
- Control panel script: `tools/control-panel.sh` (bound to `F1`)
- Details: [`.config/kitty/README.md`](.config/kitty/README.md)

### tmux

- Prefix: **`Ctrl + Space`**
- Catppuccin mocha + TPM plugins (`vim-tmux-navigator`, `tmux-yank`, `tmuxifier`, …)
- Custom scripts under `scripts/` (session manager, status shortcut hints, window migration)
- Reload: `Prefix + r`
- Details: [`.config/tmux/README.md`](.config/tmux/README.md)

### Neovim

- Leader: **Space**
- Plugin manager: [lazy.nvim](https://github.com/folke/lazy.nvim)
- Plugin modules: `lua/plugins/{colorscheme,completion,lsp,treesitter,ui,leetcode}.lua`
- Entry: `init.lua` → `config.lazy` + `keymapping`

### Yazi

- Show hidden files, alphabetical sort, dir-first
- Plugins: `eza-preview`, `full-border`, `smart-enter`, `yamb`, `yaziline`, `zoom`, `yazi.nvim`

### yabai + skhd (legacy)

- BSP layout, opacity, padding/gaps
- skhd: Vim-style focus/swap (`ctrl+shift` / `ctrl+cmd` + hjkl), float toggle (`alt-t`)

### Starship

- Bracketed module style for language / cloud / duration modules
- Active config: `.config/starship.toml` (also mirrored under `starship/`)

### Karabiner-Elements

- Profile with optional Caps Lock → Hyper (`Ctrl + Option + Shift`) rule
- Device-specific settings for pointing devices

---

## Security policy

This repo is **public**. Only non-secret configs belong here.

### Never commit

| Kind | Examples |
| --- | --- |
| API keys / tokens | `sk-…`, `ghp_…`, `OPENAI_API_KEY`, Claude/Codex tokens |
| Auth files | `.env`, `hosts.yml`, cookies, OAuth JSON, `*.pem` / `*.key` |
| Proxy / VPN | Clash subscriptions, Vortex configs, GeoIP DBs |
| Credentials | FileZilla site manager, SSH private keys, password managers |
| Local state | sockets, logs, `node_modules`, bookmarks with absolute paths |

### What we already scrubbed / ignore

- Broad secret patterns in [`.gitignore`](.gitignore) (`.env`, `*token*`, `*api*key*`, keys, cookies, …)
- Excluded entire local-only trees (Clash, `gh`, FileZilla, Raycast, AI runtimes, …)
- Removed personal absolute paths (`/Users/<name>/…`) from tracked configs; use `$HOME` or relative paths instead
- Removed Yazi local `bookmark` file

### Before every push (recommended)

```bash
# Quick secret pattern check on staged files
git diff --cached -U0 | rg -i \
  'sk-[a-zA-Z0-9]{10,}|ghp_[a-zA-Z0-9]{20,}|api[_-]?key|secret|password\s*=|BEGIN .*PRIVATE KEY' \
  && echo '⚠️  possible secret — abort commit' || echo 'ok'
```

If a secret ever lands in history, **rotate the key immediately** and purge history (`git filter-repo` / BFG); deleting the file alone is not enough.

### What is intentionally excluded

These live under `~/.config` but are **not** tracked (see [`.gitignore`](.gitignore)):

| Path | Reason |
| --- | --- |
| `clash/`, `com.vortex.helper/` | Proxy configs / geo data / logs |
| `gh/hosts.yml` | Auth tokens |
| `filezilla/` | Site manager credentials |
| `siyuan/` | Notes app cookies & local state |
| `raycast/` | Large extension cache (~700MB) |
| `kilo/`, `opencode/`, `kaku/` | AI tool runtimes + `node_modules` |
| `iterm2/`, `herdr/` | Sockets / secrets / logs |
| `*_bak/`, `*.bak*` | Local backups |
| `zellij/plugins/*.wasm` | Large binary plugins (re-download as needed) |
| personal avatar images in `fastfetch/` | Machine-local media |
| `yazi/bookmark` | Machine-local paths |

If you need a private companion repo for secrets, keep it separate and never mix credentials into this tree.

---

## Install / restore

### Prerequisites

- macOS
- [Homebrew](https://brew.sh)
- Git

### Clone

```bash
git clone https://github.com/luxiaogen/luxiaogen-dotfiles.git ~/luxiaogen-dotfiles
```

### Link selected tools (example)

Prefer explicit symlinks over blindly copying everything:

```bash
# Window manager
ln -sfn ~/luxiaogen-dotfiles/.config/aerospace ~/.config/aerospace

# Terminal
ln -sfn ~/luxiaogen-dotfiles/.config/kitty ~/.config/kitty

# Multiplexer / editor / file manager
ln -sfn ~/luxiaogen-dotfiles/.config/tmux ~/.config/tmux
ln -sfn ~/luxiaogen-dotfiles/.config/nvim ~/.config/nvim
ln -sfn ~/luxiaogen-dotfiles/.config/yazi ~/.config/yazi

# Prompt (file, not directory)
ln -sfn ~/luxiaogen-dotfiles/.config/starship.toml ~/.config/starship.toml
```

Or rsync a full curated tree (review first):

```bash
rsync -av --dry-run ~/luxiaogen-dotfiles/.config/ ~/.config/
# remove --dry-run when satisfied
rsync -av ~/luxiaogen-dotfiles/.config/ ~/.config/
```

### Suggested Homebrew packages

```bash
# Core
brew install --cask nikitabobko/tap/aerospace
brew install kitty tmux neovim yazi starship btop fish
brew install jankyborders sketchybar

# Optional
brew install wezterm helix zellij cava fastfetch karabiner-elements
# Legacy tiling (if still used)
brew install koekeishiya/formulae/yabai koekeishiya/formulae/skhd
```

### Post-install notes

| Tool | Extra step |
| --- | --- |
| **tmux** | Install TPM: `git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm`, then `Prefix + I` |
| **Neovim** | Open `nvim` once; lazy.nvim bootstraps and installs plugins |
| **Yazi** | Plugin sources are vendored under `yazi/plugins/`; re-run package manager if you refresh plugins |
| **AeroSpace** | Grant Accessibility permissions; dual-monitor workspace mapping may need display names adjusted |
| **SketchyBar** | Start via brew service or AeroSpace `after-startup-command` if enabled |
| **Kitty themes** | Theme pack is included under `kitty/kitty-themes/` |

---

## Sync workflow (this machine)

Configs are maintained in `~/.config` and periodically mirrored into this repo.

```bash
# From the machine that owns ~/.config
cd ~/luxiaogen-dotfiles
# re-run curated rsync (see maintainers) → review → commit → push
git status
git add -A
git commit -m "chore: sync ~/.config"
git push
```

**Do not** commit:

- Proxy / VPN / Clash subscription files
- API keys, cookies, `hosts.yml`, SQLite site managers
- `node_modules`, logs, sockets, `.DS_Store`, `*.bak`

---

## Tool map (quick reference)

```text
Daily path
  AeroSpace  →  window / workspace
  Kitty      →  terminal
  tmux       →  sessions / panes
  nvim       →  editing
  yazi       →  files
  starship   →  prompt
  sketchybar →  status bar (optional)
```

| Role | Primary | Alternatives in this repo |
| --- | --- | --- |
| WM | AeroSpace | yabai, Nehir, OmniWM |
| Terminal | Kitty | WezTerm, Ghostty |
| Multiplexer | tmux | Zellij |
| Editor | Neovim | Helix, Zed |
| Bar | SketchyBar | — |

---

## License

Personal configuration. Free to read and adapt; no warranty.  
Third-party themes and plugins keep their original licenses (e.g. kitty-themes, yazi plugins, TPM plugins).
