
#!/bin/bash

# Name: Your Name
# Batch: SMIT DevOps Batch 2
# Task: 6 - File Existence Checker

echo "===== FILE EXISTENCE CHECKER ====="

read -p "Enter file name or path: " filename

if [ -f "$filename" ]
then
    echo "File Found"
else
    echo "File Not Found"
fi

