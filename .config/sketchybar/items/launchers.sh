#!/bin/bash

sketchybar --remove '/launcher\..*/' >/dev/null 2>&1 || true

LAUNCHERS=(
  "tomo|Tomo|app.com.elvish.tomo|icon"
  "todesk|ToDesk|app.com.youqu.todesk.mac|icon"
  "contexts|Contexts||count"
  "betterdisplay|BetterDisplay|app.pro.betterdisplay.BetterDisplay|icon"
  "tencentdocs|TencentDocs|app.com.tencent.mac.tdappdesktop|icon"
  "clashx|ClashX|app.com.west2online.ClashX|icon"
  "inputsource|Input Source Pro|app.com.runjuu.Input-Source-Pro|icon"
  "wechat|WeChat|app.com.tencent.xinWeChat|dynamic"
)

for entry in "${LAUNCHERS[@]}"
do
  IFS='|' read -r key app_name app_token style <<<"${entry}"
  item="launcher.${key}"

  sketchybar --add item "${item}" right >/dev/null 2>&1 || continue

  case "${style}" in
    count)
      sketchybar --set "${item}" icon.drawing=off \
                                 label="4" \
                                 label.drawing=on \
                                 label.color=0xff101314 \
                                 label.font="Hack Nerd Font:Bold:14.0" \
                                 label.padding_left=0 \
                                 label.padding_right=0 \
                                 width=24 \
                                 padding_left=2 \
                                 padding_right=2 \
                                 background.drawing=on \
                                 background.color=0xf7ffffff \
                                 background.corner_radius=6 \
                                 background.height=24 \
                                 click_script="open -a '${app_name}' && osascript -e 'tell application \"${app_name}\" to activate'"
      ;;
    dynamic)
      sketchybar --set "${item}" icon.drawing=off \
                                 label.drawing=off \
                                 width=34 \
                                 padding_left=2 \
                                 padding_right=2 \
                                 script="bash $PLUGIN_DIR/wechat.sh" \
                                 update_freq=5 \
                                 click_script="open -a '${app_name}' && osascript -e 'tell application \"${app_name}\" to activate'"
      sketchybar --subscribe "${item}" front_app_switched aerospace_workspace_change system_woke
      ;;
    *)
      sketchybar --set "${item}" icon.drawing=off \
                                 label.drawing=off \
                                 width=28 \
                                 padding_left=2 \
                                 padding_right=2 \
                                 background.drawing=on \
                                 background.color=0x16000000 \
                                 background.corner_radius=7 \
                                 background.height=24 \
                                 background.image.string="${app_token}" \
                                 background.image.drawing=on \
                                 background.image.scale=0.68 \
                                 click_script="open -a '${app_name}' && osascript -e 'tell application \"${app_name}\" to activate'"
      ;;
  esac
done
