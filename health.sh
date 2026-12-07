
#!/bin/bash

# Name: Your Name
# Batch: SMIT DevOps Batch 2
# Task: 11 - Server Health Monitoring

echo "===== SERVER HEALTH MONITORING ====="

echo ""
echo "Hostname:"
hostname

echo ""
echo "Disk Usage:"
df -h

echo ""
echo "Memory Usage:"
free -h

echo ""
echo "System Uptime:"
uptime

echo ""
echo "Top 5 CPU Consuming Processes:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6

echo ""
echo "===== REPORT SAVING ====="

{
    echo "===== SERVER HEALTH REPORT ====="

    echo ""
    echo "Hostname:"
    hostname

    echo ""
    echo "Disk Usage:"
    df -h

    echo ""
    echo "Memory Usage:"
    free -h

    echo ""
    echo "System Uptime:"
    uptime

    echo ""
    echo "Top 5 CPU Consuming Processes:"
    ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6

} > health-report.txt

echo "Health Report Saved Successfully!"
echo "Report File: health-report.txt"

