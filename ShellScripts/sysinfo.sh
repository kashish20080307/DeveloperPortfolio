#!/bin/bash
# Author: Kashish Sheoran

echo "Name: Kashish Sheoran | Roll No: 2601730316 | Date: $(date)"
lscpu | grep -E "Model name|CPU\(s\):"
free -h | awk '/^Mem:/ {print "Total: " $2 " | Used: " $3}'
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
echo "Report generated successfully."
