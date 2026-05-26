#!/bin/bash

###########################################################################

#Adding New User


echo "Enter Username"

read username

echo "we have added username $username"

echo "Kindly confirm with Y/N, are you sure to added this user"

read answer

if [ "$answer" = "Y" ]; then
       sudo useradd -m $username
       echo "Username added"
else 
 echo "Please enter other username"	
 read username1
 echo "Kindly confirm with Y/N, are you sure to added this user"
 read answer1
 if [ "$answer1" = "Y" ]; then
	 sudo useradd -m $username1
	 echo "Username added"
 else 
	 echo "Your maximum attempt is over, Please try after sometime"
 fi
fi


