#!/bin/bash
SERVICE="ssh"
echo "Checking if $SERVICE is running..."
if pgrep -x "$SERVICE" > /dev/null
then
  echo "$SERVICE is RUNNING - All good!"
else
  echo "$SERVICE is NOT RUNNING - Needs attention!"
fi
echo "Check done on $(date)"
