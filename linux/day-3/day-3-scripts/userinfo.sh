#!/bin/bash

read -p "Enter your name: " name
read -p "enter your favorite language: " fav_lang

echo "Hello $name! You love $fav_lang."
echo "You are in $(pwd)"
echo "Current time: $(date)"

