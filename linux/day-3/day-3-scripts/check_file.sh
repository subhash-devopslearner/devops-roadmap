#!/bin/bash

read -p "Enter file/folder path: " fpath

if [ -f "$fpath" ]; then
  echo "File exists"
elif [ -d "$fpath" ]; then
  echo "That’s a directory, not a file!"
else
  echo "File does not exist!"
fi

