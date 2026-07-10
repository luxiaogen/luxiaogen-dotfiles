#!/bin/bash

sketchybar --remove '/控制中心,.*/' >/dev/null 2>&1 || true

ALIASES=(
  "控制中心,Clock"
)

for menu_item in "${ALIASES[@]}"
do
  sketchybar --add alias "${menu_item}" right >/dev/null 2>&1 || continue
  sketchybar --set "${menu_item}" background.drawing=off \
                                padding_left=4 \
                                padding_right=4
done
