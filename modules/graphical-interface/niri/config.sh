#!/bin/env sh
# This script inicialize user niri configuration with default dux configuration
#
# - dux is launched by niri
# - dms lockPamExternallyManaged = true (yubikey support in lockscreen)
#
set -o errexit
set -o pipefail
set -o nounset

NOTIFICATION_ID=$(notify-send -p 'Initial niri & dux configuration' 'please wait...')

# Generate user dms config
dms run &

TMPCONFIG=$(mktemp)
DMSCONFIG=~/.config/dms/settings.json
while [ ! –e "$DMSCONFIG" ]; do
  sleep 1
done

sleep 0.5

jq '.lockPamExternallyManaged = true' "$DMSCONFIG" >"$TMPCONFIG"
mv "$TMPCONFIG" "$DMSCONFIG"

# Default niri configuration for dux (as this command rewrite ~/.config/niri/config.kdl it need to be the last)
dms setup headless --compositor niri --stock-binds --terminal ghostty --no-systemd --force

notify-send -r $NOTIFICATION_ID 'Initial niri & dux configuration' 'Done !'
