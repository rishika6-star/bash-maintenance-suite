#!/bin/bash
# log_monitor.sh - Simple log monitoring tool

LOG_FILE="$HOME/maintenance.log"

if [[ ! -f "$LOG_FILE" ]]; then
    echo "❌ Log file not found: $LOG_FILE"
    exit 1
fi

echo "🔍 Checking log file for warnings or errors..."

if grep -i -E "error|fail|denied" "$LOG_FILE"; then
    echo "⚠️  Issues found in log file! Please review above."
else
    echo "✅ No issues found in the maintenance log."
fi
