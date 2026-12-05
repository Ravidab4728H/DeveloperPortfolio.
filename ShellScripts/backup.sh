#!/bin/bash
# Author: Ravi Dabas

if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist"
    exit 1
fi

dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$dir"

time=$(date +%Y-%m-%d_%H-%M-%S)
file="backup_$time.tar.gz"

if tar -czf "$dir/$file" -C "$1" .; then
    echo "Backup successful: $file"
    du -h "$dir/$file"
    echo "$time - Success: $file" >> "$dir/backup.log"
else
    echo "$time - Backup failed" >> "$dir/backup.log"
    exit 1
fi
