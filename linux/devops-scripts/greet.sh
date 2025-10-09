#!/bin/bash
# Greet user and show system info

read -p "Enter your name: " name
echo "Hello, $name 👋"
echo "You are currently logged in as $USER"
echo "Today’s date is: $(date)"
echo "You are in directory: $(pwd)"
