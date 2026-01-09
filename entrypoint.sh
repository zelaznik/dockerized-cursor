#!/bin/bash
set -e

# Create config.json with valid empty JSON if it doesn't exist
if [ ! -f /home/ubuntu/.cursor/config.json ]; then
    echo '{}' > /home/ubuntu/.cursor/config.json
fi

# Ensure .cursor.json is a symlink to the persisted volume location
# Remove it if it exists but is not a symlink
if [ -e /home/ubuntu/.cursor.json ] && [ ! -L /home/ubuntu/.cursor.json ]; then
    # If it's a regular file, merge its contents with config.json before removing
    if [ -f /home/ubuntu/.cursor.json ] && [ -f /home/ubuntu/.cursor/config.json ]; then
        # Backup the non-persisted file and use it if config.json is empty/minimal
        if [ "$(stat -c%s /home/ubuntu/.cursor/config.json)" -lt "$(stat -c%s /home/ubuntu/.cursor.json)" ]; then
            mv /home/ubuntu/.cursor.json /home/ubuntu/.cursor/config.json
        else
            rm /home/ubuntu/.cursor.json
        fi
    else
        rm -f /home/ubuntu/.cursor.json
    fi
fi

# Create symlink if it doesn't exist
if [ ! -e /home/ubuntu/.cursor.json ]; then
    ln -s /home/ubuntu/.cursor/config.json /home/ubuntu/.cursor.json
fi

exec "$@"
