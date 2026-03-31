
#!/bin/bash



# Master Setup Script

# This script creates 5 individual bash scripts and makes them executable.

# Created for: Aakarsh Srivastav



echo "Starting setup of 5 system scripts..."



# 1. System Identity Report

cat << 'INNER_EOF' > system_identity.sh

#!/bin/bash

# Script 1: System Identity Report

# Author: Aakarsh Srivastav



# -------- Student Details --------

NAME="Aakarsh Srivastav"

REG_NO="24BSA10230"

SOFTWARE="Git"



# -------- System Information --------

KERNEL=$(uname -r)

USER_NAME=Akarsh Shrivastav

HOME_DIR=$HOME

CURRENT_DATE=$(date)

UPTIME=$(uptime -p)



# Get OS Distribution

if [ -f /etc/os-release ]; then

    OS_NAME=$(grep '^PRETTY_NAME=' /etc/os-release | cut -d= -f2 | tr -d '"')

else

    OS_NAME="Unknown OS"

fi



# -------- Output --------

echo "========================================="

echo "        SYSTEM IDENTITY REPORT"

echo "========================================="

echo "Name            : $NAME"

echo "Registration No : $REG_NO"

echo "Software        : $SOFTWARE"

echo "-----------------------------------------"

echo "Operating System: $OS_NAME"

echo "Kernel Version  : $KERNEL"

echo "Current User    : $USER_NAME"

echo "Home Directory  : $HOME_DIR"

echo "System Uptime   : $UPTIME"

echo "Date & Time     : $CURRENT_DATE"

echo "========================================="

INNER_EOF



# 2. FOSS Package Inspector

cat << 'INNER_EOF' > package_inspector.sh

#!/bin/bash

# Script 2: FOSS Package Inspector

# Author: Aakarsh Srivastav



PACKAGE="git"



echo "=================================="

echo "    PACKAGE INSPECTION REPORT"

echo "=================================="

echo "Checking package: $PACKAGE"

echo ""



# Check installation

if command -v $PACKAGE &>/dev/null; then

    echo "Status : INSTALLED"

    echo ""

    echo "Version Information:"

    git --version

    echo ""

    echo "Binary Location:"

    which git

else

    echo "Status : NOT INSTALLED"

fi



# -------- Description --------

echo ""

echo "About Software:"

case $PACKAGE in

    git)

        echo "Git is a distributed version control system used to track changes in code and enable collaboration."

        ;;

    *)

        echo "No description available."

        ;;

esac

echo "=================================="

INNER_EOF



# 3. Disk and Permission Auditor

cat << 'INNER_EOF' > disk_auditor.sh

#!/bin/bash

# Script 3: Disk and Permission Auditor

# Author: Aakarsh Srivastav



DIRS=("/home" "/etc" "/var/log" "/tmp" "/usr/bin")



echo "========================================="

echo "      DIRECTORY AUDIT REPORT"

echo "========================================="



for DIR in "${DIRS[@]}"; do

    if [ -d "$DIR" ]; then

        PERMISSION=$(ls -ld "$DIR" | awk '{print $1}')

        OWNER=$(ls -ld "$DIR" | awk '{print $3}')

        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)



        echo "Directory : $DIR"

        echo "Permissions: $PERMISSION"

        echo "Owner     : $OWNER"

        echo "Size      : $SIZE"

        echo "-----------------------------------------"

    else

        echo "$DIR does not exist"

    fi

done



# -------- Git Binary Check --------

echo ""

echo "Checking Git Binary:"

if [ -f "/usr/bin/git" ]; then

    ls -l /usr/bin/git

else

    echo "Git binary not found"

fi

INNER_EOF



# 4. Log File Analyzer

cat << 'INNER_EOF' > log_analyzer.sh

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

INNER_EOF



# 5. Open Source Manifesto Generator

cat << 'INNER_EOF' > manifesto_generator.sh

#!/bin/bash

# Script 5: Open Source Manifesto Generator

# Author: Aakarsh Srivastav



echo "------ Open Source Manifesto Generator ------"

echo ""



# -------- User Input --------

read -p "Enter a tool you use daily: " TOOL

read -p "What does freedom mean to you? " FREEDOM

read -p "What would you like to build and share? " BUILD



# -------- Date --------

TODAY=$(date "+%d %B %Y")

USER=$(whoami)



# -------- Output File --------

FILE="manifesto_Aakarsh.txt"



# -------- Create Content --------

echo "On $TODAY, I reflect on open-source values." > "$FILE"

echo "I regularly use $TOOL in my daily work." >> "$FILE"

echo "For me, freedom means $FREEDOM." >> "$FILE"

echo "I believe in building $BUILD and sharing it openly." >> "$FILE"

echo "Open source helps people learn, grow, and collaborate." >> "$FILE"



# -------- Display --------

echo ""

echo "Manifesto saved in file: $FILE"

echo "----------------------------------"

cat "$FILE"

echo "----------------------------------"

INNER_EOF



# Make all generated scripts executable

chmod +x system_identity.sh package_inspector.sh disk_auditor.sh log_analyzer.sh manifesto_generator.sh



echo "All 5 scripts have been created and marked as executable."

