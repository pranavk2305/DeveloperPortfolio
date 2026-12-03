#!/bin/bash

# Author: Pranav Kumar
# Roll Number: 2601730360
# Purpose: Create a compressed backup of a folder

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"

# Check whether an argument was provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

# Check whether the source folder exists
if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Generate timestamp and archive filename
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
FILENAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE="$BACKUP_DIR/$FILENAME"

# Create compressed archive
if tar -czf "$ARCHIVE" -C "$(dirname "$1")" "$(basename "$1")"; then
    SIZE=$(du -h "$ARCHIVE" | awk '{print $1}')

    echo "Backup created successfully!"
    echo "Filename: $FILENAME"
    echo "Size: $SIZE"

    echo "$TIMESTAMP - SUCCESS - $FILENAME - $SIZE" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup creation failed."
    echo "$TIMESTAMP - FAILED - $FILENAME" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
