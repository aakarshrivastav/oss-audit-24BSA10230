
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

