#!/bin/bash

#1. Install Docker
#2. Install Git
#3. Install Ansible
#4. Exit

read -p "Enter task number: " task

if [ "$task" -eq 1 ]; then
  echo "Install Docker"
elif [ "$task" -eq 2 ]; then
  echo "Install Git"
elif [ "$task" -eq 3 ]; then
  echo "Install Ansible"
elif [ "$task" -eq 4 ]; then
  echo "Exit"
else
  echo "Wrong task"
fi


