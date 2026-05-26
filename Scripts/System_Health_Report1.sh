#!/bin/bash

############################### SYSTEM HEALTH CHECK REPORT ################################

#Author :- Rajdeep Singh
#Date :- 3rd April 2026
#Version :- 1.0.0


###### Strict Mode & Debugging ######

#Stop on errors, unset Variables, pipe failure

set -euo pipefail

#Uncomment for line by line debug

#set -x

###### Arguments Check ######

if [[ $# -lt 3 ]]
then
	echo "Usage: $0 <Disk_Threshold%> <Memory_Threshold%> <CPU_Threshold%> [log_path]"
	exit 1
fi

DISK_THRESHOLD=$1
MEM_THRESHOLD=$2
CPU_THRESHOLD=$3
# Default Path /home/ec2-user/Devops_data/Logs if path will not provide in arguments
LOG_PATH=${4:-/home/ec2-user/Devops_data/Logs}

echo "Threshold => DISK: $DISK_THRESHOLD%, MEMORY: $MEM_THRESHOLD$, CPU: $CPU_THRESHOLD%"
echo "Log will be saved to $LOG_PATH"

#### CHECK CPU FUNCTION ####

check_cpu() {
	echo "===== CPU USAGE ======"
	cpu_used=$(top -bn1 | grep "Cpu(s)" | awk '{print int($2 + $4)}')
	echo "DEBUG: CPU USED=$cpu_used%"
	echo "CPU USAGE=$cpu_used%"
	if [[ $cpu_used -ge $CPU_THRESHOLD ]]
	then
		echo "WARNING: CPU USAGE EXCEEDED THRESHOLD ($CPU_THRESHOLD%)"
	fi
}

###### CHECK MEMORY FUNCTION #######

check_mem() {
	echo "========= MEMORY USAGE ========="
	mem_used=$(free -m | awk 'NR==2{printf"%.0f", $3*100/$2}')	
	echo "DEBUG: MEMORY USED=$mem_used%"
	echo "MEMORY USAGE=$mem_used%"
	if [[ $mem_used -ge $MEM_THRESHOLD ]]
	then
		echo "WARNING: MEMORY USAGE EXCEEDED THRESHOLD ($MEM_THRESHOLD)"
	fi
}

###### CHECK DISK FUNCTION ########

check_disk() {
	echo "========= DISK USAGE =========="
	df -hP | awk 'NR>1 {print $1,$5,$6}' | 
		while read filesystem usage mount
		do
			usage=${usage%\%}
			if [[ $usage -ge $DISK_THRESHOLD ]]
			then
				message="WARNING: %filesystem mounted on $mount is ${usage}% full"
				echo "$message"
				log_message "$message"
			else 
				echo "OK: $filesystem mounted on $mount is ${usage}% used"
				fi
			done
		}



######## LOGGING AND EXECUTION ########

LOGFILE="$LOG_PATH/system_heath_$(date +%F).log"

	echo "SYSTEM HEALTH CHECK - $(date)"
check_cpu
check_mem
check_disk

