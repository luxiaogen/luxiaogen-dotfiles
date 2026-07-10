# luxiaogen-dotfiles

**Language / 语言:** [English](README.md) | [简体中文](README.zh-CN.md)

来自 `~/.config` 的个人 macOS 配置集合，经筛选后纳入版本管理。

本仓库**只跟踪配置文件**（不含密钥、缓存、`node_modules`）。  
代理客户端、Raycast 扩展、AI Agent 运行时等本机数据仍留在本地，**不会**同步到这里。

```
~/.config  →  本仓库 (.config/)
```

---

## 概览

| 类别 | 工具 |
| --- | --- |
| **窗口管理** | AeroSpace（主用）、yabai + skhd（旧方案）、Nehir、OmniWM、SketchyBar |
| **终端** | Kitty（主用）、WezTerm、Ghostty |
| **Shell 与提示符** | Fish、Starship |
| **终端复用** | tmux（主用）、Zellij |
| **编辑器** | Neovim（lazy.nvim）、Helix、Zed |
| **文件管理** | Yazi |
| **系统 / 媒体** | btop、cava、fastfetch、neofetch、Karabiner-Elements |
| **Git** | 全局 ignore 规则 |

---

## 仓库结构

```text
.config/
├── aerospace/          # 平铺窗口管理（主用）+ 说明文档
├── yabai/              # 旧版 BSP 平铺 WM
├── skhd/               # yabai 快捷键
├── nehir/              # 备选平铺 WM 设置
├── omniwm/             # OmniWM 设置
├── sketchybar/         # 菜单栏（items + plugins）
├── kitty/              # 模块化终端配置 + 控制面板
├── wezterm/            # WezTerm Lua 配置
├── ghostty/            # Ghostty 配置
├── fish/               # Fish shell
├── starship.toml       # 提示符（当前启用）
├── starship/           # 提示符变体
├── tmux/               # tmux + 脚本 + 快捷键说明
├── zellij/             # Zellij KDL 配置
├── nvim/               # Neovim（lazy.nvim）
├── helix/              # Helix 编辑器
├── zed/                # Zed settings.json
├── yazi/               # Yazi + 插件
├── btop/               # 系统监控
├── cava/               # 音频可视化
├── fastfetch/          # Fastfetch 配置 / 精灵图
├── neofetch/           # Neofetch
├── karabiner/          # 键盘映射
└── git/                # 全局 gitignore
```

部分工具目录内已有说明文档：

- [`.config/aerospace/README.md`](.config/aerospace/README.md) — 工作区布局、双屏规则、快捷键
- [`.config/kitty/README.md`](.config/kitty/README.md) — 模块化 include、主题/字体切换、F1 控制面板
- [`.config/tmux/README.md`](.config/tmux/README.md) — 前缀键 `Ctrl+Space` 与自定义快捷键

---

## 配置要点

### AeroSpace（窗口管理）

- 双屏布局：工作区 `1–5` 在主屏，`6–0` 在副屏
- 默认平铺（`tiles`）并保留间隙；JankyBorders 高亮当前窗口
- 聊天 / 设置 / 会议 / 工具类应用自动浮动
- 详情：[`.config/aerospace/README.md`](.config/aerospace/README.md)

### Kitty（终端）

- 按职责拆分配置；`kitty.conf` 仅做 `include`
- 字体在 `fonts/`，外观在 `appearance/`，快捷键在 `keymaps/`
- 控制面板脚本：`tools/control-panel.sh`（绑定 `F1`）
- 详情：[`.config/kitty/README.md`](.config/kitty/README.md)

### tmux

- 前缀键：**`Ctrl + Space`**
- Catppuccin mocha + TPM 插件（`vim-tmux-navigator`、`tmux-yank`、`tmuxifier` 等）
- 自定义脚本在 `scripts/`（会话管理、状态栏快捷键提示、窗口迁移）
- 重载配置：`Prefix + r`
- 详情：[`.config/tmux/README.md`](.config/tmux/README.md)

