
#!/bin/bash

# Name: Your Name
# Batch: SMIT DevOps Batch 2
# Task: 10 - Server Information Script

echo "===== SERVER INFORMATION ====="

echo ""
echo "Server Hostname:"
hostname

echo "--------------------------"

echo "Current Logged-in User:"
whoami

echo "--------------------------"

echo "Operating System:"
echo "Android / Termux"

echo "--------------------------"

echo "Current Date and Time:"
date

echo "--------------------------"

echo "Server Uptime:"
uptime

echo "--------------------------"

echo "IP Address:"

ip_address=$(getprop dhcp.wlan0.ipaddress)

if [ -z "$ip_address" ]; then
    ip_address=$(getprop dhcp.rmnet_data0.ipaddress)
fi

if [ -z "$ip_address" ]; then
    echo "IP Address Not Available"
else
    echo "$ip_address"
fi

echo "--------------------------"

echo "===== INFORMATION COMPLETE ====="

