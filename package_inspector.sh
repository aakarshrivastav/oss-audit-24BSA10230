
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

