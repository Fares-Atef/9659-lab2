#!/bin/bash

DIR=$1
MALICIOUS_DIR=$2

while true; do
    # Check if the folder is empty
    if [ -z "$(ls -A "$MALICIOUS_DIR" 2>/dev/null)" ]; then
        echo "No malicious files to review."
        break
    fi

    echo "Files in quarantine:"
    FILES=("$MALICIOUS_DIR"/*)
    COUNT=1
    
    for FILE in "${FILES[@]}"; do
        echo "$COUNT) $(basename "$FILE")"
        COUNT=$((COUNT + 1))
    done

    echo " "
    read -p "Pick a file by number (or 0 to exit): " NUM
    
    if [ "$NUM" -eq 0 ]; then
        break
    fi

    INDEX=$((NUM - 1))
    SELECTED_FILE="${FILES[$INDEX]}"
    FILENAME=$(basename "$SELECTED_FILE")

    echo " "
    echo "Options for $FILENAME:"
    echo "Input 1: Restore this file back into $DIR"
    echo "Input 2: Permanently delete this file from $MALICIOUS_DIR"
    echo "Input 3: Leave this file as-is and go back to the list"
    read -p "Type 1, 2, or 3: " OPTION

    if [ "$OPTION" -eq 1 ]; then
        mv "$SELECTED_FILE" "$DIR/"
        echo "Restored $FILENAME to $DIR."
    elif [ "$OPTION" -eq 2 ]; then
        rm "$SELECTED_FILE"
        echo "$FILENAME permanently deleted."
    elif [ "$OPTION" -eq 3 ]; then
        continue
    fi
    echo " "
done