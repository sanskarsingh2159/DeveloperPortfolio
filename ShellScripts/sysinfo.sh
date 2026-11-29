
#!/bin/bash

# Author: Sanskar Singh
# Roll Number: 2601730352
# Script: System Information Report

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="

echo "Name: Sanskar Singh"
echo "Roll Number: 2601730352"
echo "Date: $28 NOVEMBER 2026"

echo ""
echo "---------- CPU INFORMATION ----------"

echo "CPU Model:"
lscpu | grep "Model name" | head -1

echo "Number of CPU cores:"
nproc

echo ""
echo "---------- MEMORY INFORMATION ----------"

free -h | awk 'NR==2 {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo ""
echo "---------- TOP 3 PROCESSES BY CPU ----------"

ps aux --sort=-%cpu | head -4

echo ""
echo "=========================================="
echo "Report generated successfully."
echo "=========================================="
