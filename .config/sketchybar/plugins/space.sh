#!/bin/bash

# 获取当前聚焦的工作区 (使用绝对路径保证在任何环境下都能找到 aerospace)
focused_workspace=$(/opt/homebrew/bin/aerospace list-workspaces --focused)
# 获取所有非空的工作区 (有窗口在内的工作区)
active_workspaces=$(/opt/homebrew/bin/aerospace list-workspaces --empty no)

space_id=$ASSOCIATED_SPACE

# 只有在它聚焦，或者它不是空工作区时，才显示它（动态隐藏空工作区）
if [ "$space_id" = "$focused_workspace" ] || echo "$active_workspaces" | grep -q "^$space_id$"; then
  # 显示工作区图标
  sketchybar --set space.$space_id drawing=on
  
  # 如果是当前聚焦的工作区，给予微光背景高亮
  if [ "$space_id" = "$focused_workspace" ]; then
    sketchybar --set space.$space_id background.color=0x25ffffff \
                                     icon.color=0xffffffff
  else
    sketchybar --set space.$space_id background.color=0x00000000 \
                                     icon.color=0x70ffffff
  fi
else
  # 隐藏空工作区以省空间
  sketchybar --set space.$space_id drawing=off
fi
