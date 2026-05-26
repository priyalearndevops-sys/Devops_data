#!/bin/bash

####### SERVICE HEALTH MONITORING ########

#### Declare Associative Array ####

declare -A services_status

#### LIST Of Services We Want to Check ####

services=("nginx" "docker" "crond")

echo "======= SERVICES STATUS CHECK STARTED ======="

##### Loop Through Services #####

for service in "${services[@]}"
do
	systemctl is-active --quiet $service 
	if [ $? -eq 0 ]; then
		services_status[$service]="Running"
	else services_status[$service]="Not Running"
	fi
done

echo "========== FINAL REPORT ============"

for key in "${!services_status[@]}"
do
	echo "$key --> ${services_status[$key]}"
done

echo "=================================================="


