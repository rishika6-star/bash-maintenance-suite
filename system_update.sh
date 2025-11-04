#!/bin/bash
# system_update.sh - Cleanup and System Maintenance Log

LOG_FILE="$HOME/maintenance.log"
TEMP_DIR="/tmp"

echo "🧹 Cleaning temporary files..."
rm -rf ${TEMP_DIR:?}/*

echo "💾 Disk usage after cleanup:" | tee -a "$LOG_FILE"
df -h | tee -a "$LOG_FILE"

echo "🕒 Maintenance completed on $(date)" | tee -a "$LOG_FILE"
echo "------------------------------------------" | tee -a "$LOG_FILE"

echo "✅ Cleanup done! Log saved to $LOG_FILE"
