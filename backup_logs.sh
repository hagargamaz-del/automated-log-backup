#!/bin/bash

# Define source and destination
LOG_FILE="/var/log/syslog"
BACKUP_DIR="$HOME/log_backup"
DATE=$(date +%Y-%m-%d)

# Create backup directory if it doesn't exist
mkdir -p "$BACKUP_DIR"

# Check if the log file exists
if [ -f "$LOG_FILE" ]; then

    if cp "$LOG_FILE" "$BACKUP_DIR/syslog_$DATE.log"; then
        echo "[$DATE] Backup completed successfully."
    else
        echo "[$DATE] Backup failed."
        exit 1
    fi

else
    echo "[$DATE] Error: Log file does not exist."
    exit 1
fi
