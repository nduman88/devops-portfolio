#!/bin/bash
echo "==== SERVER HEALTH REPORT - $(date) ===="
echo "Uptime:"
uptime
echo ""
echo "Disk usage:"
df -h | grep -E "Filesystem|/dev/sda"
echo ""
echo "Memory Usage:"
free -h
echo ""
echo "Top 10 processes using CPU:"
ps aux --sort=-%cpu | head -6
