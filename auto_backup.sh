#!/bin/bash
DATE=$(date +%Y-%m-%d)
BACKUP_DIR="backup_$DATE"
echo "Creating backup in $BACKUP_DIR..."
mkdir -p $BACKUP_DIR
cp *.sh $BACKUP_DIR/
tar -czf $BACKUP_DIR.tar.gz $BACKUP_DIR
echo "Backup complete: $BACKUP_DIR.tar.gz"
ls -lh $BACKUP_DIR.tar.gz
