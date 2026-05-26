#!/bin/bash

###############################################################################

#Service Management Script 
#Author :- Rajdep Singh
#Date :- 01stApril2026
#Version :- 1.0.1

if [[ $# -ne 2 ]]
then
	echo "Usage: $0 <username> <action>"
	exit
fi

Service="crond"
#read -p "Enter Username: " user
user=$1
action=$2

#User Validation

if [[ $user == "admin" ]]
then
	echo "Admin Access Granted"
elif [[ $user == "devops" ]]
then
	echo "Devops Access Granted"
else echo "Unauthorized user"
	echo "Do you want to add this user?"
	read -p "Please Choose YES/NO: " option
	if [[ ${option^^} == YES ]]
	then
		if id "$user" &>/dev/null
		then
		echo "User Already Exists"
	else
	sudo useradd -m $user
	echo "User $user Created Successfully"
		fi
else
	exit
	fi
	
fi

#Action Handling

#read -p "Enter Action (start/stop/restart/status); " action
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

