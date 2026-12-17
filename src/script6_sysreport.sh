
#!/bin/bash
# Script 6: Quick System Health Report

set -u

echo "========================================"
echo "SYSTEM HEALTH REPORT — $(date +%Y-%m-%d)"
echo "========================================"

echo
echo "[CPU INFO]"
grep -m1 "model name" /proc/cpuinfo | cut -d: -f2- | xargs

echo
echo "[MEMORY USAGE]"
free -h

echo
echo "[DISK USAGE]"
df -h

echo
echo "[TOP 5 PROCESSES BY CPU]"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

echo
echo "[UPTIME]"
uptime

echo
echo "========================================"
echo "Report completed."
