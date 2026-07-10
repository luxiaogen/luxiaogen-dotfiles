#!/bin/bash

# FocusPet 桌面宠物状态插件
# 显示猫脸图标，如果 FocusPet 在运行则高亮

is_running=$(osascript -e 'application "FocusPet" is running' 2>/dev/null || echo "false")

if [ "$is_running" = "true" ]; then
  sketchybar --set focuspet icon="󰄛" \
                             icon.color=0xff8be9fd \
                             background.drawing=on \
                             background.color=0x158be9fd \
                             background.corner_radius=6 \
                             background.height=22
else
  sketchybar --set focuspet icon="󰄛" \
                             icon.color=0xff808080 \
                             background.drawing=off
fi
