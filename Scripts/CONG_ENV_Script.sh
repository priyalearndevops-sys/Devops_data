#!/bin/bash

####### SOURCE THE CONFIG FILE ######

#################### PROD Resources ####################

echo "PROD Resources"

export ENV=prod
source ./Config/config.$ENV.conf

echo "Disk Threshold - $DISK_THRESHOLD"
echo "CPU Threshold - $CPU_THRESHOLD"
echo "Memory Threshold - $MEM_THRESHOLD"

######################### DEV Resources #####################

echo "DEV Resources"

export ENV=dev

source ./Config/config.$ENV.conf

echo "CPU Threshold - $CPU_THRESHOLD"
echo "Memory Threshold - $MEM_THRESHOLD"
echo "Disk Threshold - $DISK_THRESHOLD"


