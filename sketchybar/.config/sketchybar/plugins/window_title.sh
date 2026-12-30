#!/usr/bin/env bash

# Title of the focused window.
#
# Was: yabai -m query --windows --window | jq -r '.title'
# AeroSpace exposes the same thing without needing jq.

TITLE=$(aerospace list-windows --focused --format '%{window-title}' 2>/dev/null)

# Drop a leading status symbol (e.g. Claude Code's spinner): the bar only refreshes
# on focus changes, so it would freeze on a stale one.
TITLE=$(printf '%s' "$TITLE" | perl -CSD -pe 's/^[\p{So}\x{2800}-\x{28FF}*·]+\s*//')

if [ -n "$TITLE" ] && [ "${#TITLE}" -gt 1 ]; then
  [ "${#TITLE}" -gt 36 ] && TITLE="${TITLE:0:36}…"
  sketchybar --set "$NAME" drawing=on label="› $TITLE"
else
  sketchybar --set "$NAME" drawing=off
fi
