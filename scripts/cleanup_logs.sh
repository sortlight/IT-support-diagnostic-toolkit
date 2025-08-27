#!/bin/bash

# Cleans logs older than 7 days to free disk space


echo "Cleaning up old logs..."

LOG_DIR="/var/log"
DAYS=7
LOG_FILE="../diagnostic_report.txt"

echo "$(date) - Cleaning logs in $LOG_DIR older than $DAYS days" | tee -a "$LOG_FILE"
find "$LOG_DIR" -name "*.log" -mtime +$DAYS -exec rm {} \;
if [ $? -eq 0 ]; then
    echo "$(date) - Log cleanup successful" | tee -a "$LOG_FILE"
else
    echo "$(date) - Error during log cleanup" | tee -a "$LOG_FILE"
fi


# Made by Sortsec