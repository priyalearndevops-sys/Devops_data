#!/bin/bash

###############################################################################

#Service Management Script 
#Author :- Rajdep Singh
#Date :- 01stApril2026
#Version :- 1.0.0

Service="crond"
read -p "Enter Username: " user
read -p "Enter action (start/stop/restart/status): " action 

#User Validation

if [[ $user == "admin" ]]
then
	echo "Admin Access Granted"
elif [[ $user == "devops" ]]
then
	echo "Devops Access Granted"
else echo "Unauthorized user"
	exit
fi

#Action Handling

case $action in
	start)
		sudo systemctl start $Service
		echo "Cron Service Started"
		;;
	stop)
		sudo systemctl stop $Service
		echo "Cron service stopped"
		;;
	restart)
		sudo systemctl restart $Service
		echo "Cron Service restarted"
		;;
	status)
		systemctl status $Service
		;;

	*)
		echo "Invalid option"
		;;
esac

