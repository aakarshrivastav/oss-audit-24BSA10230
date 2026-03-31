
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

