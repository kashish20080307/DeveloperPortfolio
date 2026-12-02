#!/bin/bash
# Author: Kashish Sheoran

if [ -z "$1" ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

if [ ! -d "$1" ]; then
  echo "Error: Folder '$1' does not exist."
  exit 1
fi

mkdir -p "$HOME/DeveloperPortfolio_Backups"
TS=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE="$HOME/DeveloperPortfolio_Backups/backup_${TS}.tar.gz"
LOG="$HOME/DeveloperPortfolio_Backups/backup.log"

tar -czf "$ARCHIVE" -C "$(dirname "$1")" "$(basename "$1")"
if [ $? -eq 0 ]; then
  SIZE=$(du -h "$ARCHIVE" | cut -f1)
  echo "Success: $ARCHIVE ($SIZE)"
  echo "[$TS] SUCCESS: $ARCHIVE ($SIZE)" >> "$LOG"
else
  echo "Error: Backup failed."
  echo "[$TS] FAILED: $1" >> "$LOG"
  exit 1
fi
