#!/bin/bash

BACKUP_DIR="backups"
RETENTION_TIME=7

echo "Starting backup cleanup..."
echo "Files that will be deleted:"

find "$BACKUP_DIR" \
    -type f \
    -name "backup-*.sql" \
    -mtime +"$RETENTION_TIME" \
    -print

echo "Dry run completed. No files were deleted."