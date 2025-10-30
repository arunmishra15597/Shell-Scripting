#!/bin/bash
# === System Audit Script ===

DATE=$(date +%Y-%m-%d_%H-%M)
OUTPUT="/tmp/system_audit_$DATE.log"

{
echo "===== System Audit Report ====="
echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo "Uptime:"
uptime
echo
echo "----- Disk Usage (/home) -----"
df -h /home | awk 'NR==1 || NR==2'
echo
echo "----- Top 5 Memory Consuming Processes -----"
ps -eo pid,comm,%mem,%cpu --sort=-%mem | head -6
} > "$OUTPUT"

echo "System audit complete. Report saved to $OUTPUT"

