#!/bin/bash
LOG_DIR="/var/log/myapp"
ARCHIVE_DIR="/var/log/myapp/archive"
DATE=$(date +%Y-%m-%d)

mkdir -p $ARCHIVE_DIR
find $LOG_DIR -name "*.log" -mtime +7 -exec gzip {} \; -exec mv {}.gz $ARCHIVE_DIR/ \;

echo "Old logs archived successfully on $DATE" >> /var/log/rotation.log
