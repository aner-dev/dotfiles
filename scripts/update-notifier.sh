#!/bin/bash

updates=$(checkupdates | wc -l)
if [ "$updates" -gt 0 ]; then
  notify-send "updates available" "Run: pacsyu"
fi
