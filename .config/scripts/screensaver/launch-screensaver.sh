#!/bin/bash

FLAG="$HOME/.cache/.screensaver"
if [[ -f "$FLAG" ]]; then
  exit 0
fi

mkdir -p ~/.cache
touch "$FLAG"

ACTIVE_SCREENSAVER=~/.config/scripts/screensaver/pokemon.sh
ACTIVE_WORKSPACES=$(hyprctl monitors -j | jq '.[].activeWorkspace.id')
FOCUSED_MONITOR=$(hyprctl monitors -j | jq -r '.[] | select(.focused == true).name')

pkill rofi
pkill wlogout

# Activate screensaver to monitor(s)
for i in $ACTIVE_WORKSPACES; do
  hyprctl dispatch exec "[workspace $i] alacritty --class Screensaver \
  --config-file ~/.config/alacritty/screensaver.toml \
  -e $ACTIVE_SCREENSAVER $FOCUSED_MONITOR"
done

sleep 0.5

LAST_CURSOR_POSITION=$(hyprctl cursorpos)

# Detect cursor movement
while true; do
  if ! pgrep -f "alacritty --class Screensaver" >/dev/null; then
    rm -rf "$FLAG"
    exit 0
  fi

  CURRENT_CURSOR_POSITION=$(hyprctl cursorpos)

  if [ "$LAST_CURSOR_POSITION" != "$CURRENT_CURSOR_POSITION" ]; then
    break
  fi
  sleep 0.1
done

hyprctl dispatch focusmonitor $FOCUSED_MONITOR
pkill -f "alacritty --class Screensaver" 2>/dev/null
rm -rf "$FLAG"
exit 0
