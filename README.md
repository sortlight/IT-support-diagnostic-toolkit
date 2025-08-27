# IT Support Automated System Diagnostic Toolkit

[![Bash](https://img.shields.io/badge/Bash-Scripting-green.svg)](https://www.gnu.org/software/bash/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

IT support can get messy fast. One minute a user is complaining about a sluggish laptop, the next a critical service has stopped and your storage is full. Checking every single issue by hand takes time and like my dad use to say "Time is money".

The **Automated System Diagnostic Toolkit** fixes that. It is a set of Bash scripts that handle those routine Level 1 and Level 2 checks for you. CPU, memory, disk, network, critical services which are all tested automatically with clear results dropped into a `diagnostic_report.txt`. Problems are spotted early, tickets get resolved faster and the team can focus on real issues instead of busywork.

I built this repo while transitioning into IT because I wanted to solve a problem every support team faces. It was inspired by pain points and hard lessons companies learned after outages like SolarWinds in 2023. The goal is simple. Automate what slows you down. Catch issues before they blow up. And make IT support more proactive in a world where speed and reliability really really matters.

---

## What It Does

- **System Health Checks**: Keeps an eye on CPU, memory and disk usage. It even alerts you in real time.
- **Network Diagnostics**: Tests connectivity with ping and checks if your interfaces are healthy.
- **Service Monitoring**: Watches critical services like Apache2 and restarts them if they go down.
- **Log Cleanup**: Clears out old logs so disks don’t choke.

- **Bash Automation Scripts Included**:
  - `setup.sh` makes sure your tools like curl and bc are installed and sets up the environment.
  - `health_check.sh` runs the full diagnostic sweep and writes to `diagnostic_report.txt`.
  - `service_monitor.sh` keeps tabs on services and restarts them when needed.
  - `cleanup_logs.sh` wipes logs older than 7 days to free up space.
- **Output You Can Use**: Everything is logged neatly in `diagnostic_report.txt` so you can troubleshoot without guesswork.

---

## How It Works

1. **Setup First**: Run `setup.sh`. It checks for the tools you need like curl and makes the scripts executable.

2. **Run Diagnostics**: Fire up `health_check.sh`. It checks CPU, memory, disk and network. And then logs the results to `diagnostic_report.txt`.

3. **Monitor Services**: Use `service_monitor.sh` to ping services like Apache2. It restarts them if needed and logs what happens.

4. **Clean Up Logs**: Run `cleanup_logs.sh` to clear old logs before they eat your disk space. It logs everything it does.

5. **Make It Yours**: Add extra checks if you want, like Windows Event Logs over SSH or schedule all of this with cron.

---

## Getting Started

### What You Need

- Bash (already there on Linux and Mac; on Windows you can use Git Bash)
- curl, bc, netstat (for the diagnostics)
- sudo access (needed for service restarts and cleaning logs)

### Installation

Clone the repo and move into it using the below 

```bash
git clone https://github.com/sortlight/it-support-diagnostic-toolkit.git
cd it-support-diagnostic-toolkit

```

# LICENSE

MIT

# Author 

Made by [Sortsec](https://github.com/sortlight)



# IT support Toolkit
# IT support Toolkit
