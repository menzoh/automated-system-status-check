#!/bin/bash

# --- Load secrets from .env ---
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/.env"

# --- Config ---
DISK_LIMIT=80
MEM_LIMIT=80
CPU_LIMIT=2.0
LOG_FILE="$SCRIPT_DIR/status.log"
STATUS_FILE="$SCRIPT_DIR/status.txt"

# --- Check disk usage ---
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
DISK_WARNING=""
if [ "$DISK_USAGE" -ge "$DISK_LIMIT" ]; then
  DISK_WARNING="WARNING: Disk usage is $DISK_USAGE% (limit $DISK_LIMIT%)"
fi

# --- Check memory usage ---
MEM_USAGE=$(free | awk 'NR==2 {printf "%.0f", $3/$2*100}')
MEM_WARNING=""
if [ "$MEM_USAGE" -ge "$MEM_LIMIT" ]; then
  MEM_WARNING="WARNING: Memory usage is $MEM_USAGE% (limit $MEM_LIMIT%)"
fi

# --- Check CPU load ---
CPU_LOAD=$(uptime | awk -F'load average:' '{print $2}' | awk '{print $1}' | tr -d ',')
CPU_WARNING=""
CPU_OVER=$(echo "$CPU_LOAD > $CPU_LIMIT" | bc -l)
if [ "$CPU_OVER" -eq 1 ]; then
  CPU_WARNING="WARNING: CPU load is $CPU_LOAD (limit $CPU_LIMIT)"
fi

# --- Build output (your favourite v1.0 style) ---
{
  echo "System Status - $(date)"
  echo "-------------------------"
  echo "Disk Usage:"
  df -h /
  echo ""
  echo "Memory Usage:"
  free -h
  echo ""
  echo "CPU Load:"
  uptime
  echo ""
  echo "Warnings:"
  if [ -n "$DISK_WARNING" ] || [ -n "$MEM_WARNING" ] || [ -n "$CPU_WARNING" ]; then
    [ -n "$DISK_WARNING" ] && echo "$DISK_WARNING"
    [ -n "$MEM_WARNING" ] && echo "$MEM_WARNING"
    [ -n "$CPU_WARNING" ] && echo "$CPU_WARNING"
  else
    echo "All systems healthy"
  fi
} > "$STATUS_FILE"

cat "$STATUS_FILE" >> "$LOG_FILE"

# --- Build Alert Message ---
ALERT_MSG=""
[ -n "$DISK_WARNING" ] && ALERT_MSG="$ALERT_MSG
$DISK_WARNING"
[ -n "$MEM_WARNING" ] && ALERT_MSG="$ALERT_MSG
$MEM_WARNING"
[ -n "$CPU_WARNING" ] && ALERT_MSG="$ALERT_MSG
$CPU_WARNING"

# --- Send Alerts ---
if [ -n "$ALERT_MSG" ]; then
  ALERT_MSG="🚨 System Alert - $(date):$ALERT_MSG"
  curl -s -X POST "https://api.telegram.org/bot$TELEGRAM_BOT_TOKEN/sendMessage" -d chat_id="$TELEGRAM_CHAT_ID" -d text="$ALERT_MSG" > /dev/null
  DISCORD_JSON=$(python3 -c 'import json,sys; print(json.dumps({"content": sys.argv[1]}))' "$ALERT_MSG")
  curl -s -H "Content-Type: application/json" -X POST -d "$DISCORD_JSON" "$DISCORD_WEBHOOK_URL" > /dev/null
fi
