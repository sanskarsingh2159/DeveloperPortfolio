
#!/bin/bash

# Author: Sanskar Singh
# Roll Number: 2601730352
# Script: Folder Backup Automation

# Check whether an argument was provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

# Check whether the folder exists
if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

# Get the full path of the source folder
SOURCE_FOLDER=$(cd "$1" && pwd)

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate current timestamp
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Create backup filename
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

# Get source folder name and parent directory
FOLDER_NAME=$(basename "$SOURCE_FOLDER")
PARENT_DIR=$(dirname "$SOURCE_FOLDER")

# Create compressed backup
if tar -czf "$BACKUP_FILE" -C "$PARENT_DIR" "$FOLDER_NAME"; then

    # Calculate backup size
    SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')

    # Display success message
    echo "Backup created successfully!"
    echo "Backup file: $BACKUP_FILE"
    echo "Backup size: $SIZE"

    # Save result in log file
    echo "$TIMESTAMP - SUCCESS - $BACKUP_FILE - $SIZE" >> "$BACKUP_DIR/backup.log"

else
    echo "Error: Backup creation failed."

    echo "$TIMESTAMP - FAILED - $SOURCE_FOLDER" >> "$BACKUP_DIR/backup.log"

    exit 1
fi
