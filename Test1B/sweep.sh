#!/bin/bash

total_matches=0

for indicator in $(cat "exam-data/intel/iocs.txt"); do
	files_count=0
	for logfile in exam-data/case/logs/* ;do
		if grep -qwF "$indicator" "$logfile"; then 
			current_matches=$(grep -cwF "$indicator" "$logfile")
			files_count=$((files_count + 1))
			total_matches=$((total_matches + current_matches))
			echo "$indicator  $logfile  $current_matches"
		fi
	done
	echo "$indicator  seen in $files_count logs" 
done

echo -e "\nTotal Matching Lines: $total_matches"

