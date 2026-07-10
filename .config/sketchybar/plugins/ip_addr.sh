#!/bin/bash

# IP 地址显示插件
# 获取当前局域网/公网 IP 地址

# 优先获取局域网 IP
local_ip=$(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null || echo "")

if [ -n "$local_ip" ]; then
  sketchybar --set ip_addr label="$local_ip"
else
  sketchybar --set ip_addr label="无网络" icon.color=0xff666666
fi
