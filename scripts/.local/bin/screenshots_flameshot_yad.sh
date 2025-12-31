#!/bin/bash

# Define default base folder
BASE_DIR="$HOME/media/images"

# Create the YAD dialog to select file/path
# --file: file selection mode
# --save: enables "Save As" mode
# --confirm-overwrite: warning if the file already exists
FILE_PATH=$(yad --file --save --center \
  --title="Save Screenshot As..." \
  --filename="$BASE_DIR/$(date +%Y-%m-%d_%H-%M-%S).png" \
  --file-filter="Images | *.png *.jpg" \
  --width=600 --height=400 \
  --window-icon="camera-photo")

# If the user did not press "Cancel"
if [ ! -z "$FILE_PATH" ]; then
  # Run flameshot in the selected area and save to the chosen path
  flameshot gui -p "$FILE_PATH"
fi
