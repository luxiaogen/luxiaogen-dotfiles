#!/bin/bash

# Shadowrocket VPN 状态插件
# 检测代理是否开启

# 方法1: 检查系统代理设置
proxy_enabled=$(networksetup -getwebproxy Wi-Fi 2>/dev/null | grep "Enabled" | awk '{print $2}')
socks_enabled=$(networksetup -getsocksfirewallproxy Wi-Fi 2>/dev/null | grep "Enabled" | awk '{print $2}')

# 方法2: 检查 Shadowrocket 是否在运行
is_running=$(osascript -e 'application "Shadowrocket" is running' 2>/dev/null || echo "false")

if [ "$proxy_enabled" = "Yes" ] || [ "$socks_enabled" = "Yes" ]; then
  # VPN 已开启 - 绿色
  sketchybar --set shadowrocket icon="󰖂" \
                                icon.color=0xff50fa7b \
                                background.drawing=on \
                                background.color=0x1550fa7b \
                                background.corner_radius=6 \
                                background.height=22
elif [ "$is_running" = "true" ]; then
  # 应用在运行但未检测到代理 - 黄色
  sketchybar --set shadowrocket icon="󰖂" \
                                icon.color=0xfff1fa8c \
                                background.drawing=on \
                                background.color=0x15f1fa8c \
                                background.corner_radius=6 \
                                background.height=22
else
  # 未运行 - 灰色
  sketchybar --set shadowrocket icon="󰖂" \
                                icon.color=0xff606060 \
                                background.drawing=off
fi
