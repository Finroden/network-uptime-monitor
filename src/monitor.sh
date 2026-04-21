#!/bin/bash

input="$HOME/network-uptime-monitor/src/targets.txt"

while IFS= read -r line
do
	echo "Pobralem adres: $line"
		if curl -I -s -m 5 "$line" > /dev/null; then
			echo "Strona odpowiada"
		else
			echo "Awaria"
		fi
done < "$input"
