#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Mohammad Anas Sajid (24BCE10127)

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "===== DIRECTORY AUDIT REPORT ====="

for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        PERMS=$(ls -ld $DIR | awk '{print $1, $3, $4}')
        SIZE=$(du -sh $DIR 2>/dev/null | cut -f1)
        echo "$DIR => Permissions: $PERMS | Size: $SIZE"
    else
        echo "$DIR does not exist"
    fi
done

# Check Python config directory
CONFIG_DIR="/etc/python3"

if [ -d "$CONFIG_DIR" ]; then
    echo "Python config found:"
    ls -ld $CONFIG_DIR
else
    echo "Python config directory not found"
fi