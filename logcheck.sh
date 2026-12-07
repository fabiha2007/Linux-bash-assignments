
#!/bin/bash

# Name: Your Name
# Batch: SMIT DevOps Batch 2
# Task: 13 - Application Log Analyzer

echo "===== APPLICATION LOG ANALYZER ====="

# Create sample log file
cat > application.log << EOF
INFO: Application Started
WARNING: High Memory Usage
ERROR: Database Connection Failed
INFO: User Logged In
ERROR: File Not Found
WARNING: Server Response Slow
ERROR: Application Timeout
EOF

echo ""
echo "All ERROR Messages:"

grep "ERROR" application.log

# Count total errors
error_count=$(grep -c "ERROR" application.log)

echo ""
echo "Total ERROR Messages: $error_count"

# Check errors
if [ "$error_count" -gt 0 ]
then
    echo "Attention Required"
else
    echo "No Errors Found"
fi

echo ""
echo "===== ANALYSIS COMPLETE ====="

