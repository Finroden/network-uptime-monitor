#!/bin/bash

input="$HOME/network-uptime-monitor/src/targets.txt"

while IFS= read -r line
do
  echo "Pobralem adres: $line"
done < "$input"
