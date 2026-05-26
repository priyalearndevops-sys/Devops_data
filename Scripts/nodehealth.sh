#!/bin/bash

######## SCRIPT For Node Health #########
# Author : Rajdeep Singh
#Date : 28th March 2026
#Pupose : Output of Node Health
#Version : V1
######################################

set -x #Debug Mode
set -euo pipefail

df -h

free -g

nproc

ps -ef | grep -i python | awk -F" " '{print $2}'







