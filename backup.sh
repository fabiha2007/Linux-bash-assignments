
#!/bin/bash

# Name: Your Name
# Batch: SMIT DevOps Batch 2
# Task: 7 - Automated File Backup

echo "===== AUTOMATED FILE BACKUP ====="

# Create sample application file
echo "Welcome to DevOps Application" > app.txt

# Create backup directory
mkdir -p backup

# Generate date and time
timestamp=$(date +"%Y-%m-%d_%H-%M-%S")

# Create backup
cp app.txt "backup/app_backup_$timestamp.txt"

# Check backup status
if [ $? -eq 0 ]; then
    echo "Backup Created Successfully!"
else
    echo "Backup Failed!"
fi


