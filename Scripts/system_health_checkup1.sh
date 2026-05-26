#!/bin/bash

################################################################

#System Haelth Monitoring Script with Error Handling

#Author :-Rajdeep Singh
#Date :- 2ndApril2026
#Version :- 1.0.1

#Error Handling

set -euo pipefail

#Arguments Check

if [[ $# -ne 1 ]]
then
	echo "Usage: $0 <Threshold Percentage>"
	exit 1
fi

#Define Argument for threshold

threshold=$1

echo "Monitoring started with threshold: $threshold%"

#Crating Check CPU as Function

check_cpu() { 
	cpu=$(top -bn1 | grep "Cpu" | awk '{print $2}') || return 1
	cpu_int=${cpu%.*} || return 1
	echo "CPU Usage: $cpu_int%"

	if [[ $cpu_int -gt $threshold ]]
	then
		echo "CPU Threshold Crossed!"
		return 1
	fi

}

#Creating Check Memory as Function

check_memory() {
	mem=$(free -m | grep Mem | awk '{print $3/$2 * 100.0}') || return 1
	mem_int=${mem%.*} || return 1
	echo "Memory Usage: $mem_int%"
	if [[ $mem_int -gt $threshold ]]
	then
		echo "Memory Threshold Crossed!"
		return 1
	fi
}

#Creating Check Disk as Function


check_disk() {
	disk=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%') || return 1
	echo "Disk Usage: $disk%" || return 1
	if [[ $disk -gt $threshold ]]
	then
		echo "Disk Threshold Crossed!"
		return 1
	fi
}

#Creating Monitoring Loop 

for i in {1..10}
do
	echo "-----------System Check $i -------------------"
	check_cpu || break
	check_memory || break
	check_disk || break

	sleep 5
done

echo "Monitoring Stopped"


