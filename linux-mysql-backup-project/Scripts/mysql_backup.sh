#!/bin/bash
# Backup script for companyDB

BACKUP_DIR="/root/Linux_Lab/mysql_backups"
DATE=$(date +%F_%H-%M-%S)
DB_NAME="companyDB"

# Ensure backup directory exists
mkdir -p "$BACKUP_DIR"

# Backup command
mysqldump -u root -pSjyoti@123 $DB_NAME > "$BACKUP_DIR/${DB_NAME}_$DATE.sql"

# Check if backup succeeded
if [ $? -eq 0 ]; then
  echo "Backup successful: $BACKUP_DIR/${DB_NAME}_$DATE.sql"
else
  echo "Backup failed!" >&2
fi

