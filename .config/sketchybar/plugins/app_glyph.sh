#!/bin/bash

case "$1" in
  "Google Chrome" | "Google Chrome Canary" | "Chromium")
    echo ""
    ;;
  "kitty")
    echo "󰄛"
    ;;
  "Ghostty" | "iTerm" | "Terminal" | "Warp" | "Alacritty" | "WezTerm")
    echo ""
    ;;
  "Obsidian")
    echo "󰎚"
    ;;
  "SiYuan")
    echo "󱞁"
    ;;
  "访达" | "Finder")
    echo ""
    ;;
  "Codex")
    echo "󰚩"
    ;;
  "Code" | "Code - Insiders" | "Cursor" | "Windsurf" | "Zed" | "Sublime Text")
    echo ""
    ;;
  "微信" | "WeChat" | "企业微信" | "QQ" | "Telegram" | "Discord")
    echo ""
    ;;
  "Mail" | "邮件" | "Airmail" | "Spark")
    echo ""
    ;;
  "Safari" | "Arc" | "Firefox" | "Brave Browser" | "Microsoft Edge")
    echo "󰖟"
    ;;
  "UU远程" | "向日葵" | "SunloginClient" | "ToDesk")
    echo "󰍹"
    ;;
  "System Settings" | "System Preferences" | "系统设置")
    echo ""
    ;;
  *)
    echo ""
    ;;
esac
