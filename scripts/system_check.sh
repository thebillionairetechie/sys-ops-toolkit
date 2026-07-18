#!/bin/bash
# Task B: System Check Script
mkdir -p ../logs
CURRENT_DATE=$(date +%Y-%m-%d)
LOG_FILE="../logs/system_report_${CURRENT_DATE}.log"

# Data Collection
{
        echo "===== SYSTEM CHECK =====" $CURRENT_DATE
        echo "Disk Check: "
        df -h /
        echo "Memory Check: "
        free -m
        echo "CPU Uptime: "
        uptime
        echo "Active Processes: "
        ps aux | wc -l
        echo "Top 5 RAM Consumers: "
        ps aux --sort=-%mem | head -n 6
} | tee -a "$LOG_FILE"

# Extracting the Hard Drive's Usage
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')
if [ "$DISK_USAGE" -gt 80 ]; then
        echo "WARNING: Your disk usage is too high!" | tee -a "$LOG_FILE"
fi

