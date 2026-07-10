#!/bin/bash

set -euo pipefail

workspace="$1"
item="space.${workspace}.num"
plugin_dir="${CONFIG_DIR}/plugins"

close_args=()
while IFS= read -r sid
do
  [ -n "${sid}" ] || continue
  close_args+=(--set "space.${sid}.num" popup.drawing=off)
done < <(aerospace list-workspaces --all)

if [ "${#close_args[@]}" -gt 0 ]; then
  sketchybar "${close_args[@]}"
fi

current_workspace="$(aerospace list-workspaces --focused 2>/dev/null || true)"
aerospace workspace "${workspace}" >/dev/null 2>&1 || true
sketchybar --trigger aerospace_workspace_change \
  FOCUSED_WORKSPACE="${workspace}" \
  PREV_WORKSPACE="${current_workspace}" >/dev/null 2>&1 || true

window_count="$(aerospace list-windows --workspace "${workspace}" --count 2>/dev/null || echo 0)"
if [ "${window_count}" -eq 0 ]; then
  exit 0
fi

if [ "${BUTTON:-left}" = "right" ] || [ "${current_workspace}" = "${workspace}" ]; then
  "${plugin_dir}/aerospace_popup.sh" "${workspace}" >/dev/null 2>&1 || true
  sketchybar --set "${item}" popup.drawing=on
fi
