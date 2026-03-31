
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

