#!/bin/bash
# Creates timestamped tar.gz backup of site/ and keeps only last 3 backups

SRC_DIR="$HOME/portfolio-project/site"
BACKUP_DIR="$HOME/backups"
LOG_FILE="$HOME/portfolio-project/backup.log"
TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
ARCHIVE="$BACKUP_DIR/site_backup_$TIMESTAMP.tar.gz"

mkdir -p "$BACKUP_DIR"

if [ ! -d "$SRC_DIR" ]; then
    echo "$TIMESTAMP - Error: Source folder missing" | tee -a "$LOG_FILE" >&2
    exit 1
fi

if tar -czf "$ARCHIVE" -C "$HOME/portfolio-project" site; then
    echo "$TIMESTAMP - Backup created: $ARCHIVE" | tee -a "$LOG_FILE"
    ls -1t "$BACKUP_DIR"/site_backup_*.tar.gz | tail -n +4 | xargs -r rm --
    exit 0
else
    echo "$TIMESTAMP - Error: Backup failed" | tee -a "$LOG_FILE" >&2
    exit 1
fi
