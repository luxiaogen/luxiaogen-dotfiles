#!/bin/bash

set -euo pipefail

focused="$(aerospace list-windows --focused --format '%{app-name}|%{window-title}' 2>/dev/null || true)"
[ -n "${focused}" ] || exit 0

app_name="$(printf '%s\n' "${focused}" | cut -d'|' -f1)"
window_title="$(printf '%s\n' "${focused}" | cut -d'|' -f2-)"
label="${window_title}"

if [ -z "${label}" ]; then
  label="${app_name}"
fi

label="$(printf '%s' "${label}" | awk '{
  if (length($0) > 52) print substr($0, 1, 49) "...";
  else print $0
}')"

icon="$("$CONFIG_DIR/plugins/app_glyph.sh" "${app_name}")"
app_icon_path="$("$CONFIG_DIR/plugins/app_icon_path.sh" "${app_name}")"

if [ -n "${app_icon_path}" ]; then
  sketchybar --set "$NAME" icon.drawing=off \
                           background.drawing=on \
                           background.color=0x00000000 \
                           background.height=24 \
                           background.image="${app_icon_path}" \
                           background.image.string="${app_icon_path}" \
                           background.image.drawing=on \
                           background.image.scale=0.72 \
                           background.image.padding_left=0 \
                           background.image.padding_right=0 \
                           label.drawing=off \
                           label="${label}"
else
  icon="$("$CONFIG_DIR/plugins/app_glyph.sh" "${app_name}")"
  sketchybar --set "$NAME" background.image.drawing=off \
                           icon="${icon}" \
                           icon.drawing=on \
                           label.drawing=off \
                           label="${label}"
fi
