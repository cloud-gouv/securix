#!/bin/env bash
# This script inicialize user niri configuration with default dux configuration
#
# - dux is launched by niri (not systemd)
# - dms lockPamExternallyManaged = true (yubikey support in lockscreen)
#
set -o errexit
set -o pipefail
set -o nounset

function handle_error() {
  local ERROR_CODE="$?"
  local ERROR_LINE="$BASH_LINENO"
  local ERROR_COMMAND="$BASH_COMMAND"

  notify-send -p "$NOTIFICATION_ID" \
    "Initial niri & dux configuration" \
    "Something went wrong. '$ERROR_COMMAND' returned $ERROR_CODE"
}

NOTIFICATION_ID=$(notify-send -p 'Initial niri & dux configuration' 'please wait...')
trap handle_error ERR

# Generate user dms config
dms run &

dms setup headless --compositor niri --stock-binds --terminal ghostty --no-systemd --force

dms ipc settings set lockPamExternallyManaged true

notify-send -r $NOTIFICATION_ID 'Initial niri & dux configuration' 'Done (you may want to use noctalia : help yourself) !'
