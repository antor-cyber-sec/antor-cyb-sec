#!/bin/bash
read -p "Enter your score here: " score
if [ "$score" -ge 80 ]; then
  echo "A+"
elif [ "$score" -ge 60 ]; then
  echo "B+"
else
  echo "C or F"
fi
