#!/usr/bin/env bash
# Restart AeroSpace if its control socket has vanished.
#
# macOS temp cleanup can delete /tmp/bobko.aerospace-<user>.sock while the app
# keeps running. The `aerospace` CLI then fails, and SketchyBar can no longer
# tell which workspace is focused (the highlight stops following you).
# Run periodically by ~/Library/LaunchAgents/local.aerospace-socket-guard.plist.

pgrep -qx AeroSpace || exit 0            # not running: nothing to repair
[ -S "/tmp/bobko.aerospace-$USER.sock" ] && exit 0

osascript -e 'quit app "AeroSpace"'
sleep 2
open -a AeroSpace
sleep 3
/opt/homebrew/bin/sketchybar --reload
