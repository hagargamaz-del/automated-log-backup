#!/bin/bash

# Define source and destination
LOG_FILE="/var/log/syslog"
BACKUP_DIR="$HOME/log_backup"
DATE=$(date +%Y-%m-%d)
BACKUP_FILE="$BACKUP_DIR/syslog_$DATE.log.gz"

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Check if the log file exists
if [ -f "$LOG_FILE" ]; then

    # Compress and save the log file
    if gzip -c "$LOG_FILE" > "$BACKUP_FILE"; then
        echo "[$DATE] Compressed backup completed successfully."
    else
        rm -f "$BACKUP_FILE"
        echo "[$DATE] Backup failed."
        exit 1
    fi

else
    echo "[$DATE] Error: Log file does not exist."
    exit 1
fi