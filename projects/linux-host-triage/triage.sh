#!/bin/bash
# linux-host-triage - first health check a monitoring / NOC / on-call engineer runs
# when an alert says a host is "slow", "down" or "not responding".
# Usage: bash triage.sh

echo "===== HOST ====="
hostname
uname -a
uptime

echo
echo "===== DISK  (watch Use% getting close to 100%) ====="
df -h

echo
echo "===== MEMORY  (look at 'available', not 'free') ====="
free -h

echo
echo "===== TOP 5 PROCESSES BY CPU ====="
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6

echo
echo "===== TOP 5 PROCESSES BY MEMORY ====="
ps -eo pid,comm,%mem --sort=-%mem | head -n 6

echo
echo "===== FAILED SERVICES ====="
systemctl --failed --no-pager
