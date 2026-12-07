
#!/bin/bash

# Name: Your Name
# Batch: SMIT DevOps Batch 2
# Task: 4 - File and Directory Creator

echo "===== DEVOPS PROJECT SETUP ====="

mkdir -p devops-project/app
mkdir -p devops-project/logs
mkdir -p devops-project/backup

touch devops-project/app/index.html

echo "Welcome to My DevOps Application" > devops-project/app/index.html

echo "Project Created Successfully!"

echo "===== DIRECTORY STRUCTURE ====="

ls -R devops-project

