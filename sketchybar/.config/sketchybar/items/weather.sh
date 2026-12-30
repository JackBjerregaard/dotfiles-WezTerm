#!/usr/bin/env bash

COLOR="$CYAN"

sketchybar --add item weather right \
	--set weather \
	update_freq=1800 \
	icon.color="$COLOR" \
	icon.padding_left=10 \
	label.color="$WHITE" \
	label.padding_left=3 \
	label.padding_right=10 \
	background.height=26 \
	background.corner_radius="$CORNER_RADIUS" \
	background.padding_right=5 \
	background.border_width="$BORDER_WIDTH" \
	background.border_color="$COMMENT" \
	background.color="$BAR_COLOR" \
	background.drawing=on \
	script="$PLUGIN_DIR/weather.sh"
