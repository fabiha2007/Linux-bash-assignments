#!/bin/bash

# Task 15 - Mini DevOps Toolkit

server_health() {
    echo "===== SERVER HEALTH ====="
    hostname
    uptime
    echo "========================="
}

disk_usage() {
    echo "===== DISK USAGE ====="
    df -h /
    echo "======================"
}

create_backup() {
    echo "===== CREATE BACKUP ====="
    echo "DevOps Application Backup" > app.txt
    mkdir -p backup
    timestamp=$(date +"%Y-%m-%d_%H-%M-%S")

    if cp app.txt "backup/app_backup_$timestamp.txt"
    then
        echo "Backup Created Successfully!"
    else
        echo "Backup Failed!"
    fi
}

website_check() {
    echo "===== WEBSITE CHECK ====="
    read -p "Enter Website URL: " url
    status=$(curl -L -s -o /dev/null -w "%{http_code}" --max-time 15 "$url")

    echo "HTTP Status Code: $status"

    if [[ "$status" =~ ^2[0-9][0-9]$ ]]
    then
        echo "Website is UP"
    else
        echo "Website is DOWN or Unavailable"
    fi
}

while true
do
    echo ""
    echo "===== MINI DEVOPS TOOLKIT ====="
    echo "1. Check Server Health"
    echo "2. Check Disk Usage"
    echo "3. Create Backup"
    echo "4. Check Website"
    echo "5. Exit"

    read -p "Select an option (1-5): " choice

    case $choice in
        1) server_health ;;
        2) disk_usage ;;
        3) create_backup ;;
        4) website_check ;;
        5)
            echo "Exiting DevOps Toolkit. Goodbye!"
            break
            ;;
        *)
            echo "Invalid Selection! Please choose 1-5."
            ;;
    esac
done
