#!/bin/bash

####################################################################

#This is Simple example for Foor loop

Arg1=FileName
Arg2=StartRange
Arg3=EndRange


if [[ $# -ne 3 ]]
then
	echo "Usage $0 <$Arg1> <$Arg2> <$Arg3>"
	exit
fi

for (( num=$2; num<=$3; num++ ))
do
	mkdir "$1$num"
done

