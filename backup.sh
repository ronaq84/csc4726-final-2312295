
#!/bin/bash

# check whether team name is provided
if [ -z "$1" ]; then
    echo "Usage: sudo ./backup.sh team"
    exit 1
fi

TEAM="$1"
SOURCE="/srv/$TEAM"
BACKUP_DIR="/srv/backups"
DATE=$(date +%Y-%m-%d)
BACKUP_FILE="$BACKUP_DIR/${TEAM}_${DATE}.tar.gz"

# check whether the team folder exists
if [ ! -d "$SOURCE" ]; then
    echo "$SOURCE does not exist"
    exit 1
fi

# create compressed backup
tar -czf "$BACKUP_FILE" "$SOURCE"

# display backup location
if [ $? -eq 0 ]; then
    echo "backup saved to: $BACKUP_FILE"
else
    echo "backup failed"
    exit 1
fi
