#!/bin/bash

# 音量显示插件

if [ "$SENDER" = "volume_change" ]; then
  VOLUME="$INFO"

  case "$VOLUME" in
    [6-9][0-9]|100)
      ICON="󰕾"
      ICON_COLOR=0xffe0e0e0
      ;;
    [3-5][0-9])
      ICON="󰖀"
      ICON_COLOR=0xffe0e0e0
      ;;
    [1-9]|[1-2][0-9])
      ICON="󰕿"
      ICON_COLOR=0xffb0b0b0
      ;;
    *)
      ICON="󰖁"
      ICON_COLOR=0xff606060
      ;;
  esac

  sketchybar --set "$NAME" icon="$ICON" \
                           icon.color="$ICON_COLOR" \
                           label="${VOLUME}%" \
                           label.color=0xffb0b0b0
fi
