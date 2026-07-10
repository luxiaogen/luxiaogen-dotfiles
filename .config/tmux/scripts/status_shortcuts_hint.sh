#!/bin/sh

interval=15

if command -v tmux >/dev/null 2>&1; then
  tmux_interval="$(tmux display-message -p '#{status-interval}' 2>/dev/null)"
  case "$tmux_interval" in
    ''|*[!0-9]*)
      ;;
    *)
      if [ "$tmux_interval" -gt 0 ]; then
        interval="$tmux_interval"
      fi
      ;;
  esac
fi

tips=$(cat <<'EOF'
前缀 Ctrl+Space | 重载 r
分屏 v 左右 | s 上下 | 拆窗 O
移动 h/j/k/l | 缩放 f | 关闭 q
调整 H/J/K/L | 切窗 1..9
新窗 o | 新会话 Ctrl+c
EOF
)

count=$(printf '%s\n' "$tips" | wc -l | tr -d ' ')
index=$(( ($(date +%s) / interval) % count + 1 ))

printf '%s\n' "$tips" | sed -n "${index}p"
