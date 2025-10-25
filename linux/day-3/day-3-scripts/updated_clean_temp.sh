#!/bin/bash

# Create test files if "createfiles" argument is passed
if [[ "$1" == "createfiles" ]]; then
  mkdir -p temp
  touch temp/apache.log temp/man.txt temp/passwd temp/resolv.conf temp/squid.log
  echo "✅ Created files in temp/:"
  ls temp
  exit 0
else
  echo "ℹ️ No 'createfiles' argument passed. Continuing cleanup check..."
fi

LOG_DIR="temp"
DAYS=1
SECONDS_IN_DAY=$((DAYS * 86400))
current_time=$(date +%s)

for file in "$LOG_DIR"/*
do
  if [[ "$file" == *.log ]]; then
    file_time=$(stat --format=%Y "$file")   # modification time
    age=$((current_time - file_time))

    if (( age > SECONDS_IN_DAY )); then
      echo "🧹 $file is older than $DAYS day, deleting..."
      rm "$file"
    else
      echo "⏳ $file is recent, skipping..."
    fi
  fi
done


# Advance logic 
# find temp -type f -name "*.log" -mtime +1 -exec rm {} \;

