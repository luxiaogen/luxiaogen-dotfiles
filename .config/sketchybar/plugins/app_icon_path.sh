#!/bin/bash

set -euo pipefail

app_name="${1:-}"
[ -n "${app_name}" ] || exit 0

bundle_path=""
case "${app_name}" in
  "Codex")
    bundle_path="/Applications/Codex.app"
    ;;
  "kitty")
    bundle_path="/Applications/kitty.app"
    ;;
  "Obsidian")
    bundle_path="/Applications/Obsidian.app"
    ;;
  "SiYuan")
    bundle_path="/Applications/SiYuan.app"
    ;;
  "Google Chrome")
    bundle_path="/Applications/Google Chrome.app"
    ;;
  "访达" | "Finder")
    bundle_path="/System/Library/CoreServices/Finder.app"
    ;;
  "系统设置" | "System Settings")
    bundle_path="/System/Applications/System Settings.app"
    ;;
  "UU远程" | "UURemote")
    bundle_path="/Applications/UURemote.app"
    ;;
  "微信" | "WeChat")
    bundle_path="/Applications/WeChat.app"
    ;;
esac

if [ -z "${bundle_path}" ]; then
  for search_dir in "/Applications" "${HOME}/Applications" "/System/Applications" "/System/Library/CoreServices"
  do
    [ -d "${search_dir}" ] || continue
    candidate="$(find "${search_dir}" -maxdepth 2 -type d -iname "${app_name}.app" 2>/dev/null | head -n 1)"
    if [ -n "${candidate}" ]; then
      bundle_path="${candidate}"
      break
    fi
  done
fi

if [ -n "${bundle_path}" ] && [ -f "${bundle_path}/Contents/Info.plist" ]; then
  bundle_id="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "${bundle_path}/Contents/Info.plist" 2>/dev/null || true)"
  if [ -n "${bundle_id}" ]; then
    echo "app.${bundle_id}"
    exit 0
  fi
fi

printf 'app.%s\n' "${app_name}"
