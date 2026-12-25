#!/bin/bash
if [ -z "$1" ]; then
  echo "usage of argu.sh"
  exit 1
fi
echo "Hello $1"
