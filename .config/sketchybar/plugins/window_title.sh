#!/bin/bash

# 获取当前焦点窗口 (使用绝对路径)
app_title=$(/opt/homebrew/bin/aerospace list-windows --focused --format "%{app-name}")
window_title=$(/opt/homebrew/bin/aerospace list-windows --focused --format "%{window-title}")

if [ -n "$app_title" ]; then
  # 显示：应用名 / 窗口标题 (最长 60 字符，前面在 sketchybarrc 里限制过)
  sketchybar --set window_title label="$app_title / $window_title" drawing=on
else
  # 如果没有窗口在焦点上，则隐藏该 widget
  sketchybar --set window_title drawing=off
fi
