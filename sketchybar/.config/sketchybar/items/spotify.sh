#!/usr/bin/env bash

COLOR="$ORANGE"

sketchybar --add event spotify_change com.spotify.client.PlaybackStateChanged

sketchybar --add item spotify e \
	--set spotify \
	icon=󰎆 \
	icon.color="$COLOR" \
	icon.padding_left=10 \
	background.color="$BAR_COLOR" \
	background.height=26 \
	background.corner_radius="$CORNER_RADIUS" \
	background.border_width="$BORDER_WIDTH" \
	background.border_color="$COMMENT" \
	background.padding_left=5 \
	background.drawing=on \
	drawing=off \
	label.padding_right=10 \
	scroll_texts=on \
	label.max_chars=20 \
	label.scroll_duration=200 \
	associated_display=active \
	updates=on \
	script="$PLUGIN_DIR/spotify.sh" \
	--subscribe spotify spotify_change
