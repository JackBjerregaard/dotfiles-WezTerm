#!/usr/bin/env bash

COLOR="$BLUE"

sketchybar --add item calendar right \
	--set calendar update_freq=15 \
	icon.color="$COLOR" \
	icon.padding_left=10 \
	label.color="$WHITE" \
	label.padding_right=10 \
	background.padding_right=5 \
	script="$PLUGIN_DIR/calendar.sh"
