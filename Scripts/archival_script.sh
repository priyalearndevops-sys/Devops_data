#!/bin/bash

###########################################################
# MOVE Incoming file from Inward to Archive folder. and script will run in every 15mins.
# Author :- Rajdeep Singh
# Version :- 1.0.0
# Date :- 31stMarch2026

INWARD="/home/ec2-user/Devops_data/Inward_Data"
OUTWARD="/home/ec2-user/Devops_data/Outward_Data"
ARCHIVE="/home/ec2-user/Devops_data/Archive"

cd "$INWARD" || exit

#Check if inward folder has files

if [ "$(ls -A $INWARD)" ]; then
	echo "Files found in inward folder"
	for file in $INWARD/*
	do
		fname=$(basename "$file")
		if [ -f "$OUTWARD/$fname" ]; then
			echo "Match found for $fname"
			mv "$INWARD/$fname" "$ARCHIVE/"
			echo "$fname moved to archive"
		else 
			echo "No matching outward file for $fname"
		fi
		done
	else 
		echo "No files present in inward folder"
		fi


