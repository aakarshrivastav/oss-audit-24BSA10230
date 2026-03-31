
#!/bin/bash

# Script 4: Log File Analyzer

# Author: Aakarsh Srivastav



LOGFILE=$1

KEYWORD=${2:-"error"}

COUNT=0



# -------- Validation --------

if [ -z "$LOGFILE" ]; then

    echo "Usage: $0 <logfile> [keyword]"

    exit 1

fi



if [ ! -f "$LOGFILE" ]; then

    echo "Error: File does not exist."

    exit 1

fi



if [ ! -s "$LOGFILE" ]; then

    echo "File is empty."

    exit 1

fi



# -------- Processing --------

while IFS= read -r LINE

do

    if echo "$LINE" | grep -iq "$KEYWORD"; then

        COUNT=$((COUNT + 1))

    fi

done < "$LOGFILE"



# -------- Output --------

echo "=================================="

echo "Log Analysis Report"

echo "=================================="

echo "File     : $LOGFILE"

echo "Keyword  : $KEYWORD"

echo "Matches  : $COUNT"



echo ""

echo "Last 5 Matching Entries:"

grep -i "$KEYWORD" "$LOGFILE" | tail -n 5

echo "=================================="

