#!/bin/sh

MAIN_KDBX_PATH="$HOME/documents/keepassxc/Passwords.kdbx"

if [ -z "$SSH_AUTH_SOCK" ]; then
  echo "Error: ssh-agent is not running."
  echo "Exec: eval \$(ssh-agent)"
  exit 1
fi

# verify database exists
if [ ! -f "$MAIN_KDBX_PATH" ]; then
  echo "Error: database not founded: $MAIN_KDBX_PATH"
  exit 1
fi

echo "Unlocking database..."
if keepassxc-cli ssh-agent "$MAIN_KDBX_PATH"; then
  echo "ssh-keys loaded in the agent"
  echo "ssh-keys available:"
  ssh-add -l
  # optional: verify keepassxc is actually running
  if ! pgrep -x "keepassxc" >/dev/null; then
    echo "KeePassXC is not being executed. Exec 'keepassxc' for open the GUI"
  fi
else
  echo "Error: ssh-keys not loaded"
  exit 1
fi
