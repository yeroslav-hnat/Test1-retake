#!/bin/bash

if [ $# -ne 1 ]; then 
	echo "USAGE: $0 <config file>" >&2
	exit 1 
fi

conffile="$1"

if [ ! -e "$conffile" ];then 
	echo "$conffile does not exist." >&2
	exit 2
fi 

port=$(grep "^port=" "$conffile" | sed "s/^port=//")


echo "File   : $(basename "$conffile")"
if [ -z $port ];then
	echo "Port   : none"
else
	echo "Port   : $port"

fi

if [ -z $port ];then
	echo "Status : no port configured"
elif [ $port -le 1024 ];then
	echo "Status : privilaged port"
else
	echo "Status : unprivilaged port"
fi


