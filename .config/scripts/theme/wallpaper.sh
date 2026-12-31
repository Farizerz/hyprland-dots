#!/bin/bash

IMAGE_PATH="$1"
WALLPAPER_DIR="$HOME/.local/share/assets/wallpapers"
WALLPAPER_PATH="$IMAGE_PATH"
WAYPAPER_CONFIG="$HOME/.config/waypaper/config.ini"

if [[ ! -r "$WAYPAPER_CONFIG" ]]; then
  echo "Could not read Waypaper settings from $WAYPAPER_CONFIG" >&2
  exit 1
fi

get_setting() {
  sed -n "s/^$1 *= *//p" "$WAYPAPER_CONFIG" | head -n 1
}

if [[ -z "$WALLPAPER_PATH" ]]; then
  mapfile -d '' -t WALLPAPERS < <(
    find "$WALLPAPER_DIR" -type f \( \
      -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o \
      -iname '*.webp' -o -iname '*.bmp' -o -iname '*.gif' \
    \) -print0
  )

  if [[ ${#WALLPAPERS[@]} -eq 0 ]]; then
    echo "No wallpaper images found in $WALLPAPER_DIR" >&2
    exit 1
  fi

  WALLPAPER_PATH="${WALLPAPERS[RANDOM % ${#WALLPAPERS[@]}]}"
fi

if [[ ! -f "$WALLPAPER_PATH" ]]; then
  echo "Wallpaper not found: $WALLPAPER_PATH" >&2
  exit 1
fi

TRANSITION_TYPE=$(get_setting swww_transition_type)
TRANSITION_STEP=$(get_setting swww_transition_step)
TRANSITION_ANGLE=$(get_setting swww_transition_angle)
TRANSITION_DURATION=$(get_setting swww_transition_duration)
TRANSITION_FPS=$(get_setting swww_transition_fps)
if [[ -z "$TRANSITION_TYPE" || -z "$TRANSITION_STEP" || -z "$TRANSITION_ANGLE" || -z "$TRANSITION_DURATION" || -z "$TRANSITION_FPS" ]]; then
  echo "Waypaper settings are missing the swww transition options" >&2
  exit 1
fi

if ! command -v awww >/dev/null || ! command -v awww-daemon >/dev/null; then
  echo "The awww (swww-compatible) backend is not installed" >&2
  exit 1
fi

if ! pgrep -x awww-daemon >/dev/null; then
  awww-daemon --no-cache >/dev/null 2>&1 &
fi

READY=false
for _ in {1..20}; do
  if awww query >/dev/null 2>&1; then
    READY=true
    break
  fi
  sleep 0.1
done
if [[ "$READY" != true ]]; then
  echo "The awww daemon did not become ready" >&2
  exit 1
fi

if ! awww img \
  --resize crop \
  --fill-color ffffff \
  --transition-type "$TRANSITION_TYPE" \
  --transition-pos center \
  --transition-step "$TRANSITION_STEP" \
  --transition-angle "$TRANSITION_ANGLE" \
  --transition-duration "$TRANSITION_DURATION" \
  --transition-fps "$TRANSITION_FPS" \
  "$WALLPAPER_PATH"; then
  echo "Failed to set wallpaper with awww" >&2
  exit 1
fi

if ! grep -q '^wallpaper *= *' "$WAYPAPER_CONFIG"; then
  echo "Could not find the wallpaper setting in $WAYPAPER_CONFIG" >&2
  exit 1
fi

ESCAPED_PATH=${WALLPAPER_PATH//\\/\\\\}
ESCAPED_PATH=${ESCAPED_PATH//&/\\&}
ESCAPED_PATH=${ESCAPED_PATH//|/\\|}
sed -i "s|^wallpaper *=.*$|wallpaper = $ESCAPED_PATH|" "$WAYPAPER_CONFIG"

# Change lockscreen to selected wallpaper
TARGET="$HOME/.local/share/assets/lockscreens/lockscreen.jpg"

# Check file extension (case-insensitive)
EXT="${WALLPAPER_PATH##*.}"
EXT_LOWER=$(echo "$EXT" | tr '[:upper:]' '[:lower:]')

if [[ "$EXT_LOWER" == "jpg" || "$EXT_LOWER" == "jpeg" ]]; then
  cp "$WALLPAPER_PATH" "$TARGET"
else
  magick "$WALLPAPER_PATH[0]" "$TARGET"
fi

# Change the color scheme using pywal
wal -i "$WALLPAPER_PATH"

### Hyprland Colors ###

COLORS_SCSS="$HOME/.cache/wal/colors.scss"
COLOR14=$(sed -n 's/^\$color14:[[:space:]]*#\([[:xdigit:]]\{6\}\);/\1/p' "$COLORS_SCSS" | head -n 1)
COLOR13=$(sed -n 's/^\$color13:[[:space:]]*#\([[:xdigit:]]\{6\}\);/\1/p' "$COLORS_SCSS" | head -n 1)
BACKGROUND=$(sed -n 's/^\$background:[[:space:]]*#\([[:xdigit:]]\{6\}\);/\1/p' "$COLORS_SCSS" | head -n 1)

if [[ -z "$COLOR14" || -z "$COLOR13" || -z "$BACKGROUND" ]]; then
  echo "Could not read the Hyprland colors from $COLORS_SCSS" >&2
  exit 1
fi

cat >"$HOME/.config/hypr/hyprconfig/colors.lua" <<EOF
hl.config({
    general = {
        col = {
            active_border = {
                colors = { "rgba(${COLOR14}ee)", "rgba(${COLOR13}ee)" },
                angle = 45,
            },
            inactive_border = "rgba(${BACKGROUND}ee)",
        },
    },
})
EOF
hyprctl reload || {
  echo "Failed to reload Hyprland after updating its colors" >&2
  exit 1
}

### Import css colors ###
mkdir -p "$HOME/.config/colors/"
cp $HOME/.cache/wal/colors-waybar.css $HOME/.config/colors/colors.css

### Alacritty colors ###
INPUT_FILE=$HOME/.cache/wal/colors-kitty.conf
OUTPUT_FILE=$HOME/.cache/wal/colors-alacritty.toml

# Read all key-value pairs from alacritty config
declare -A colors
while read -r key value; do
  [[ "$key" =~ ^#.*$ || -z "$key" ]] && continue
  colors[$key]=$value
done <"$INPUT_FILE"

# Write to alacritty.toml
cat <<EOF >"$OUTPUT_FILE"
[colors.primary]
foreground = "${colors[foreground]}"
background = "${colors[background]}"

[colors.normal]
black   = "${colors[color0]}"
red     = "${colors[color1]}"
green   = "${colors[color2]}"
yellow  = "${colors[color3]}"
blue    = "${colors[color4]}"
magenta = "${colors[color5]}"
cyan    = "${colors[color6]}"
white   = "${colors[color7]}"

[colors.bright]
black   = "${colors[color8]}"
red     = "${colors[color9]}"
green   = "${colors[color10]}"
yellow  = "${colors[color11]}"
blue    = "${colors[color12]}"
magenta = "${colors[color13]}"
cyan    = "${colors[color14]}"
white   = "${colors[color15]}"
EOF

echo "✅ Converted to $OUTPUT_FILE"
