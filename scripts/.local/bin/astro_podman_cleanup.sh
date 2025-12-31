#!/usr/bin/env bash
set -e

echo "🔎 Searching for stopped Podman containers..."

STOPPED_CONTAINERS=$(podman ps -a --filter "status=exited" -q)

if [ -z "$STOPPED_CONTAINERS" ]; then
  echo "✅ No stopped containers found. Nothing to clean."
  exit 0
fi

echo "🧹 Removing stopped containers:"
podman ps -a --filter "status=exited"

echo
read -p "⚠️  Remove ALL stopped containers? (y/N): " confirm

if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
  echo "❌ Aborted."
  exit 1
fi

podman rm $STOPPED_CONTAINERS

echo "✅ Cleanup completed. You can now run:"
echo "   astro dev start"
