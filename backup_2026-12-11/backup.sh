#!/bin/bash
echo "starting backup..."
mkdir -p backup
cp *.sh backup/
echo "Backup done, $(date)"
