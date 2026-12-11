#!/bin/bash

echo "===== SIMPLE REMINDER ====="

read -p "What should I remind you? " message

read -p "After how many seconds? " seconds

echo "Reminder set successfully!"

sleep "$seconds"

echo ""
echo "===== REMINDER ====="
echo "$message"
