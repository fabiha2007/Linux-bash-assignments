
#!/bin/bash

# Name: Your Name
# Batch: SMIT DevOps Batch 2
# Task: 12 - Disk Usage Alert

echo "===== DISK USAGE ALERT ====="

# Check root filesystem disk usage
usage=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')

echo "Current Disk Usage: $usage%"

# Check disk usage percentage
if [ "$usage" -gt 80 ]
then
    echo "WARNING: Disk Usage High"
else
    echo "Disk Usage Normal"
fi

echo "===== CHECK COMPLETE ====="

