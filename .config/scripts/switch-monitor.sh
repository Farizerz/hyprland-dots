#!/bin/bash

STATE="$HOME/.config/hypr/hyprconfig/monitor-state.lua"
LID_STATE=$(grep -i 'closed' /proc/acpi/button/lid/LID/state 2>/dev/null)

set_internal_disabled() {
  printf 'return { internal_disabled = %s }\n' "$1" >"$STATE" || return 1
  hyprctl reload || return 1
}

if [[ $LID_STATE == *"closed"* ]]; then
  if ! grep -q 'internal_disabled = true' "$STATE"; then
    set_internal_disabled true
  fi
elif ! grep -q 'internal_disabled = false' "$STATE"; then
  set_internal_disabled false
fi
