#!/bin/bash
# If internal monitor on initial boot is disabled, enable it

STATE="$HOME/.config/hypr/hyprconfig/monitor-state.lua"

if grep -q 'internal_disabled = true' "$STATE"; then
  printf 'return { internal_disabled = false }\n' >"$STATE" || exit 1
fi

start-hyprland
