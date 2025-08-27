#!/bin/bash

# Monitors and restarts critical services such as Apache2


echo "Starting Service Monitor..."

SERVICE_NAME="apache2"
LOG_FILE="../diagnostic_report.txt"
INTERVAL=30

while true; do
    if systemctl is-active --quiet "$SERVICE_NAME"; then
        echo "$(date) - $SERVICE_NAME: Running" | tee -a "$LOG_FILE"
    else
        echo "$(date) - Alert: $SERVICE_NAME down! Attempting restart..." | tee -a "$LOG_FILE"
        sudo systemctl restart "$SERVICE_NAME" && echo "$(date) - $SERVICE_NAME restarted" | tee -a "$LOG_FILE"
    fi
    sleep $INTERVAL
done


# Made by Sortsec