#!/bin/bash
# --- CONFIGURATION ---
TARGET_DIR="$HOME/.local/share/containers"
THRESHOLD_GB=150
LOG_FILE="$HOME/.cache/podman_maint.log"

# --- LOGIC ---
if ! command -v dua &>/dev/null; then
  notify-send "Error" "dua-cli no encontrado"
  exit 1
fi

USAGE_BYTES=$(dua i -s -b "$TARGET_DIR" | awk '{print $1}')
USAGE_GB=$((USAGE_BYTES / 1024 / 1024 / 1024))

if [ "$USAGE_GB" -ge "$THRESHOLD_GB" ]; then
  # 1. Limpieza segura: Solo contenedores muertos e imágenes huérfanas
  # Mantenemos los volúmenes intactos para no perder datos de DBs
  podman system prune -f >>"$LOG_FILE" 2>&1

  # 2. Limpieza de build cache (esto suele ser lo que más pesa en Data Eng)
  podman builder prune -f --filter until=24h >>"$LOG_FILE" 2>&1

  NEW_USAGE_BYTES=$(dua i -s -b "$TARGET_DIR" | awk '{print $1}')
  NEW_USAGE_GB=$((NEW_USAGE_BYTES / 1024 / 1024 / 1024))

  notify-send -u low "Podman Cleaned" "Uso reducido de ${USAGE_GB}GB a ${NEW_USAGE_GB}GB"
fi
