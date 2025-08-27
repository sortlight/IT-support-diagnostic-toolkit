# Diagnostic Toolkit Guide

Automates IT support diagnostics such as CPU, memory, disk, network and services.

## Scripts Explained

- **setup.sh**: Checks for curl, bc, netstat; sets script permissions.
- **health_check.sh**: Runs diagnostics, logs to `diagnostic_report.txt` with alerts for high usage.
- **service_monitor.sh**: Monitors services (Apache2), restarts if down.
- **cleanup_logs.sh**: Deletes logs older than 7 days.

## Usage
Run `setup.sh`, then `health_check.sh` for diagnostics, `service_monitor.sh` for monitoring, or `cleanup_logs.sh` for cleanup. Schedule with cron for automation.

## Author

Made by [Sortsec](https://github.com/sortlight)