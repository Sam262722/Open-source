#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Mohammad Anas Sajid (24BCE10127)

echo "Answer the following questions:"
echo ""

read -p "1. Open-source tool you use: " TOOL
read -p "2. Meaning of freedom: " FREEDOM
read -p "3. Something you want to build: " BUILD

DATE=$(date '+%d %B %Y')
OUTPUT="manifesto_$(whoami).txt"

echo "On $DATE, I believe open source is about $FREEDOM." > $OUTPUT
echo "I regularly use $TOOL which shows the power of community." >> $OUTPUT
echo "In the future, I want to build $BUILD and share it freely." >> $OUTPUT

echo "Manifesto saved to $OUTPUT"
cat $OUTPUT