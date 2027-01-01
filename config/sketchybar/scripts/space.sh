#!/bin/sh
# Keep the workspace number, selection styling, and open-app glyphs together.
# SketchyBar's space_windows_change event supplies apps keyed by app name.

SPACE_ID="${NAME#space.}"

if [ "$SENDER" != "space_windows_change" ]; then
  if [ "$SELECTED" = "true" ]; then
    sketchybar --set "$NAME" background.drawing=on \
                             background.color=0xFFeed49f \
                             icon.color=0xFF181926
  else
    sketchybar --set "$NAME" background.drawing=off \
                             icon.color=0xFF8087a2
  fi
fi

if [ "$SENDER" = "space_windows_change" ]; then
  EVENT_SPACE="$(printf '%s' "$INFO" | jq -r '.space // empty' 2>/dev/null)"
  [ "$EVENT_SPACE" = "$SPACE_ID" ] || exit 0
  APP_NAMES="$(printf '%s' "$INFO" | jq -r '.apps | keys[]' 2>/dev/null)"
elif command -v yabai >/dev/null 2>&1; then
  APP_NAMES="$(yabai -m query --windows --space "$SPACE_ID" 2>/dev/null | jq -r '[.[].app] | unique[]' 2>/dev/null)"
else
  exit 0
fi

APP_ICONS="$(printf '%s\n' "$APP_NAMES" | sed -n '1,4p' | while IFS= read -r APP; do
  [ -z "$APP" ] && continue
  case "$APP" in
    Finder) ICON="󰉋" ;;
    Safari) ICON="" ;;
    "Google Chrome"|Chrome) ICON="" ;;
    Firefox) ICON="" ;;
    "Brave Browser"|Arc) ICON="󰖟" ;;
    iTerm2|Terminal) ICON="" ;;
    "Visual Studio Code"|Code|Cursor) ICON="󰨞" ;;
    Slack) ICON="" ;;
    "Microsoft Teams"|Teams) ICON="󰊻" ;;
    Spotify) ICON="" ;;
    Music) ICON="" ;;
    Mail) ICON="󰇮" ;;
    Calendar) ICON="󰃭" ;;
    Notes) ICON="󰎞" ;;
    Xcode) ICON="" ;;
    Messages) ICON="󰍦" ;;
    *) ICON="•" ;;
  esac
  printf '%s ' "$ICON"
done)"
APP_ICONS="${APP_ICONS% }"

if [ -n "$APP_ICONS" ]; then
  sketchybar --set "$NAME" label="$APP_ICONS" label.drawing=on
else
  sketchybar --set "$NAME" label.drawing=off label=""
fi
