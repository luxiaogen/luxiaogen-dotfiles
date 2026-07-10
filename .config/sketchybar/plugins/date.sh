#!/bin/bash

# 日期显示插件
# 格式：M月D日 周X（中文星期）

# 中文星期映射
DAYS=("日" "一" "二" "三" "四" "五" "六")
DOW=$(date '+%w')  # 0=Sunday
MONTH_DAY=$(date '+%-m月%-d日')

sketchybar --set date label="${MONTH_DAY} 周${DAYS[$DOW]}"