### Neovim

- Leader：**Space**
- 插件管理：[lazy.nvim](https://github.com/folke/lazy.nvim)
- 插件模块：`lua/plugins/{colorscheme,completion,lsp,treesitter,ui,leetcode}.lua`
- 入口：`init.lua` → `config.lazy` + `keymapping`

### Yazi

- 显示隐藏文件、按字母排序、目录优先
- 插件：`eza-preview`、`full-border`、`smart-enter`、`yamb`、`yaziline`、`zoom`、`yazi.nvim`

### yabai + skhd（旧方案）

- BSP 布局、透明度、内外边距
- skhd：Vim 风格聚焦/交换（`ctrl+shift` / `ctrl+cmd` + hjkl），浮动切换（`alt-t`）

### Starship

- 语言 / 云 / 耗时等模块采用括号风格
- 当前配置：`.config/starship.toml`（`starship/` 下另有变体）

### Karabiner-Elements

- 可选 Caps Lock → Hyper（`Ctrl + Option + Shift`）
- 含指点设备相关设置

---

## 安全策略

本仓库为**公开仓库**，只放不含密钥的配置。

### 禁止提交

| 类型 | 示例 |
| --- | --- |
| API Key / Token | `sk-…`、`ghp_…`、`OPENAI_API_KEY`、Claude/Codex token |
| 鉴权文件 | `.env`、`hosts.yml`、cookie、OAuth JSON、`*.pem` / `*.key` |
| 代理 / VPN | Clash 订阅、Vortex 配置、GeoIP 数据库 |
| 凭据 | FileZilla 站点管理器、SSH 私钥、密码管理器数据 |
| 本机状态 | socket、日志、`node_modules`、带绝对路径的 bookmark |

### 已做的清理与忽略

- [`.gitignore`](.gitignore) 覆盖常见密钥模式（`.env`、`*token*`、`*api*key*`、私钥、cookie 等）
- 整树排除仅本机使用的目录（Clash、`gh`、FileZilla、Raycast、AI 运行时等）
- 配置中的个人绝对路径（`/Users/<name>/…`）已改为 `$HOME` 或相对路径
- 已移除 Yazi 本机 `bookmark` 文件

### 每次推送前建议检查

```bash
# 对暂存文件做快速密钥模式扫描
git diff --cached -U0 | rg -i \
  'sk-[a-zA-Z0-9]{10,}|ghp_[a-zA-Z0-9]{20,}|api[_-]?key|secret|password\s*=|BEGIN .*PRIVATE KEY' \
  && echo '⚠️  可能含密钥 — 请中止提交' || echo 'ok'
```

若密钥已进入历史记录，请**立刻轮换密钥**，并用 `git filter-repo` / BFG 清理历史；仅删除文件不够。

### 明确排除的路径

下列内容在 `~/.config` 中存在，但**不会**进入本仓库（见 [`.gitignore`](.gitignore)）：

| 路径 | 原因 |
| --- | --- |
| `clash/`、`com.vortex.helper/` | 代理配置 / 地理数据 / 日志 |
| `gh/hosts.yml` | 鉴权 token |
| `filezilla/` | 站点凭据 |
| `siyuan/` | 笔记应用 cookie 与本地状态 |
| `raycast/` | 扩展缓存过大（约 700MB） |
| `kilo/`、`opencode/`、`kaku/` | AI 工具运行时 + `node_modules` |
| `iterm2/`、`herdr/` | socket / 密钥 / 日志 |
| `*_bak/`、`*.bak*` | 本地备份 |
| `zellij/plugins/*.wasm` | 体积大的二进制插件（需自行下载） |
| `fastfetch/` 个人头像 | 本机媒体文件 |
| `yazi/bookmark` | 本机路径 |

若需要单独存放密钥，请使用私有仓库，切勿与本仓库混用。

---

## 安装 / 恢复

### 前置条件

- macOS
- [Homebrew](https://brew.sh)
- Git

### 克隆

```bash
git clone https://github.com/luxiaogen/luxiaogen-dotfiles.git ~/luxiaogen-dotfiles
```

### 按需软链接（推荐）

建议显式软链接，不要整树盲拷：

```bash
# 窗口管理
ln -sfn ~/luxiaogen-dotfiles/.config/aerospace ~/.config/aerospace

# 终端
ln -sfn ~/luxiaogen-dotfiles/.config/kitty ~/.config/kitty

# 复用器 / 编辑器 / 文件管理
ln -sfn ~/luxiaogen-dotfiles/.config/tmux ~/.config/tmux
ln -sfn ~/luxiaogen-dotfiles/.config/nvim ~/.config/nvim
ln -sfn ~/luxiaogen-dotfiles/.config/yazi ~/.config/yazi

# 提示符（文件，不是目录）
ln -sfn ~/luxiaogen-dotfiles/.config/starship.toml ~/.config/starship.toml
```

或用 rsync 同步整棵精选树（先 dry-run 再执行）：

```bash
rsync -av --dry-run ~/luxiaogen-dotfiles/.config/ ~/.config/
# 确认无误后去掉 --dry-run
rsync -av ~/luxiaogen-dotfiles/.config/ ~/.config/
```

### 建议的 Homebrew 包

```bash
# 核心
brew install --cask nikitabobko/tap/aerospace
brew install kitty tmux neovim yazi starship btop fish
brew install jankyborders sketchybar

# 可选
brew install wezterm helix zellij cava fastfetch karabiner-elements
# 旧版平铺（若仍在使用）
brew install koekeishiya/formulae/yabai koekeishiya/formulae/skhd
```

### 安装后注意

| 工具 | 额外步骤 |
| --- | --- |
| **tmux** | 安装 TPM：`git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm`，再按 `Prefix + I` |
| **Neovim** | 打开一次 `nvim`；lazy.nvim 会自动引导并安装插件 |
| **Yazi** | 插件已放在 `yazi/plugins/`；更新插件时按需重跑包管理 |
| **AeroSpace** | 授予辅助功能权限；双屏工作区可能需按显示器名称调整 |
| **SketchyBar** | 用 brew service 启动，或在 AeroSpace `after-startup-command` 中启用 |
| **Kitty 主题** | 主题包在 `kitty/kitty-themes/` |

---

## 本机同步流程

配置以 `~/.config` 为准，定期镜像到本仓库。

```bash
# 在拥有 ~/.config 的机器上
cd ~/luxiaogen-dotfiles
# 按维护规则做精选 rsync → 检查 → 提交 → 推送
git status
git add -A
git commit -m "chore: sync ~/.config"
git push
```

**不要**提交：

- 代理 / VPN / Clash 订阅文件
- API Key、cookie、`hosts.yml`、含密码的站点数据库
- `node_modules`、日志、socket、`.DS_Store`、`*.bak`

---

## 工具对照（速查）

```text
日常路径
  AeroSpace  →  窗口 / 工作区
  Kitty      →  终端
  tmux       →  会话 / 窗格
  nvim       →  编辑
  yazi       →  文件
  starship   →  提示符
  sketchybar →  状态栏（可选）
```

| 角色 | 主用 | 仓库内备选 |
| --- | --- | --- |
| 窗口管理 | AeroSpace | yabai、Nehir、OmniWM |
| 终端 | Kitty | WezTerm、Ghostty |
| 终端复用 | tmux | Zellij |
| 编辑器 | Neovim | Helix、Zed |
| 状态栏 | SketchyBar | — |

---

## 许可

个人配置，可自由阅读与改编，不作任何保证。  
第三方主题与插件保留各自原许可（如 kitty-themes、yazi 插件、TPM 插件等）。
