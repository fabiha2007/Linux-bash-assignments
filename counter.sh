
#!/bin/bash

# Name: Your Name
# Batch: SMIT DevOps Batch 2
# Task: 9 - Number Counter

echo "===== NUMBER COUNTER ====="

for i in {1..20}
do
    if [ $((i % 2)) -eq 0 ]
    then
        echo "$i - Even"
    else
        echo "$i - Odd"
    fi
done



