#!/bin/bash

set -euo pipefail

plugin_dir="${CONFIG_DIR}/plugins"
max_icons=3
focused_workspace="${FOCUSED_WORKSPACE:-${AEROSPACE_FOCUSED_WORKSPACE:-}}"
if [ -z "${focused_workspace}" ]; then
  focused_workspace="$(aerospace list-workspaces --focused 2>/dev/null || true)"
fi

workspace_lines="$(aerospace list-workspaces --all --format '%{workspace}|%{workspace-is-visible}')"
window_lines="$(aerospace list-windows --all --format '%{workspace}|%{app-name}' 2>/dev/null || true)"
focused_app="$(aerospace list-windows --focused --format '%{app-name}' 2>/dev/null || true)"

args=()
while IFS='|' read -r workspace is_visible
do
  [ -n "${workspace}" ] || continue
  sketchybar --query "space.${workspace}.num" >/dev/null 2>&1 || continue

  workspace_apps="$(printf '%s\n' "${window_lines}" | awk -F'|' -v ws="${workspace}" '$1 == ws { print $2 }')"
  unique_apps="$(printf '%s\n' "${workspace_apps}" | awk 'NF && !seen[$0]++')"
  app_count="$(printf '%s\n' "${unique_apps}" | awk 'NF { count++ } END { print count + 0 }')"

  ordered_apps="${unique_apps}"
  if [ "${workspace}" = "${focused_workspace}" ] &&
     [ -n "${focused_app}" ] &&
     printf '%s\n' "${unique_apps}" | grep -Fxq "${focused_app}"; then
    ordered_apps="$(printf '%s\n' "${focused_app}"
                    printf '%s\n' "${unique_apps}" | awk -v app="${focused_app}" 'NF && $0 != app')"
  fi

  background_drawing=off
  background_color=0x40ffffff
  icon_color=0xffffffff
  badge_color=0x18ffffff

  if [ "${workspace}" = "${focused_workspace}" ]; then
    background_drawing=on
    background_color=0xffa7dca5
    icon_color=0xff101314
    badge_color=0x22000000
  elif [ "${app_count}" -gt 0 ]; then
    background_drawing=on
  fi

  drawing=off
  if [ "${workspace}" = "${focused_workspace}" ] || [ "${app_count}" -gt 0 ]; then
    drawing=on
  fi

  args+=(
    --set "space.${workspace}.num"
    "drawing=${drawing}"
    "padding_right=1"
    "icon.color=${icon_color}"
    "background.drawing=${background_drawing}"
    "background.color=${background_color}"
    "background.corner_radius=5"
  )

  slot_index=1
  visible_slots=0
  while IFS= read -r app_name
  do
    [ -n "${app_name}" ] || continue
    [ "${slot_index}" -le "${max_icons}" ] || break

    visible_slots="${slot_index}"
    item="space.${workspace}.app.${slot_index}"
    background_image="$("${plugin_dir}/app_icon_path.sh" "${app_name}")"

    if [ -n "${background_image}" ]; then
      args+=(
        --set "${item}"
        "drawing=${drawing}"
        "width=14"
        "padding_right=0"
        "icon.drawing=off"
        "label="
        "label.drawing=off"
        "background.drawing=on"
        "background.color=${badge_color}"
        "background.corner_radius=6"
        "background.height=16"
        "background.image.string=${background_image}"
        "background.image.drawing=on"
        "background.image.scale=0.52"
      )
    else
      glyph="$("${plugin_dir}/app_glyph.sh" "${app_name}")"
      args+=(
        --set "${item}"
        "drawing=${drawing}"
        "width=14"
        "padding_right=0"
        "icon.drawing=off"
        "label=${glyph}"
        "label.drawing=on"
        "label.color=${icon_color}"
        "background.drawing=on"
        "background.color=${badge_color}"
        "background.corner_radius=6"
        "background.height=16"
        "background.image.drawing=off"
      )
    fi

    slot_index=$((slot_index + 1))
  done <<EOF
${ordered_apps}
EOF

  while [ "${slot_index}" -le "${max_icons}" ]
  do
    item="space.${workspace}.app.${slot_index}"
    args+=(
      --set "${item}"
      "drawing=off"
      "padding_right=0"
      "label="
      "label.drawing=off"
      "background.drawing=off"
      "background.image.drawing=off"
    )

    slot_index=$((slot_index + 1))
  done

  if [ "${visible_slots}" -gt 0 ]; then
    args+=(
      --set "space.${workspace}.num"
      "padding_right=0"
      --set "space.${workspace}.app.${visible_slots}"
      "padding_right=2"
    )
  fi
done <<EOF
${workspace_lines}
EOF

if [ "${#args[@]}" -gt 0 ]; then
  sketchybar "${args[@]}"
fi
