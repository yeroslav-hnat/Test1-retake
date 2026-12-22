#!/bin/bash

if echo $1 | grep -qvE "^([0-9]{1,3}\.){3}[0-9]{1,3}$";then
	echo "ARGUMENT IS NOT AN IP ADDRESS" >&2
	exit 1
fi

ip=$1
failed_pass=$(grep "Failed password" "exam-data/case/logs/auth.log" | grep -wcF "$ip")

echo "Failed Attempts : $failed_pass"
if [ $failed_pass -eq 0 ]; then
	echo "Risk Level      : NONE" 
elif [ $failed_pass -le 4 ]; then
	echo "Risk Level      : LOW" 
elif [ $failed_pass -le 9 ]; then
	echo "Risk Level      : MEDIUM" 
else
	echo "Risk Level      : HIGH" 
fi
	




