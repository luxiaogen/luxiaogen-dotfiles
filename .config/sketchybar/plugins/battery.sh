#!/bin/bash

# 电池状态插件
# 显示电量百分比和充电状态

PERCENT=$(pmset -g batt | grep -Eo "\d+%" | cut -d% -f1)
CHARGING=$(pmset -g batt | grep 'AC Power')

if [ -z "$PERCENT" ]; then
  exit 0
fi

# 根据电量和充电状态选择图标
if [ -n "$CHARGING" ]; then
  ICON="󰂄"  # 充电中
  ICON_COLOR=0xff50fa7b
elif [ "$PERCENT" -gt 80 ]; then
  ICON="󰁹"  # 满电
  ICON_COLOR=0xffe0e0e0
elif [ "$PERCENT" -gt 50 ]; then
  ICON="󰂀"  # 中电
  ICON_COLOR=0xffe0e0e0
elif [ "$PERCENT" -gt 20 ]; then
  ICON="󰁾"  # 低电
  ICON_COLOR=0xfff1fa8c
else
  ICON="󰂃"  # 极低
  ICON_COLOR=0xffff5555
fi

sketchybar --set battery icon="$ICON" \
                         icon.font="Hack Nerd Font:Bold:14.0" \
                         icon.color="$ICON_COLOR" \
                         label="${PERCENT}%" \
                         label.font="SF Pro:Regular:11.0" \
                         label.color=0xffb0b0b0
