#!/bin/bash

# Author: Pranav Kumar
# Roll Number: 2601730360
# Purpose: Generate a system information report

echo "========================================"
echo "       SYSTEM INFORMATION REPORT"
echo "========================================"

echo "Name: Pranav Kumar"
echo "Roll Number: 2601730360"
echo "Date: $(date)"
echo

echo "---------- CPU INFORMATION ----------"

echo "CPU Model:"
lscpu | awk -F: '/Model name/ {print $2; exit}'

echo "Number of Physical Cores:"
lscpu | awk -F: '
/^Core\(s\) per socket:/ {
    gsub(/^[ \t]+/, "", $2)
    cores = $2
}
/^Socket\(s\):/ {
    gsub(/^[ \t]+/, "", $2)
    sockets = $2
}
END {
    print cores * sockets
}'

echo

echo "---------- MEMORY INFORMATION ----------"

free -h | awk '/^Mem:/ {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo

echo "---------- TOP 3 PROCESSES BY CPU ----------"

ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo
echo "========================================"
echo "Report generated successfully."
echo "========================================"
