# Tmux Shortcut README

这份说明对应当前目录下的 [tmux.conf](/Users/luxiaogen/.config/tmux/tmux.conf) 配置，重点记录你自己定制过、或者你现在日常最常用的快捷键。

## 快速上手

- Prefix（前缀键）：`Ctrl + Space`
- 重载配置：`Prefix + r`
- 状态栏会每 15 秒轮播一条快捷键提示，方便边用边记。

## Session / Window

| 快捷键 | 作用 |
| --- | --- |
| `Prefix + Ctrl+c` | 新建 session |
| `Prefix + o` | 在当前 pane 路径新建 window |
| `Prefix + 1..9` | 跳到第 1 到第 9 个 window |
| `Prefix + Shift+1..0` | 把当前 window 移到 session `1..10` |
| `Prefix + {` | 当前 window 与左侧 window 交换顺序 |
| `Prefix + }` | 当前 window 与右侧 window 交换顺序 |

说明：`Option/Alt + 1..9` 被你显式占位禁用了，目的是避免和 AeroSpace 或系统层快捷键冲突；切窗统一使用 `Prefix + 数字`。

## Pane

| 快捷键 | 作用 |
| --- | --- |
| `Prefix + v` | 左右分屏 |
| `Prefix + s` | 上下分屏 |
| `Prefix + O` | 把当前 pane 拆成一个新 window |
| `Prefix + q` | 杀掉当前 pane |
| `Prefix + f` | 放大 / 还原当前 pane |
| `Prefix + h/j/k/l` | 在 pane 之间左 / 下 / 上 / 右移动 |
| `Prefix + H/J/K/L` | 调整 pane 尺寸 |

## 仍然保留的常用默认键

这些不是你手动重绑的，但当前配置里依然可用，实际使用时也很顺手：

| 快捷键 | 作用 |
| --- | --- |
| `Prefix + c` | 新建 window |
| `Prefix + n / p` | 下一个 / 上一个 window |
| `Prefix + w` | 打开 window / session 树 |
| `Prefix + x` | 确认后关闭当前 pane |
| `Prefix + z` | 放大 / 还原当前 pane |
| `Prefix + [` | 进入 copy mode |
| `Prefix + ]` | 粘贴 buffer |
| `Prefix + d` | detach 当前 client |

## 配置文件位置

- 主配置：[tmux.conf](/Users/luxiaogen/.config/tmux/tmux.conf)
- 状态栏提示脚本：[scripts/status_shortcuts_hint.sh](/Users/luxiaogen/.config/tmux/scripts/status_shortcuts_hint.sh)
- 迁移 window 到 session 的脚本：[scripts/move_window_to_session.sh](/Users/luxiaogen/.config/tmux/scripts/move_window_to_session.sh)

## 应用改动

在 tmux 里按一次 `Prefix + r`，或者手动执行：

```bash
tmux source-file ~/.config/tmux/tmux.conf
```
