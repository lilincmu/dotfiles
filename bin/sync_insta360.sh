#!/bin/bash

# Configuration
SOURCE_DIR="/Volumes/Untitled/DCIM/Camera01"
DEST_BASE="/Volumes/Archive/Insta360"

# Check if source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory does not exist: $SOURCE_DIR"
    exit 1
fi

# Check if destination base directory exists
if [ ! -d "$DEST_BASE" ]; then
    echo "Error: Destination base directory does not exist: $DEST_BASE"
    exit 1
fi

# Change to source directory
cd "$SOURCE_DIR" || exit 1

# Process each file
for file in *; do
    # Skip if not a file
    [ -f "$file" ] || continue
    
    # Extract date from filename (format: XXX_YYYYMMDD_HHMMSS_NNN.ext)
    # This regex captures the date portion (8 digits after first underscore)
    if [[ $file =~ _([0-9]{8})_ ]]; then
        date="${BASH_REMATCH[1]}"
        dest_dir="$DEST_BASE/$date"
        
        # Create destination directory if it doesn't exist
        if [ ! -d "$dest_dir" ]; then
            echo "Creating directory: $dest_dir"
            mkdir -p "$dest_dir"
        fi
        
        # Rsync the file to the date-specific folder
        echo "Syncing $file to $dest_dir/"
        rsync -av --ignore-existing "$file" "$dest_dir/"
    else
        echo "Warning: Could not parse date from filename: $file"
    fi
done

echo "Sync complete!"