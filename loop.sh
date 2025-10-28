#!/bin/bash
# this is for and while loop
#for ((i=1; i<=5; i++));
#do 
#	mkdir "demo$i"
#done

<<comment
1 name of the folder
2 start range
3 end

comment

for ((i=$2; i<=$3 ; i++))
do
	mkdir "$1$i"
done
