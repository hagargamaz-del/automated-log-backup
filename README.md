# Automated Log Backup

## Project Overview

A Bash-based automation project designed to simplify log file backups in a Linux environment. The project automates weekly log backups and compression to reduce manual intervention, optimize storage usage, and improve system maintenance.

## Objectives

- Automate weekly log file backups.
- Reduce repetitive system administration tasks.
- Optimize storage usage through automatic compression.
- Organize backup files for easier retrieval.
- Practice Linux administration and Bash scripting.
- Support scheduled execution using Cron.

## Technologies Used

- Bash Scripting
- Linux (Ubuntu)
- Windows Subsystem for Linux (WSL)
- Cron
- Gzip
- Git and GitHub

## Implemented Features

- Automated weekly log backups.
- Automatic backup directory creation.
- Date-based backup filenames.
- Automatic file compression using Gzip.
- Source file existence validation.
- Basic error handling.
- Automatic removal of incomplete compressed backups.
- Preservation of original log files.

## Getting Started

Clone the repository:

```bash
git clone https://github.com/hagargamaz-del/automated-log-backup.git
cd automated-log-backup
```

## Script Configuration

Configure the source log file and destination directory according to your environment.

```bash
LOG_FILE="/var/log/syslog"
BACKUP_DIR="$HOME/log_backup"
```

Grant execution permission:

```bash
chmod +x backup_logs.sh
```

Run the script manually:

```bash
./backup_logs.sh
```

Verify the generated backup:

```bash
ls -lh ~/log_backup
```

## Automatic Backup Compression

The script uses Gzip to compress log files directly into the backup directory without modifying or deleting the original log file.

```bash
gzip -c "$LOG_FILE" > "$BACKUP_FILE"
```

### Compression Benefits

- Reduced disk space consumption.
- Efficient long-term backup storage.
- Preservation of original log content.
- Easier backup transfer and archiving.

### Managing Compressed Backups

Navigate to the backup directory:

```bash
cd ~/log_backup
```

Read a compressed backup without decompressing it:

```bash
zcat syslog_2026-12-16.log.gz
```

Check the compression ratio:

```bash
gzip -l syslog_2026-12-16.log.gz
```

Verify compressed file integrity:

```bash
gzip -t syslog_2026-12-16.log.gz
```

Decompress the file while preserving the compressed backup:

```bash
gunzip -k syslog_2026-12-16.log.gz
```

## Automating Backups Using Cron

Cron is used to schedule the backup script to execute automatically every seven days.

### Step 1: Start the Cron Service

```bash
sudo service cron start
```

Verify the service status:

```bash
sudo service cron status
```

### Step 2: Configure the Cron Job

Open the Crontab editor:

```bash
crontab -e
```

Add the following Cron expression:

```cron
0 0 * * 0 /bin/bash /home/hagar_tawfik/projects/backup-logs/backup_logs.sh
```

The script is scheduled to execute every Sunday at midnight.

### Cron Expression Breakdown

| Field | Value | Description |
|---|---|---|
| Minute | 0 | Start of the hour |
| Hour | 0 | Midnight |
| Day of Month | * | Any day |
| Month | * | Any month |
| Day of Week | 0 | Sunday |

### Step 3: Verify the Scheduled Job

```bash
crontab -l
```

**Note:** Adjust the script path according to your local environment. When using WSL, the distribution and Cron service must be running at the scheduled execution time.

## Backup Workflow

1. Execute the script manually or through Cron.
2. Initialize source and destination variables.
3. Create the backup directory if it does not exist.
4. Validate the source log file.
5. Generate a date-based backup filename.
6. Compress the log file into the backup directory.
7. Report success or failure.
8. Remove incomplete backups if compression fails.

## Expected Backup Directory Structure

```text
log_backup/
├── syslog_2026-12-20.log.gz
├── syslog_2026-12-27.log.gz
└── syslog_2027-01-03.log.gz
```

Each compressed backup contains a snapshot of the current source log file. The original log remains unchanged.

Running the script multiple times on the same day overwrites that day's backup.

## Key Learning Outcomes

- Linux file and directory management.
- Bash scripting and task automation.
- Conditional statements and file validation.
- Backup and recovery fundamentals.
- File compression and decompression.
- Storage optimization.
- Basic error handling.
- Job scheduling using Cron.
- Version control using Git and GitHub.

## Future Improvements

- Automated backup retention policies.
- Execution logging and monitoring.
- Automated backup integrity verification.
- Incremental log backups.
- Support for multiple log files.
- Notifications when backup operations fail.

## Author

Hagar Gamaz

Developed as part of my hands-on DataOps learning journey.