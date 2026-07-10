#!/bin/zsh

set -u

CONFIG_DIR="/Users/luxiaogen/.config/kitty"

pick_editor() {
  if [[ -n "${EDITOR:-}" ]]; then
    print -r -- "${EDITOR}"
    return
  fi

  if command -v nvim >/dev/null 2>&1; then
    print -r -- "nvim"
    return
  fi

  if command -v vim >/dev/null 2>&1; then
    print -r -- "vim"
    return
  fi

  print -r -- "vi"
}

EDITOR_BIN="$(pick_editor)"

pause() {
  printf '\n按 Enter 返回控制面板...'
  read -r
}

open_in_editor() {
  local target="$1"
  clear
  printf '打开文件: %s\n\n' "$target"
  "$EDITOR_BIN" "$target"
}

show_header() {
  clear
  cat <<'EOF'
Kitty Control Panel
===================
这个面板用来快速查看当前配置结构、常用快捷键和维护入口。
EOF
  printf '\n当前编辑器: %s\n\n' "$EDITOR_BIN"
}

show_structure() {
  show_header
  cat <<'EOF'
配置结构
--------
kitty.conf
  -> current-theme.conf          当前主题
  -> fonts/maple-extralight.conf 当前启用字体
  -> appearance/                 外观
  -> behavior/                   交互与系统行为
  -> modes/                      自定义模式
  -> keymaps/                    快捷键

最常改的文件
------------
1. current-theme.conf
   修改当前主题颜色
2. fonts/maple-extralight.conf
   修改当前字体、字号、字形特性
3. appearance/window.conf
   修改透明度、模糊、内边距、窗口尺寸
4. keymaps/*.conf
   修改快捷键映射
5. modes/window-management.conf
   修改窗口管理模式
EOF
  pause
}

show_shortcuts() {
  show_header
  cat <<'EOF'
快捷键速查
----------
F1               打开本控制面板
Cmd+Shift+J/K    切换上一个/下一个标签页
Cmd+C/V/A        复制 / 粘贴 / 全选
Cmd+Shift+L      切换布局
Cmd+D            垂直分屏
Cmd+Shift+D      水平分屏
Ctrl+Shift+M     进入窗口管理模式

窗口管理模式 (mw)
----------------
h / j / k / l             切换焦点
Shift+方向键              调整窗口尺寸
Esc                       退出模式

Neovim 工作流
-------------
Cmd+S          发送 :w
Cmd+P          发送 :Telescope find_files
Cmd+Shift+F    发送 :Telescope live_grep
Cmd+B          发送 :Neotree toggle

tmux 工作流
-----------
Cmd+1..9       发送 Ctrl+Space + 数字
EOF
  pause
}

show_operations() {
  show_header
  cat <<'EOF'
常用操作
--------
切换主题
  编辑 current-theme.conf

切换字体方案
  编辑 kitty.conf 中的字体 include
  当前为: include fonts/maple-extralight.conf
  可选还包括:
    - fonts/dank-font.conf
    - fonts/maple-font.conf
    - fonts/victor-font.conf

修改窗口观感
  编辑 appearance/window.conf
  常见项: background_opacity / background_blur / window_padding_width

修改快捷键
  编辑 keymaps/ 目录下的对应文件

修改窗口管理模式
  编辑 modes/window-management.conf

应用配置
  最稳妥的方式是重启 kitty。
  如果你的环境启用了 kitty 远程控制，也可以自行执行加载配置命令。
EOF
  pause
}

show_menu() {
  show_header
  cat <<'EOF'
[1] 查看配置结构
[2] 查看快捷键速查
[3] 查看常用操作
[4] 编辑 kitty.conf
[5] 编辑 current-theme.conf
[6] 编辑当前字体配置
[7] 编辑窗口外观配置
[8] 编辑快捷键面板入口
[9] 编辑窗口管理模式
[q] 退出
EOF
  printf '\n请选择: '
}

while true; do
  show_menu
  read -r choice

  case "$choice" in
    1) show_structure ;;
    2) show_shortcuts ;;
    3) show_operations ;;
    4) open_in_editor "$CONFIG_DIR/kitty.conf" ;;
    5) open_in_editor "$CONFIG_DIR/current-theme.conf" ;;
    6) open_in_editor "$CONFIG_DIR/fonts/maple-extralight.conf" ;;
    7) open_in_editor "$CONFIG_DIR/appearance/window.conf" ;;
    8) open_in_editor "$CONFIG_DIR/keymaps/panel.conf" ;;
    9) open_in_editor "$CONFIG_DIR/modes/window-management.conf" ;;
    q|Q) exit 0 ;;
    *)
      printf '\n无效选项: %s\n' "$choice"
      pause
      ;;
  esac
done
