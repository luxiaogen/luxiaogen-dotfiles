#!/bin/bash

set -euo pipefail

bundle_id="com.tencent.xinWeChat"
is_running="$(osascript -e 'application "WeChat" is running' 2>/dev/null || echo false)"
badge="$(lsappinfo info -only StatusLabel "${bundle_id}" 2>/dev/null | sed -n 's/.*"label"="\([^"]*\)".*/\1/p')"

background_color="0x1439c15d"
image_scale="0.68"
label=""
label_drawing="off"
label_width="0"

if [ "${is_running}" = "true" ]; then
  background_color="0x2039c15d"
fi

if [ -n "${badge}" ]; then
  label="${badge}"
  label_drawing="on"
  label_width="dynamic"
fi

sketchybar --set "${NAME:-wechat}" background.drawing=on \
                         background.color="${background_color}" \
                         background.border_width=1 \
                         background.border_color=0x35ffffff \
                         background.corner_radius=7 \
                         background.height=26 \
                         background.image.string="app.${bundle_id}" \
                         background.image.drawing=on \
                         background.image.scale="0.72" \
                         background.image.padding_left=0 \
                         background.image.padding_right=0 \
                         label="${label}" \
                         label.drawing="${label_drawing}" \
                         label.color=0xffffffff \
                         label.font="Hack Nerd Font:Bold:10.0" \
                         label.padding_left=19 \
                         label.padding_right=5 \
                         label.y_offset=-6 \
                         label.width="${label_width}" \
                         label.background.drawing="${label_drawing}" \
                         label.background.color=0xffe5484d \
                         label.background.corner_radius=8 \
                         label.background.height=14
