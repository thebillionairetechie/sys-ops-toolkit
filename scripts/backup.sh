#!/bin/bash
# Task D: Backup Automation Script
set -euo pipefail

# Ensure infrastructure exists
mkdir -p ../backups
mkdir -p ../logs
LOG_FILE="../logs/backup.log"

# Step 1: Validate that an argument was passed
if [ $# -ne 1 ]; then
        echo "Error: Please provide a target directory."
        echo "Usage: $0 /path/to/directory"
        exit 1
fi

TARGET_DIR="$1"

# Step 2: Validate that the directory actually exists
if [ ! -d "$TARGET_DIR" ]; then
        echo "Error: Directory '$TARGET_DIR' does not exist." | tee -a "$LOG_FILE"
        exit 1
fi

# Step 3: Create a precise timestamped backup name
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
DESTINATION="../backups/backup_${TIMESTAMP}.tar.gz"

# Step 4: Execute the compression
echo "$(date): Starting backup of '$TARGET_DIR'..." | tee -a "$LOG_FILE"

tar -czf "$DESTINATION" "$TARGET_DIR"

echo "$(date): Backup successfully created at '$DESTINATION'" | tee -a "$LOG_FILE"

# Step 5: Storage Retention Guardrail (Keep only the last 5 files)
echo "$(date): Running backup retention cleanup check..." | tee -a "$LOG_FILE"

# List matching backups ordered by time (newest first), grab line 6 onwards, and remove them
ls -1dt ../backups/backup_*.tar.gz 2>/dev/null | tail -n +6 | while read -r old_backup; do
        rm -f "$old_backup"
        echo "$(date): Cleaned up old backup file: $old_backup" | tee -a "$LOG_FILE"
done

echo "$(date): Backup operations complete." | tee -a "$LOG_FILE"
