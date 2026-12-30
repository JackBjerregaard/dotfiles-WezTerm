#!/usr/bin/env bash

# wttr.in emoji look out of place in the bar, so map the condition text to Nerd Font icons.
DATA="$(curl -sf "wttr.in/?format=%C|%t" 2>/dev/null)"

if [ -z "$DATA" ]; then
	sketchybar --set "$NAME" icon="󰖐" label="No signal"
	exit 0
fi

CONDITION="$(echo "${DATA%%|*}" | tr '[:upper:]' '[:lower:]')"
TEMP="${DATA##*|}"

case "$CONDITION" in
*thunder*) ICON="󰖓"; WORD="Storm" ;;
*snow* | *sleet* | *blizzard* | *ice*) ICON="󰖘"; WORD="Snow" ;;
*rain* | *drizzle* | *shower*) ICON="󰖗"; WORD="Rain" ;;
*fog* | *mist* | *haze*) ICON="󰖑"; WORD="Fog" ;;
*partly*) ICON="󰖕"; WORD="Partly" ;;
*cloud* | *overcast*) ICON="󰖐"; WORD="Cloudy" ;;
*clear* | *sunny*) ICON="󰖙"; WORD="Clear" ;;
*) ICON="󰖐"; WORD="Cloudy" ;;
esac

sketchybar --set "$NAME" icon="$ICON" label="$WORD ${TEMP#+}"
