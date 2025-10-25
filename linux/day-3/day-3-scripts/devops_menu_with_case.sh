#!/bin/bash

echo "1. Install Docker"
echo "2. Install Git"
echo "3. Install Ansible"
echo "4. Exit"

read -p "Enter task number: " task

case "$task" in
1)  echo "Install Docker...";;
2)  echo "Install Git...";;
3)  echo "Install Ansible...";;
4)  echo "Exiting...";;
*)  echo "Invalid choice...";;
esac

