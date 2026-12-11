#!/bin/bash
user=$(whoami)
directory=$(pwd)
today=$(date)
echo "=== Bash Info Assistant ==="
echo "Current user: $user"
echo "Current directory: $directory"
echo "Today: $today"
echo ""
read -p "What is your name? " name
read -p "Where do you live? " city
echo ""
echo "Hello $name from $city!"
