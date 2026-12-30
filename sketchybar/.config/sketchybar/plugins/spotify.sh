#!/usr/bin/env bash

# No event payload (bar just loaded): ask Spotify directly, without launching it
if [ -z "$INFO" ] && pgrep -x Spotify >/dev/null; then
	NOW="$(osascript -e 'tell application "Spotify" to return (player state as string) & linefeed & name of current track & linefeed & artist of current track' 2>/dev/null)"
	INFO="$(printf '%s' "$NOW" | jq -Rs 'split("\n") | {"Player State": (if .[0] == "playing" then "Playing" else .[0] end), Name: .[1], Artist: .[2]}')"
fi

STATE="$(echo "$INFO" | jq -r '."Player State"')"

if [ "$STATE" = "Playing" ]; then
	MEDIA="$(echo "$INFO" | jq -r '.Name + " - " + .Artist')"
	sketchybar --set "$NAME" label="$MEDIA" drawing=on
else
	sketchybar --set "$NAME" drawing=off
fi
