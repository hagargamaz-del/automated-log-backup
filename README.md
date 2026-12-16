# Automated Log Backup

## Project Overview

A Bash-based automation project designed to simplify log file backups in a Linux environment. The project reduces manual intervention and supports regular log backups to improve data availability and system maintenance.

## Objectives

- Automate log file backups.
- Reduce repetitive system administration tasks.
- Organize backup files for easier retrieval.
- Practice Linux administration and Bash scripting.
- Support scheduled execution using Cron.

## Technologies Used

- Bash Scripting
- Linux (Ubuntu)
- Windows Subsystem for Linux (WSL)
- Cron
- Git and GitHub

## Getting Started

Clone the repository:

```bash
git clone https://github.com/hagargamaz-del/automated-log-backup.git
cd automated-log-backup
```

## Script Configuration

Review the `backup_logs.sh` script and configure the source log file and destination directory according to your environment.

```bash
LOG_FILE="/var/log/syslog"
BACKUP_DIR="$HOME/log_backup"
```

Grant execution permission:

```bash
chmod +x backup_logs.sh
```

Run the script manually to verify that it works correctly:

```bash
./backup_logs.sh
```

## Automating Backups Using Cron

To automate the backup process, a Cron job is configured to execute the Bash script every seven days.

### Step 1: Start the Cron Service

```bash
sudo service cron start
```

Verify that the service is running:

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

This schedules the script to execute automatically every Sunday at midnight.

### Cron Expression Breakdown

| Field | Value | Description |
|---|---|---|
| Minute | 0 | Start of the hour |
| Hour | 0 | Midnight |
| Day of Month | * | Any day |
| Month | * | Any month |
| Day of Week | 0 | Sunday |

### Step 3: Verify the Scheduled Job

Display the configured Cron jobs:

```bash
crontab -l
```

### Step 4: Verify Backup Files

```bash
ls -lh ~/log_backup
```

Expected backup directory structure:

```text
log_backup/
├── syslog_2026-12-20.log
├── syslog_2026-12-27.log
└── syslog_2027-01-03.log
```

Each backup contains a dated copy of the source log file without modifying or deleting the original content.

**Note:** The script path should be adjusted according to the local environment. When using WSL, the distribution and Cron service must be running at the scheduled execution time.

## Key Learning Outcomes

- Linux file and directory management.
- Bash scripting and task automation.
- Backup and recovery fundamentals.
- Job scheduling using Cron.
- File validation and basic error handling.
- Version control using Git and GitHub.

## Future Improvements

- Automatic backup compression.
- Backup retention policies.
- Advanced error handling and execution logging.
- Backup integrity verification.
- Incremental log backups.
- Notifications when backup operations fail.

## Author

Hagar Gamaz

Developed as part of my hands-on DataOps learning journey.