#!/bin/bash
# Name : Taruna Tewatia
# Roll no. : 2501730115
# Script 2 name : backup_directory.sh
# Date : 15 Nov 2025
# Purpose : To backup a specified directory to a backup folder

set -euo pipefail
SOURCE_DIR="/home/taruna-tewatia/Documents"
BACKUP_DIR="/home/taruna-tewatia/Backups"
TIMESTAMP=$(date + "%Y"-%m-%d_%H-%M-%S)
DEST_DIR="$BACKUP_DIR/backup_$TIMESTAMP"
LOGFILE="/home/taruna-tewatia/scripts/backup.log"

#logging
exec >> "$LOGFILE" 2>&1
echo Starting Backup : $(date)

if[ ! -d "$SOURCE_DIR" ]: then
        echo "Error: source directory '$SOURCE_DIR' not found" >&2
        exit 1
fi

mkdir -p "$BACKUP_DIR"
# Use rsync for rebust copying
rsync -a --delete "$SOURCE_DIR/" "$DEST_DIR/"
echo "Backup completed successfully!"
echo "Backup stored in : $DEST_DIR"
