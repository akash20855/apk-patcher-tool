#!/bin/bash
# Auto-sync script for APK Patcher Tool

echo "--- Starting Sync to GitHub ---"
git add .

# Ask for a commit message
echo "Enter commit message (or press Enter for 'routine update'):"
read message
if [ -z "$message" ]; then
  message="routine update"
fi

git commit -m "$message"
git push origin main
echo "--- Sync Complete! ---"

