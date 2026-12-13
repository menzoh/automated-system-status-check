# Automated System Status Check

This script automatically check the DISK, MEMORY and CPU status every day.

## What it does:

- Shows DISK usage with "df -h"
- Shows MEMORY usage with "free -h"
- Shows CPU load with "uptime"
- Alerts if DISK is over 80% full

## How to run
'''bash
chmod +x system_status
./system_status.sh

# Automation
Runs automatically every dat at 8am via Cron:
0 8 * * * /home/vagrant/system_status.sh

Example Output:
=== DISK ALERT ===
Disk is healthy: 3% used


Built as my first DevOps project - linux + Bash + Cron.
