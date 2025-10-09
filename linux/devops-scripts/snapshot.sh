#!/bin/bash
echo "System Snapshot - $(date)"
echo "---------------------------------"
echo "Hostname: $HOSTNAME"
echo "Current User: $USER"
echo "Uptime: $(uptime -p)"
echo "Logged-in users:"
who
echo "Disk usage:"
df -h | grep '^/dev/'
