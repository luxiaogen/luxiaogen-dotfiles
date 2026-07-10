#!/bin/bash

set -euo pipefail

workspace="$1"
plugin_dir="${CONFIG_DIR}/plugins"
anchor="space.${workspace}.num"

sketchybar --remove "/space\\.${workspace}\\.popup\\..*/" >/dev/null 2>&1 || true

workspace_windows="$(aerospace list-windows --workspace "${workspace}" --format '%{app-name}|%{window-title}|%{window-id}' 2>/dev/null || true)"

popup_args=()
popup_index=1
if [ -n "${workspace_windows}" ]; then
  while IFS='|' read -r app_name window_title window_id
  do
    [ -n "${window_id}" ] || continue

    popup_name="space.${workspace}.popup.${popup_index}"
    popup_label="${window_title}"
    if [ -z "${popup_label}" ]; then
      popup_label="${app_name}"
    fi
    popup_label="$(printf '%s' "${popup_label}" | awk '{
      if (length($0) > 42) print substr($0, 1, 39) "...";
      else print $0
    }')"
    popup_icon="$("${plugin_dir}/app_glyph.sh" "${app_name}")"

    popup_args+=(
      --add item "${popup_name}" "popup.${anchor}"
      --set "${popup_name}"
      "icon=${popup_icon}"
      "icon.drawing=on"
      "label=${popup_label}"
      "width=260"
      "scroll_texts=off"
      "background.height=28"
      "background.corner_radius=6"
      "background.color=0x00000000"
      "click_script=${plugin_dir}/space_window_click.sh ${workspace} ${window_id}"
    )
    popup_index=$((popup_index + 1))
  done <<EOF
${workspace_windows}
EOF
else
  popup_args+=(
    --add item "space.${workspace}.popup.empty" "popup.${anchor}"
    --set "space.${workspace}.popup.empty"
    "icon=􀇾"
    "label=No Windows"
    "label.color=0x88ffffff"
    "click_script=sketchybar --set ${anchor} popup.drawing=off"
  )
fi

if [ "${#popup_args[@]}" -gt 0 ]; then
  sketchybar "${popup_args[@]}"
fi
