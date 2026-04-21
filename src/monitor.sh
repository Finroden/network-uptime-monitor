#!/bin/bash

input="$HOME/network-uptime-monitor/src/targets.txt"
LOG_FILE="$HOME/network-uptime-monitor/logs/uptime.log"

while IFS= read -r line
do
	echo "Pobralem adres: $line"
		TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
		if curl -I -s -m 5 "$line" > /dev/null; then
			echo "Strona odpowiada"
			STATUS="UP"
		else
			echo "Awaria"
			STATUS="DOWN"
		fi
		echo "[$TIMESTAMP] $line : $STATUS"  >> "$LOG_FILE"

done < "$input"


