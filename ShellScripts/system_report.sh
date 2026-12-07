#!/usr/bin/env bash
# Print a compact system report.
set -u

echo "===== AUTOMATED SYSTEM REPORT ====="
echo "Generated: $(date)"
echo "User: $(whoami)"
echo "Host: $(hostname)"
echo "Directory: $(pwd)"
echo
echo "--- Disk usage ---"
df -h
echo
echo "--- Memory ---"
if command -v free >/dev/null 2>&1; then
    free -h
else
    echo "Memory utility 'free' is not available."
fi
