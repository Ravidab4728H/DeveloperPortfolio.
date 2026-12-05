#!/bin/bash
# Author: Ravi Dabas

echo "Ravi Dabas | YOUR_ROLL_NUMBER | $(date)"
echo "CPU Information:"
lscpu | grep -E '^Model name:|^CPU\(s\):|^Core\(s\) per socket:'

echo "Memory Information:"
free -h | awk '/^Mem:/{print "Total:",$2,"Used:",$3}'

echo "Top 3 CPU Processes:"
ps -eo pid,comm,%cpu | tail -n +2 | sort -k3 -nr | head -3

echo "Report generated successfully."
