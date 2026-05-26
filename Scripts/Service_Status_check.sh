#!/bin/bash

#################### SERVICE STATUS CHECK ######################

#### DEFINE ARRAY As SERVICE #########


services=("crond" "nginx" "docker")

declare -A service_status

for service in "${services[@]}"
do
	status=$(systemctl is-active "$service" 2>/dev/null)
	if [ "$status" == "active" ]; then
		service_status[$service]="Running"
	else 
		service_status[$service]="Not Running"
	fi
done

echo "======= Service Status ========"

for key in "${!service_status[@]}"
do
	echo "$key : ${service_status[$key]}"
done


