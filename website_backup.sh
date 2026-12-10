echo "=============="
echo "Website Backup"
echo "=============="

source = "/var/www/html"
backup = "/home/ubuntu/backup"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

BACKUP_FILE="$BACKUP_DIR/website_backup_$TIMESTAMP.tar.gz"

echo "Starting website backup..."

if tar -czf "$BACKUP_FILE" -C "$SOURCE" .
then
    echo "Backup created successfully!"
    echo "Backup file: $BACKUP_FILE"
else
    echo "Backup failed!"
fi

echo "================"
echo "Backup Completed"
echo "================"

