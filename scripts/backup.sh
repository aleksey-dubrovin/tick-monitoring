#!/bin/bash
BACKUP_DIR="./backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="$BACKUP_DIR/influxdb_backup_$TIMESTAMP"

mkdir -p $BACKUP_DIR

echo "Creating backup: $BACKUP_FILE"
docker exec influxdb influxd backup -database telegraf $BACKUP_FILE

echo "Backup completed: $BACKUP_FILE"
EOF

cat > scripts/restore.sh << 'EOF'
#!/bin/bash
BACKUP_FILE=$1

if [ -z "$BACKUP_FILE" ]; then
    echo "Usage: ./scripts/restore.sh <backup_file>"
    exit 1
fi

echo "Restoring from: $BACKUP_FILE"
docker cp $BACKUP_FILE influxdb:/backup
docker exec influxdb influxd restore -database telegraf /backup

echo "Restore completed"