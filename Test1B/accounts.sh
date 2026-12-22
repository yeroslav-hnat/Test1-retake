#!/bin/bash

first_time=1 
while IFS="," read -r username _role status dept; do
	[ $first_time -eq 1 ] && first_time=0 && continue

	dept=${dept%$'\r'}
	accepted_lines=$(grep "Accepted password" "exam-data/case/logs/auth.log" | grep -cwF "$username")
	num_of_sources=$(grep -wF "$username" "exam-data/case/logs/auth.log" |
	       		 awk '{for (i=0;i<=NF;i++) if($i == "from") print($(i+1))}' |
			 sort | uniq | wc -l)

	echo "$username | $status | $dept | logins: $accepted_lines | sources: $num_of_sources"

done < exam-data/intel/users.csv
