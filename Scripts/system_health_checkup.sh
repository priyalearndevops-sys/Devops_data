#!/bin/bash

################################################################

#System Haelth Monitoring Script

#Author :-Rajdeep Singh
#Date :- 2ndApril2026
#Version :- 1.0.0

#Define Argument for threshold

threshold=$1

#Crating Check CPU as Function

check_cpu() { 
	cpu=$(top -bn1 | grep "Cpu" | awk '{print $2}' | cut -d . -f1)
	if [[ $cpu -gt $threshold ]]
	then
		echo "CPU Usage High: $cpu%"
	else
		echo "CPU Usage Normal: $cpu%"
	fi

}

#Creating Check Memory as Function

check_memory() {
	mem=$(free -m | grep Mem | awk '{print $3/$2 * 100.0}')
	mem_int=${mem%.*}
	if [[ $mem_int -gt $threshold ]]
	then
		echo "Memory Usage High: $mem_int%"
	else
		echo "Memory Usage Normal: $mem_int%"
	fi
}

#Creating Check Disk as Function


check_disk() {
	disk=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')
	if [[ $disk -gt $threshold ]]
	then
		echo "Disk Usage High: $disk%"
	else
		echo "Disk Usage Normal: $disk%"
	fi
}

#Creating Loop to check as per choice

while true
do
	echo "1. Check CPU"
	echo "2. Check Memory"
	echo "3. Check Disk"
        echo "4. Exit"
read choice

if [[ $choice -eq 1 ]]
then
	check_cpu
elif [[ $choice -eq 2 ]]
then
	check_memory
elif [[ $choice -eq 3 ]]
then
	check_disk
elif [[ $choice -eq 4 ]]
then
	exit
else "Invalid Option"
fi
done
