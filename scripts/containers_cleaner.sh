#!/bin/bash
# --- CONFIGURATION ---
TARGET_DIR="$HOME/.local/share/containers"
THRESHOLD_GB=150
LOG_FILE="$HOME/.cache/podman_maint.log"

# --- LOGIC ---
USAGE_BYTES=$(dua i -s -b "$TARGET_DIR" | awk '{print $1}')
USAGE_GB=$((USAGE_BYTES / 1024 / 1024 / 1024))
REMAINING=$((THRESHOLD_GB - USAGE_GB))

if [ "$USAGE_GB" -ge "$THRESHOLD_GB" ]; then
  # CLEANUP
  podman system prune -f >>"$LOG_FILE" 2>&1
  podman builder prune -f --filter until=72h >>"$LOG_FILE" 2>&1

  NEW_USAGE_BYTES=$(dua i -s -b "$TARGET_DIR" | awk '{print $1}')
  NEW_USAGE_GB=$((NEW_USAGE_BYTES / 1024 / 1024 / 1024))

  notify-send -u critical "Podman: Limit Reached" "Cleanup executed. From ${USAGE_GB}GB to ${NEW_USAGE_GB}GB."
else
  # MONITORING (Optional: you can comment this out if it bothers you every hour)
  notify-send -u low "Podman Storage" "Current usage: ${USAGE_GB}GB. ${REMAINING}GB remaining until threshold."
fi
