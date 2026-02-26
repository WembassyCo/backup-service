#!/bin/bash
# Database backup script
DB_NAME=${DB_NAME:-mydb}
BACKUP_DIR=${BACKUP_DIR:-/backups}
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="$BACKUP_DIR/${DB_NAME}_${TIMESTAMP}.sql.gz"

# Create backup
pg_dump $DB_NAME | gzip > $BACKUP_FILE

# Upload to S3 if configured
if [ -n "$S3_BUCKET" ]; then
    aws s3 cp $BACKUP_FILE s3://$S3_BUCKET/backups/
fi

# Clean old backups (keep 7 days)
find $BACKUP_DIR -name "${DB_NAME}_*.sql.gz" -mtime +7 -delete

echo "Backup completed: $BACKUP_FILE"