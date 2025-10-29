#!/bin/bash
# ==========================================
# System Health Check Script
# Author: Nivas Voruganti
# ==========================================

# Define log file and timestamp
LOG_FILE="healthlog.txt"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

{
  echo "===== System Health Check - $TIMESTAMP ====="
  echo

  # 1. System date and time
  echo ">> System Date and Time:"
  date
  echo

  # 2. System uptime
  echo ">> System Uptime:"
  uptime -p
  echo

  # 3. CPU load
  echo ">> CPU Load (from uptime):"
  uptime
  echo

  # 4. Memory usage
  echo ">> Memory Usage (MB):"
  free -m
  echo

  # 5. Disk usage
  echo ">> Disk Usage:"
  df -h
  echo

  # 6. Top 5 memory-consuming processes
  echo ">> Top 5 Memory-Consuming Processes:"
  ps aux --sort=-%mem | head -n 6
  echo

  # 7. Service check (nginx, ssh)
  echo ">> Service Status Check:"
  for service in nginx ssh; do
    if systemctl is-active --quiet $service; then
      echo "✔ $service is running"
    else
      echo "✘ $service is NOT running"
    fi
  done

  echo
  echo "===== End Health Check: $TIMESTAMP ====="
  echo
} >> "$LOG_FILE"

# Confirmation message
echo "✅ Health check logged to $LOG_FILE at $TIMESTAMP"
