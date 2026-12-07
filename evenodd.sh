
#!/bin/bash

# Name: Your Name
# Batch: SMIT DevOps Batch 2
# Task: 5 - Even or Odd Number Checker

echo "===== EVEN OR ODD CHECKER ====="

read -p "Enter a number: " num

if [ $((num % 2)) -eq 0 ]
then
    echo "$num is Even"
else
    echo "$num is Odd"
fi

