#!/bin/bash

grep -Ero --color=never "\[[a-z|A-Z| |0-9|\!|?|,|;|/|*|&|^|$|#|@|_|-]*?\]\(.*?\)" *.md | cut -d')' -f 1 > links

while IFS= read -r line
do
	f=$(echo "$line" | cut -d'[' -f 1)
	l=$(echo "$line" | cut -d'(' -f 2)
	local="${l:0:1}"
	# Link to different page
	if [ $local != "#" ]; then
		start="${l:0:3}"
		# Link to http
		if [ $start == "htt" ]; then
			echo -n;
		elif [ $start == "ftp" ]; then
			echo -n
		else
			file=$(echo $l | cut -d'#' -f 1)
			if [ ! -f "$file" ]; then
				if [ ! -f "$file.md" ]; then
					echo $f $file
				fi
			fi
		fi
	fi
done < links
