#!/bin/bash

# RunCat CPU 使用率插件
# 根据 CPU 负载切换猫咪图标

# 获取 CPU 使用率（取 idle 百分比，100 - idle = usage）
cpu_usage=$(top -l 1 -n 0 2>/dev/null | grep "CPU usage" | awk '{print $3}' | tr -d '%')

if [ -z "$cpu_usage" ]; then
  cpu_usage="0"
fi

# 转为整数
cpu_int=${cpu_usage%.*}
cpu_int=${cpu_int:-0}

# 根据 CPU 负载选择猫咪图标
if [ "$cpu_int" -ge 80 ]; then
  icon="󰀪"  # 疯狂猫 - 高负载
  color=0xffff6b6b
elif [ "$cpu_int" -ge 50 ]; then
  icon="󰀠"  # 快跑猫 - 中负载
  color=0xffffb86c
elif [ "$cpu_int" -ge 20 ]; then
  icon="󰀠"  # 小跑猫 - 低负载
  color=0xffe0e0e0
else
  icon="󰄛"  # 安静猫 - 空闲
  color=0xff8be9fd
fi

sketchybar --set runcat icon="$icon" \
                        icon.color="$color" \
                        label="${cpu_int}%"
