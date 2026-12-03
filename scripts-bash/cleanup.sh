#!/bin/bash

BACKUP_DIR="backups"
RETENTION_MINS=5

echo "Starting backup cleanup..."
echo "Files that will be deleted:"

find "$BACKUP_DIR" \
    -type f \
    -name "backup-*.sql" \
    -mmin +"$RETENTION_MINS" \
    -print

echo "Dry run completed. No files were deleted."