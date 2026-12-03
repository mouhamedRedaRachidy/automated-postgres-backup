#!/bin/bash

# Configuration
BACKUP_DIR="backups"
LOG_FILE="logs/backup.log"
CONTAINER_NAME="backup_postgres"
DB_NAME="backup_lab"
DB_USER="admin"

# Date actuelle
DATE=$(date +"%Y-%m-%d_%H-%M-%S")

# Nom du backup
BACKUP_FILE="$BACKUP_DIR/backup-$DATE.sql"

echo "Starting PostgreSQL backup..."

# Vérifier PostgreSQL
if ! docker exec "$CONTAINER_NAME" pg_isready -U "$DB_USER" -d "$DB_NAME"; then
    echo "ERROR: PostgreSQL is not ready."
    exit 1
fi


# Créer le backup
if docker exec "$CONTAINER_NAME" pg_dump -U "$DB_USER" -d "$DB_NAME" > "$BACKUP_FILE"; then
    echo "Backup created: $BACKUP_FILE"
    echo "$(date): Backup successful - $BACKUP_FILE" >> "$LOG_FILE"
else
    echo "ERROR: Backup failed."
    rm -f "$BACKUP_FILE"
    echo "$(date): Backup failed" >> "$LOG_FILE"
    exit 1
fi