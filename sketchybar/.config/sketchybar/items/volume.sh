#!/usr/bin/env bash

COLOR="$GREEN"

sketchybar \
	--add item sound right \
	--set sound \
	icon.color="$COLOR" \
	icon.padding_left=10 \
	label.color="$WHITE" \
	label.padding_right=10 \
	background.padding_right=5 \
	script="$PLUGIN_DIR/sound.sh" \
	--subscribe sound volume_change
