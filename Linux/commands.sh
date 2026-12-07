#!/usr/bin/env bash
# Q1: Basic Linux system profile
set -u

echo "===== SYSTEM PROFILE ====="
echo "Date: $(date)"
echo "User: $(whoami)"
echo "Hostname: $(hostname)"
echo "Working directory: $(pwd)"
echo
echo "===== OPERATING SYSTEM ====="
if [ -r /etc/os-release ]; then
    cat /etc/os-release
else
    uname -a
fi
echo
echo "===== KERNEL ====="
uname -a
echo
echo "===== DISK SPACE ====="
df -h
echo
echo "===== MEMORY ====="
if command -v free >/dev/null 2>&1; then
    free -h
else
    echo "'free' command is not available on this system."
fi
