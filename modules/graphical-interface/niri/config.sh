#!/bin/env sh
# This script inicialize user niri configuration with default dux configuration
#
# - dux is launched by niri (not systemd)
# - dms lockPamExternallyManaged = true (yubikey support in lockscreen)
#
set -o errexit
set -o pipefail
set -o nounset

# Generate user dms config
dms run &

NOTIFICATION_ID=$(notify-send -p 'Initial niri & dux configuration' 'please wait...')

while ! test -s "$DMSCONFIG"; do
  sleep 0.25
done

dms ipc settings set lockPamExternallyManaged true

dms setup headless --compositor niri --stock-binds --terminal ghostty --no-systemd --force

notify-send -r $NOTIFICATION_ID 'Initial niri & dux configuration' 'Done (you may want to use noctalia : help yourself) !'
