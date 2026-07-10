#!/bin/bash

# Bob 翻译工具状态插件
# 如果 Bob 在运行则高亮显示

is_running=$(osascript -e 'application "Bob" is running' 2>/dev/null || echo "false")

if [ "$is_running" = "true" ]; then
  sketchybar --set bob icon.color=0xffe0e0e0 \
                       background.drawing=on \
                       background.color=0x15ffffff \
                       background.corner_radius=6 \
                       background.height=22
else
  sketchybar --set bob icon.color=0xff606060 \
                       background.drawing=off
fi
