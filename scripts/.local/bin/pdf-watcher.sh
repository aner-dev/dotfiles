#!/bin/bash
# ~/scripts/pdf-watcher.sh
MONITOR_DIR="$HOME/images/pdf"
TARGET_DIR="$HOME/obsidian/pkm/200 - memoria yang/SILO - textos/anexos"

# Monitoreo simple con inotifywait
inotifywait -m -e close_write --format '%f' "$MONITOR_DIR" |
  while read filename; do
    if [[ "$filename" =~ \.pdf$ ]]; then
      echo "📄 Detectado: $filename"
      cp "$MONITOR_DIR/$filename" "$TARGET_DIR/" 2>/dev/null &&
        echo "✅ Copiado a Obsidian" ||
        echo "❌ Error al copiar"
    fi
  done
