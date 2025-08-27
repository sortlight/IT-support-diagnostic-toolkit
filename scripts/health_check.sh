#!/bin/bash

# Runs system diagnostics (CPU, memory, disk, network) and logs to diagnostic_report.txt
# This is inspired by peerdh.com and linuxbash.sh for IT support automation

echo "Running System Health Check..."

REPORT_FILE="../diagnostic_report.txt"
TIMESTAMP=$(date)
echo "Diagnostic Report - $TIMESTAMP" > "$REPORT_FILE"

echo "Checking CPU usage..." | tee -a "$REPORT_FILE"
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | sed "s/.*, *\([0-9.]*\)%* id.*/\1/" | awk '{print 100 - $1}')
echo "CPU Usage: $CPU_USAGE%" | tee -a "$REPORT_FILE"
if (( $(echo "$CPU_USAGE > 80" | bc -l) )); then
    echo "Alert: High CPU usage!" | tee -a "$REPORT_FILE"
fi
echo "" >> "$REPORT_FILE"

echo "Checking Memory usage..." | tee -a "$REPORT_FILE"
MEM_USAGE=$(free | grep Mem | awk '{print $3/$2 * 100.0}')
echo "Memory Usage: $MEM_USAGE%" | tee -a "$REPORT_FILE"
if (( $(echo "$MEM_USAGE > 80" | bc -l) )); then
    echo "Alert: High Memory usage!" | tee -a "$REPORT_FILE"
fi
echo "" >> "$REPORT_FILE"

echo "Checking Disk usage..." | tee -a "$REPORT_FILE"
df -h | grep '^/dev/' | awk '{print $5 " " $6}' | while read -r usage mount; do
    echo "Disk Usage ($mount): $usage" | tee -a "$REPORT_FILE"
    usage_num=${usage%"%"}
    if (( usage_num > 80 )); then
        echo "Alert: High Disk usage on $mount!" | tee -a "$REPORT_FILE"
    fi
done
echo "" >> "$REPORT_FILE"

echo "Checking Network status..." | tee -a "$REPORT_FILE"
if ping -c 4 google.com &> /dev/null; then
    echo "Network: Connected" | tee -a "$REPORT_FILE"
else
    echo "Alert: Network connectivity issue!" | tee -a "$REPORT_FILE"
fi
echo "Interfaces:" | tee -a "$REPORT_FILE"
ip a | grep inet | tee -a "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "Diagnostics complete. See $REPORT_FILE."


# Made by Sortsec