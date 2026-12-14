#!/bin/bash
echo "Checking disk space..."
df -h
echo "Checking Memory..."
free -h
echo "Checking network status"
ping -c 2 google.com
