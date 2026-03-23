#!/usr/bin/env bash
set -euo pipefail

echo "=== Hostname ==="
hostnamectl || true

echo
printf '=== Kernel ===\n'
uname -a

echo
printf '=== Block Devices ===\n'
lsblk -f

echo
printf '=== Memory ===\n'
free -h

echo
printf '=== Mounted Filesystems ===\n'
df -h

echo
printf '=== Top CPU Processes ===\n'
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 10
