#!/bin/bash

RUSTUP_BIN=$(command -v rustup)

if [ -z "$RUSTUP_BIN" ]; then
  echo "  ERROR: \$RUSTUP_BIN (rustup pkg) not found."
  echo "cmd checks: 'command -v rustup' / 'which rustup'"
  echo "ensure rustup pkg is installed."
  exit 1
fi

NOTIFICATION_TITLE="✨ Rustup Update Succesful"
NOTIFICATION_BODY="'rustup update' cmd has been executed. Check stdout for potential error messages."

# 1. Run the Rustup update
# use 'ripgrep' to check if an actual update occurred.
UPDATE_OUTPUT=$("$RUSTUP_BIN" update 2>&1)

# 2. Check if there were actual changes (If the output contains 'is up to date', it was not updated)
if echo "$UPDATE_OUTPUT" | rg -q "is up to date"; then
  echo "$(date): Rust toolchain was already up to date."
else
  # If there was an update or an error, notify.
  # We use 'notify-send' only if there was activity (update or error).
  notify-send -u normal -i software-update "$NOTIFICATION_TITLE" "$NOTIFICATION_BODY"
  echo "Update executed. Check logs or run 'rustup update' for details." >>"$HOME/rustup_update_log.log"
fi
