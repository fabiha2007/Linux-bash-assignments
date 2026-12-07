
#!/bin/bash

# Name: Your Name
# Batch: SMIT DevOps Batch 2
# Task: 8 - User Login Simulation

echo "===== USER LOGIN SYSTEM ====="

# Demo credentials
correct_username="admin"
correct_password="12345"

# Take user input
read -p "Enter Username: " username
read -s -p "Enter Password: " password
echo

# Check login details
if [ "$username" = "$correct_username" ] && [ "$password" = "$correct_password" ]
then
    echo "Login Successful"
else
    echo "Access Denied"
fi

