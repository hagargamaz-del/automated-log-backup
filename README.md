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

### Step 2: Configure