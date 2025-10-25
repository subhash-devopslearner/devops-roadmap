#!/bin/bash

if [[ "$1" == createfiles  ]]; then
  touch temp/apache.log  temp/man.txt  temp/passwd  temp/resolv.conf  temp/squid.log
  ls temp
else
  echo "No createfiles argument"
fi

LOG_DIR="temp"
DAYS=1

for file in temp/*
do
  if [[ "$file" == *.log ]]; then
    if [ $(stat --format=%Z $file) -gt 86400 ]; then
      echo "$file is older than $DAYS day, deleting..."
      rm $file
    fi 
  fi
done

echo "files after log files deleted - "
for file in temp/*
do
  echo "$file"
done

