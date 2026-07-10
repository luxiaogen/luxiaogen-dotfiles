# Kitty 配置说明

这套配置已经按职责拆分，主入口只保留在 [`kitty.conf`](./kitty.conf)。

## 目录说明

- `kitty.conf`
  - 主入口，只做 `include`
- `current-theme.conf`
  - 当前启用主题
- `fonts/`
  - 字体方案
- `appearance/`
  - 外观配置，例如透明度、模糊、标签栏
- `behavior/`
  - 输入与系统行为，例如光标、鼠标、Option 键
- `modes/`
  - 自定义模式
- `keymaps/`
  - 快捷键
- `tools/control-panel.sh`
  - 控制面板脚本

## 常用操作

### 1. 打开控制面板

在 kitty 里按 `F1`。

控制面板提供：
- 配置结构说明
- 快捷键速查
- 常用维护操作说明
- 直接打开关键配置文件

### 2. 切换主题

编辑 `current-theme.conf`。

### 3. 切换字体

编辑 `kitty.conf` 里的字体 `include` 行。

当前启用的是：

```conf
include fonts/maple-extralight.conf
```

可切换为：

```conf
include fonts/dank-font.conf
include fonts/maple-font.conf
include fonts/victor-font.conf
```

### 4. 调整窗口观感

编辑 `appearance/window.conf`，常改项：
- `background_opacity`
- `background_blur`
- `window_padding_width`
- `initial_window_width`
- `initial_window_height`

### 5. 修改快捷键

按功能改 `keymaps/` 下对应文件：
- `panel.conf`
- `navigation.conf`
- `clipboard.conf`
- `layouts.conf`
- `neovim.conf`
- `tmux.conf`

### 6. 修改窗口管理模式

编辑 `modes/window-management.conf`。

## 快捷键速查

- `F1`: 打开控制面板
- `Cmd+Shift+J/K`: 切换标签页
- `Cmd+C/V/A`: 复制 / 粘贴 / 全选
- `Cmd+Shift+L`: 切换布局
- `Cmd+D`: 垂直分屏
- `Cmd+Shift+D`: 水平分屏
- `Ctrl+Shift+M`: 进入窗口管理模式

窗口管理模式：
- `h/j/k/l`: 切换焦点
- `Shift+方向键`: 调整窗口尺寸
- `Esc`: 退出模式

Neovim：
- `Cmd+S`: `:w`
- `Cmd+P`: `:Telescope find_files`
- `Cmd+Shift+F`: `:Telescope live_grep`
- `Cmd+B`: `:Neotree toggle`

tmux：
- `Cmd+1..9`: 发送 `Ctrl+Space` + 数字

## 应用配置

最稳妥的方式是重启 kitty。

如果你本地已经启用了 kitty 的远程控制，也可以使用你自己的热重载命令。
