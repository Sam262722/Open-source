#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Mohammad Anas Sajid (24BCE10127)

PACKAGE="python3"

if dpkg -l | grep -q "$PACKAGE"; then
    echo "$PACKAGE is installed."
    dpkg -l | grep "$PACKAGE"
else
    echo "$PACKAGE is NOT installed."
fi

case $PACKAGE in
    python3) echo "Python: A powerful open-source programming language" ;;
    git) echo "Git: Distributed version control system" ;;
    firefox) echo "Firefox: Open-source web browser" ;;
    vlc) echo "VLC: Media player that supports all formats" ;;
    *) echo "Unknown package" ;;
esac