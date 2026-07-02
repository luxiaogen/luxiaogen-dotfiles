# Neovim 配置分析

这是一个基于 `lazy.nvim` 进行管理的 Neovim 配置。它包含了一系列用于提升开发体验的插件，涵盖了从代码补全、LSP、主题到 UI 增强的各个方面。

## 插件列表

以下是根据你的配置文件整理出的插件列表及其功能简介：

| 插件 | 主要功能 |
| --- | --- |
| `folke/lazy.nvim` | **插件管理器**。用于声明式地管理所有其他插件。 |
| `catppuccin/nvim` | 一个流行的 **主题插件**，提供了多种配色的 UI 风格。 |
| `saghen/blink.cmp` | **代码补全引擎**。一个 `nvim-cmp` 的分支，提供了更快的性能和一些新特性。 |
| `fang2hou/blink-copilot` | `blink.cmp` 的一个 **Copilot 源**，用于集成 GitHub Copilot 补全。 |
| `tzachar/fuzzy.nvim` | 为 `blink.cmp` 提供 **模糊匹配** 功能。 |
| `onsails/lspkind.nvim` | 在补全菜单中为不同类型的补全项（如函数、变量）显示 **图标**。 |
| `williamboman/mason.nvim` | **LSP/DAP/Linter 管理器**。自动安装和管理语言服务器等工具。 |
| `neovim/nvim-lspconfig` | **LSP 配置** 的主要工具，简化了语言服务器的设置流程。 |
| `folke/lazydev.nvim` | 针对 Neovim Lua 开发的 **辅助工具**，提供类型定义和补全。 |
| `nvim-treesitter/nvim-treesitter` | 提供基于 `tree-sitter` 的 **语法高亮、缩进** 和文本对象。 |
| `kawre/leetcode.nvim` | **LeetCode 插件**。允许你在 Neovim 中直接刷题。 |
| `nvim-tree/nvim-web-devicons` | 在 UI 插件（如 lualine, nvim-tree）中提供 **文件和UI图标**。 |
| `nvim-lualine/lualine.nvim` | 一个美观且高度可定制的 **状态栏** 插件。 |
| `AndreM222/copilot-lualine` | 在 `lualine` 状态栏中显示 **Copilot 状态** 的组件。 |
| `romgrk/barbar.nvim` | 提供类似 VSCode 的 **Buffer 标签页** 功能。 |
| `nvim-tree/nvim-tree.lua` | 一个功能丰富的 **文件浏览器**。 |
| `HiPhish/rainbow-delimiters.nvim` | 为括号、方括号、花括号等 **定界符添加彩虹色**，方便配对。 |
| `folke/noice.nvim` | **重塑 Neovim 的 UI**，将命令行、消息、弹出菜单等统一管理。 |
| `echasnovski/mini.diff` | 一个 **差异查看** 的小型插件。 |
| `folke/which-key.nvim` | 当你按下 `<leader>` 等前缀键后，会弹窗提示 **后续可用的快捷键**。 |
| `nvim-lua/plenary.nvim` | 很多其他插件依赖的 **Lua 函数库**。 |
| `MunifTanjim/nui.nvim` | 构建 Neovim UI 的 **组件库**。 |

## 快捷键

以下是从你的配置中整理出的快捷键（`jk` 在插入模式下等于 `<Esc>` 已省略）。

### 通用模式
> 在 Vim/Neovim 快捷键表示中：
> * `<S-` 代表 `Shift` 键。例如，`<S-H>` 表示按下 `Shift + H`。
> * `<C-` 代表 `Control` (Ctrl) 键。例如，`<C-h>` 表示按下 `Ctrl + h`。
> * `<A-` 代表 `Alt` (或 Option) 键。例如，`<A-z>` 表示按下 `Alt + z`。
> * `<leader>` 代表你在 `init.lua` 中配置的 leader 键 (在此配置中为空格键)。

> <S- 代表 Shift键，H 和 L 代表字母键。因此，<S-H> 是 Shift + H，<S-L> 是 Shift + L

| 键 | 模式 | 功能 |
| --- | --- | --- |
| `<S-H>` | `n, x, o` | 移动到行首 |
| `<S-L>` | `n, x, o` | 移动到行尾 |
| `Q` | `n, x` | 退出所有窗口并退出 Neovim |
| `qq` | `n, x` | 退出当前窗口 |
| `<leader>L` | `n` | 打开 `Lazy.nvim` 插件管理界面 |

### 窗口和 Buffer

| 键 | 模式 | 功能 |
| --- | --- | --- |
| `<C-h>` | `n` | 切换到左侧窗口 |
| `<C-l>` | `n` | 切换到右侧窗口 |
| `<C-j>` | `n` | 切换到下方窗口 |
| `<C-k>` | `n` | 切换到上方窗口 |
| `<leader>e` | `n` | 打开或关闭 `NvimTree` 文件浏览器 |
| `<A-h>` | `n` | 切换到上一个 Buffer |
| `<A-l>` | `n` | 切换到下一个 Buffer |
| `<A-<>` | `n` | 将当前 Buffer 向左移动 |
| `<A->>` | `n` | 将当前 Buffer 向右移动 |
| `<A-1>` 至 `<A-9>` | `n` | 跳转到第 1 至 9 个 Buffer |

### 插入模式

| 键 | 模式 | 功能 |
| --- | --- | --- |
| `<C-h>` | `i` | 左移光标 |
| `<C-l>` | `i` | 右移光标 |
| `<C-j>` | `i` | 下移光标 |
| `<C-k>` | `i` | 上移光标 |
| `jk` | `i` | 返回普通模式 |

### 代码补全 (`blink.cmp`)

| 键 | 模式 | 功能 |
| --- | --- | --- |
| `<A-j>` / `<C-n>` | `i` | 在补全菜单中选择下一项 |
| `<A-k>` / `<C-p>` | `i` | 在补全菜单中选择上一项 |
| `<C-u>` | `i` | 向上滚动文档 |
| `<C-d>` | `i` | 向下滚动文档 |
| `<Tab>` / `<CR>` | `i` | 接受选中的补全项 |
| `<S-CR>` | `i` | 关闭补全菜单并换行 |
| `<A-/>` | `i` | 显示或隐藏补全菜单 |

### LSP (语言服务器)

| 键 | 模式 | 功能 |
| --- | --- | --- |
| `K` | `n` | 显示光标下符号的悬浮文档 (Hover) |
| `<leader>d` | `n` | 显示当前行的诊断信息 |
| `<leader>gk` | `n` | 显示函数签名帮助 |
| `<leader>rn` | `n` | 重命名光标下的符号 (Rename) |
| `<leader>wa` | `n` | 添加工作区文件夹 |
| `<leader>wr` | `n` | 移除工作区文件夹 |
| `<leader>wl` | `n` | 列出工作区文件夹 |

### 其他

| 键 | 模式 | 功能 |
| --- | --- | --- |
| `<A-z>` | `n` | 切换自动换行 |
| `<leader>N` | `n` | 显示 `Noice` 历史消息 |
| `<leader>sN` | `n` | 从 `Noice` 历史中选择消息 |
| `<leader>?` | `n` | 显示当前 Buffer 的可用快捷键 (which-key) |
