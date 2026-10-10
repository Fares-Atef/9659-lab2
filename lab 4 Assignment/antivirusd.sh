
DIR=$1
MALICIOUS_DIR=$2
INTERVAL=$3

scan_dir() {
    for FILE in "$DIR"/*; do
        if [ -f "$FILE" ]; then
            FILENAME=$(basename "$FILE")
            
            if echo "$FILENAME" | grep -qE "\.exe$|\.bat$|\.vbs$|\.scr$|\.ps1$" || \
               grep -qiE "virus|trojan|malware|worm|ransomware" "$FILE"; then
                
                echo "$FILENAME is malicious and it is DELETED"
                cp "$FILE" "$MALICIOUS_DIR/"
                rm "$FILE"
            fi
        fi
    done
}

if [ ! -f "directory-info.last" ]; then
    scan_dir
    ls -l "$DIR" > directory-info.last
fi

while true; do
    sleep "$INTERVAL"
    
    ls -l "$DIR" > directory-info.new
    
    # Compare the old state with the new state
    if ! cmp -s directory-info.last directory-info.new; then
        scan_dir
        cp directory-info.new directory-info.last
    fi
done