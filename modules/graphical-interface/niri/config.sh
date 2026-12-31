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
    "$NOTIFICATION_TITLE" \
    "Something went wrong. '$ERROR_COMMAND' returned $ERROR_CODE"
}

dms run &
NOTIFICATION_TITLE="Initial niri & dux configuration"
NOTIFICATION_ID=$(
  notify-send -p \
    "$NOTIFICATION_TITLE" \
    'please wait...'
)
trap handle_error ERR

dms setup headless --compositor niri --stock-binds --terminal ghostty --no-systemd --force

dms ipc settings set lockPamExternallyManaged true

notify-send -r "$NOTIFICATION_ID" \
  "$NOTIFICATION_TITLE" \
  '<b>Done !</b><br/> Niri is initialized with default dux config (see https://duxlabs.dev/docs).<br/> You may want to use noctalia : help yourself (see https://noctalia.dev/) !'
