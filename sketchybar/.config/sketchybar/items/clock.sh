#!/usr/bin/env bash

COLOR="$MAGENTA"

sketchybar --add item clock right \
	--set clock update_freq=10 \
	icon.padding_left=10 \
	icon.color="$COLOR" \
	icon="" \
	label.color="$WHITE" \
	label.padding_right=5 \
	label.width=52 \
	align=center \
	background.padding_right=2 \
	script="$PLUGIN_DIR/clock.sh"
