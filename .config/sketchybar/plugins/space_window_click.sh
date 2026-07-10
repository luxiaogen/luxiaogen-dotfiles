#!/bin/bash

set -euo pipefail

workspace="$1"
window_id="$2"
previous_workspace="$(aerospace list-workspaces --focused 2>/dev/null || true)"

aerospace workspace "${workspace}" >/dev/null 2>&1 || true
aerospace focus --window-id "${window_id}" >/dev/null 2>&1 || true
sketchybar --trigger aerospace_workspace_change \
  FOCUSED_WORKSPACE="${workspace}" \
  PREV_WORKSPACE="${previous_workspace}" >/dev/null 2>&1 || true
sketchybar --set "space.${workspace}.num" popup.drawing=off
