
#!/bin/bash

# Name: Your Name
# Batch: SMIT DevOps Batch 2
# Task: 14 - Website Availability Checker

echo "===== WEBSITE AVAILABILITY CHECKER ====="

read -p "Enter Website URL: " url

# Check website HTTP status
status=$(curl -L -s -o /dev/null -w "%{http_code}" --max-time 15 "$url")

echo ""
echo "HTTP Status Code: $status"

# Check website status
if [ "$status" -ge 200 ] && [ "$status" -lt 300 ]
then
    echo "Website is UP"
else
    echo "Website is DOWN or Unavailable"
fi

echo ""
echo "===== CHECK COMPLETE ====="

