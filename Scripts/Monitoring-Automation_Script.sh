#!/bin/bash


##### MONITORING AUTOMATION SCRIPT #######

set -euo pipefail

##### Set the Variables ######

LOG_DIR="/home/ec2-user/Devops_data/Scripts/logs"
SUCCESS_LOG="$LOG_DIR/success.log"
ERROR_LOG="$LOG_DIR/error.log"
SCRIPT_NAME=$(basename "$0")


#### Take log file as Arguments #####

INPUT_LOG=${1:-/var/log/messages}

mkdir -p "$LOG_DIR"

#### TRAP HANDLE INTERRUPT ####

trap 'echo "$(date) - [$SCRIPT_NAME] Script interrupted!" >> "$ERROR_LOG"; exit 1' SIGINT

##### VALIDATION #######

if [ ! -f "$INPUT_LOG" ] || [ ! -r "$INPUT_LOG" ];
then
	echo "$(date) - ERROR: File '$INPUT_LOG' missing or not readable!" >> "$ERROR_LOG" 
	exit 1
fi

##### LOG ROTATION (MINI) #####

if [ -f "$SUCCESS_LOG" ] && [ $(wc -l < "$SUCCESS_LOG") -gt 1000 ]; 
then
	mv "$SUCCESS_LOG" "$SUCCESS_LOG.old"
fi

#### SCRIPT START #####

echo "$(date) - [$SCRIPT_NAME] ===== Script Started =====" >> "$SUCCESS_LOG"

#### SYSTEM INFO ####

echo "$(date) - Checking System Info..." >> "$SUCCESS_LOG"
uname -a >> "$SUCCESS_LOG" 2>> "$ERROR_LOG"

#### CPU & MEMORY CHECK ####

echo "$(date) - Checking CPU & Memory..." >> "$SUCCESS_LOG"

cpu_usage=$(top -bn1 | grep "Cpu" | awk '{print $2}' | sed 's/%us,//')
echo "$(date) - CPU Usage: $cpu_usage%" >> "$SUCCESS_LOG"

if (( ${cpu_usage%.*} > 80 ));
then
	echo "$(date) - WARNING: High CPU Usage: $cpu_usage%" >> "$ERROR_LOG"
fi

echo "$(date) - Checking Memory..." >> "$SUCCESS_LOG"

mem_total=$(free -m | awk '/Mem:/ {print $2}') 
mem_available=$(free -m | awk '/Mem:/ {print $7}')

mem_usage=$(( (mem_total - mem_available) * 100 / mem_total ))

echo "$(date) - Memory Usage: ${mem_usage}%" >> "$SUCCESS_LOG"

if [ "$mem_usage" -gt 80 ]; then
	echo "$(date) - WARNING: High Memory Usge: ${mem_usage}%" >> "$ERROR_LOG"
fi

#### DISK USAGE CHECK ####

echo "$(date) - Checking disk usage...." >> "$SUCCESS_LOG"

df -h | awk 'NR>1 {print $5 " " $6}' | while read output
do
	usage=$(echo $output | awk '{print $1}' | sed 's/%//g')
	partition=$(echo $output | awk '{print $2}')
	if
		[ "$usage" -ge 80 ]; then
		echo "$(date) - WARNING: $partition usage is ${usage}%" >> "$ERROR_LOG"
	fi
done

##### SERVICE CHECK (ARRAY)

services=("crond" "nginx" "docker" "ssh")
for service in "$services[@]}"
do
	if systemctl list-unit-files | grep -q "^$services.service"; then
		status=$(systemctl is-active "$service" 2>> "$ERROR_LOG")
		if [ "$status" != "active" ]; then
			echo "$(date) - WARNING: $service is Not Running" >> "$ERROR_LOG"
		else
			echo "$(date) - $service is running" >> "$SUCCESS_LOG"
		fi
	else
		echo "$(date) - INFO: $service not Installed, skipping" >> "$SUCCESS_LOG"
	fi
done

#### REGEX LOG Analysis ####


echo "$(date) - Checking logs for ERROR/FAIL..." >> "$SUCCESS_LOG"

grep -Ei "ERROR|FAIL" "$INPUT_LOG" >> "$SUCCESS_LOG" 2>> "$ERROR_LOG"

#### CLEAN UP (xargs) #####

echo "$(date) - Cleaning old log files..." >> "$SUCCESS_LOG"

find . -name "*.log" -type f -mtime +7 -print0 | xargs -0 -r rm -f >> "$SUCCESS_LOG" 2>> "$ERROR_LOG"

#### RETRY LOGIC (C-STYLE LOOP)

echo "$(date) - Running Retry Logic..." >> "$SUCCESS_LOG"

SUCCESS_FLAG=0

for ((i=1; i<=3; i++))
do
	curl -s http://example.com > /dev/null 2>> "$ERROR_LOG"
	if [ $? -eq 0 ];
	then
		echo "$(date) - Success on attempt $i" >> "$SUCCESS_LOG"
		SUCCESS_FLAG=1
		break
	else
		echo "$(date) - Retry $i Failed" >> "$ERROR_LOG"
	fi
done

##### FINAL STATUS #######

if [ $SUCCESS_FLAG -eq 1 ]; then
	echo "$(date) - Script Completed Successfully" >> "$SUCCESS_LOG"
echo "0" > "$LOG_DIR/status.code"
else
	echo "$(date) - Script Failed after retries" >> "$ERROR_LOG"
	echo "1" > "$LOG_DIR/status.code"
fi

##### SUMMARY ########

echo "======= SUMMARY =======" >> "$SUCCESS_LOG" 

echo "Total Errors: $(wc -l < "$ERROR_LOG")" >> "$SUCCESS_LOG"

echo "$(date) - ====== Script Ended ======" >> "$SUCCESS_LOG"










		



