#!/bin/bash
# backup.sh - Backup your Documents folder (tar version)

SOURCE_DIR="$HOME/Documents"
BACKUP_DIR="$HOME/backup"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="$BACKUP_DIR/backup_$DATE"

mkdir -p "$BACKUP_DIR"
tar -czf "$BACKUP_FILE.tar.gz" "$SOURCE_DIR"

echo "✅ Backup created: $BACKUP_FILE.tar.gz"

