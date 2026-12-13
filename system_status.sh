#!/bin/bash
#Title: System Status Check
#Purpose: To check Disk, Memory and CPU status

echo "=== DISK, MEMORY and CPU Status $(date) ===" > status.txt
echo "" >> status.txt

echo "=== DISK ===" >> status.txt
df -h >> status.txt
echo "" >> status.txt

echo "=== MEMORY ===" >> status.txt
free -h >> status.txt
echo "" >> status.txt

echo "=== CPU ===" >> status.txt
uptime >> status.txt
echo "" >> status.txt

echo "=== DISK ALERT ===" >> status.txt
DISK_USAGE=$(df / | tail -1 | awk '{print $5}' | tr -d '%')
if [ "$DISK_USAGE" -gt 80 ]; 
then echo "WARNING: Disk is $DISK_USAGE% full!" >> status.txt
else echo "Disk is healthy: $DISK_USAGE% used" >> status.txt
fi
echo "" >> status.txt
cat status.txt


