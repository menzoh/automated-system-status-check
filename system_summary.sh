#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/.env"

DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}')
MEM_USAGE=$(free | awk 'NR==2 {printf "%.0f", $3/$2*100}')
CPU_LOAD=$(uptime | awk -F'load average:' '{print $2}' | awk '{print $1}' | tr -d ',')

SUMMARY_MSG="📊 Daily Summary - $(date '+%Y-%m-%d %H:%M')
Disk: $DISK_USAGE
Memory: $MEM_USAGE%
CPU Load: $CPU_LOAD
Status: All systems checked"

# Telegram
curl -s -X POST "https://api.telegram.org/bot$TELEGRAM_BOT_TOKEN/sendMessage" -d chat_id="$TELEGRAM_CHAT_ID" -d text="$SUMMARY_MSG" > /dev/null

# Discord (with Python fix, so it works)
DISCORD_JSON=$(python3 -c 'import json,sys; print(json.dumps({"content": sys.argv[1]}))' "$SUMMARY_MSG")
curl -s -H "Content-Type: application/json" -X POST -d "$DISCORD_JSON" "$DISCORD_WEBHOOK_URL" > /dev/null
