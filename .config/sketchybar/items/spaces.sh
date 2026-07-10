#!/usr/bin/env bash

max_icons=3

sketchybar --remove "/space\\..*\\.bracket/" >/dev/null 2>&1 || true
sketchybar --remove "/space\\..*\\.app\\.[0-9]+/" >/dev/null 2>&1 || true
sketchybar --remove "/space\\..*\\.num/" >/dev/null 2>&1 || true
sketchybar --remove aerospace.updater >/dev/null 2>&1 || true

while IFS= read -r sid
do
  [ -n "$sid" ] || continue

  sketchybar --remove "space.${sid}" >/dev/null 2>&1 || true

  number_item=(
    drawing=off
    padding_left=2
    padding_right=0
    icon="$sid"
    icon.padding_left=4
    icon.padding_right=2
    icon.font="Hack Nerd Font:Bold:12.0"
    background.color=0x30ffffff
    background.corner_radius=4
    background.height=20
    background.drawing=off
    label.drawing=off
    popup.align=center
    popup.background.color=0xee1a1a2e
    popup.background.corner_radius=8
    popup.background.border_width=1
    popup.background.border_color=0x22ffffff
    popup.blur_radius=20
    popup.height=30
    popup.y_offset=4
    click_script="$PLUGIN_DIR/space_click.sh $sid"
  )

  sketchybar --add item "space.${sid}.num" left \
             --set "space.${sid}.num" "${number_item[@]}"

  members=("space.${sid}.num")
  for idx in $(seq 1 "${max_icons}")
  do
    sketchybar --add item "space.${sid}.app.${idx}" left \
               --set "space.${sid}.app.${idx}" drawing=off \
                                                  padding_left=0 \
                                                  padding_right=0 \
                                                  width=14 \
                                                  icon.drawing=off \
                                                  label.drawing=off \
                                                  label.font="Hack Nerd Font:Bold:11.0" \
                                                  label.padding_left=0 \
                                                  label.padding_right=0 \
                                                  background.color=0x00000000 \
                                                  background.corner_radius=6 \
                                                  background.height=16 \
                                                  background.drawing=off \
                                                  background.image.drawing=off \
                                                  background.image.scale=0.52 \
                                                  click_script="$PLUGIN_DIR/space_click.sh $sid"
  done
done < <(aerospace list-workspaces --all)

sketchybar --add item aerospace.updater left \
           --set aerospace.updater drawing=off \
                                  updates=on \
                                  script="$PLUGIN_DIR/aerospace_state.sh" \
                                  update_freq=1 \
           --subscribe aerospace.updater aerospace_workspace_change front_app_switched system_woke
