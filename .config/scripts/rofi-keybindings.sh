#!/bin/bash

KEYCONF="$HOME/.config/hypr/hyprconfig/keybindings.conf"

# Load variable definitions (e.g. $alt = ALT)
declare -A vars
while IFS='=' read -r key val; do
  key=$(echo "$key" | sed 's/[ $]//g')
  val=$(echo "$val" | awk '{print $1}')
  if [[ -n "$key" && -n "$val" ]]; then
    vars["$key"]="$val"
  fi
done < <(grep '^\s*\$' "$KEYCONF")

# Build list of binds
entries=""
while IFS= read -r line; do
  [[ "$line" =~ ^bind ]] || continue

  # Strip comments
  line=$(echo "$line" | sed 's/#.*//')

  # Split bind line: bind = mods, key, action, args
  mods=$(echo "$line" | cut -d',' -f1 | cut -d'=' -f2- | xargs)
  key=$(echo "$line" | cut -d',' -f2 | xargs)
  action=$(echo "$line" | cut -d',' -f3 | xargs)
  args=$(echo "$line" | cut -d',' -f4- | xargs)

  # Expand variables like $alt
  for k in "${!vars[@]}"; do
    mods=$(echo "$mods" | sed "s/\$$k/${vars[$k]}/g")
  done

  # Human-friendly description
  case "$action" in
  exec) desc="$args" ;;
  workspace) desc="Move to workspace $args" ;;
  killactive) desc="Close window" ;;
  togglefloating) desc="Toggle floating" ;;
  *) desc="$action $args" ;;
  esac

  entries+="$mods + $key → $desc|$action $args"$'\n'
done <"$KEYCONF"

# Show in Rofi
choice=$(echo "$entries" | rofi -dmenu -i -p "Keybindings" | awk -F'|' '{print $2}')

# Act on choice (optional — only run exec, otherwise just notify)
if [[ -n "$choice" ]]; then
  if [[ "$choice" == exec* || "$choice" == /* ]]; then
    hyprctl dispatch exec "$choice"
  else
    notify-send "Hyprland" "$choice"
  fi
fi
