#!/bin/bash

# Author: Prince Tiwari
# Purpose: Generate a system information report

echo "========================================"
echo "System Information Report"
echo "Name: Prince Tiwari"
echo "Roll Number: 2601730380"
echo "Date: $(date)"
echo "========================================"

echo
echo "CPU Information:"
lscpu | awk -F: '
/Model name/ {print "CPU Model:" $2}
/^CPU\(s\)/ {print "Number of CPU Cores:" $2; exit}
'

echo
echo "Memory Information:"
free -h | awk '
/^Mem:/ {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo
echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo
echo "Report generated successfully."
