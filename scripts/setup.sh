#!/bin/bash

# Automates toolkit setup checks for tools and sets permissions
# Run with ./setup.sh

echo "Setting up IT Support Diagnostic Toolkit..."

for cmd in curl bc netstat; do
    if ! command -v $cmd &> /dev/null; then
        echo "Error: $cmd not found. Install with: sudo apt install $cmd"
        exit 1
    fi
done

chmod +x health_check.sh service_monitor.sh cleanup_logs.sh
echo "Scripts set as executable."

echo "Setup complete! Run './scripts/health_check.sh' to start diagnostics."

#Sortsec