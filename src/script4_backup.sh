
#!/bin/bash
# Script 4: Timestamped Backup

set -euo pipefail

SOURCE_DIR="$HOME/cse103_lab/LAB2"
BACKUP_DIR="$HOME/cse103_backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="$BACKUP_DIR/backup_$DATE.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

mkdir -p "$BACKUP_DIR"

echo "[$(date)] Starting backup of $SOURCE_DIR" | tee -a "$LOG_FILE"

if tar -czf "$BACKUP_FILE" -C "$SOURCE_DIR" .; then
    SIZE=$(du -sh "$BACKUP_FILE" | cut -f1)
    echo "[$(date)] SUCCESS: $BACKUP_FILE created (Size: $SIZE)" | tee -a "$LOG_FILE"
else
    echo "[$(date)] ERROR: Backup failed!" | tee -a "$LOG_FILE"
    exit 1
fi

ls -1t "$BACKUP_DIR"/backup_*.tar.gz 2>/dev/null |
    tail -n +4 |
    xargs -r rm -f

echo "[$(date)] Done. Log: $LOG_FILE" | tee -a "$LOG_FILE"
