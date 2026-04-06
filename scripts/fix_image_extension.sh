#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: $0 <directory>"
    exit 1
fi

DIR="$1"

if [ ! -d "$DIR" ]; then
    echo "Directory not found: $DIR"
    exit 1
fi

# Skip loop if no files
shopt -s nullglob

counter=1

for file in "$DIR"/*; do
    # Check if it's a regular file
    if [ -f "$file" ]; then
        filename=$(basename "$file")

        # Only files with no extension
        if [[ "$filename" != *.* || "$filename" == .* ]]; then
            newfile="$DIR/wallpaper_$counter.jpeg"

            # Avoid overwriting existing files
            while [ -e "$newfile" ]; do
                ((counter++))
                newfile="$DIR/wallpaper_$counter.jpeg"
            done

            mv -n "$file" "$newfile"
            echo "Renamed: $file -> $newfile"
        fi
    fi
done
