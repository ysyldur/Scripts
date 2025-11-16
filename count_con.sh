#!/bin/bash
###################################################

awk -F[=*] '{print $13 $16}' listener.log | sed 's/)(PORT / /g' | fgrep "10.120" | egrep -v "ADDRESS" | sort | uniq -c | sort -n > count.txt

IFS=$(echo -en "\n\b")
for i in $(cat count.txt)
do
    #echo $i
    IP=$(echo ${i} | awk '{print $2}')
    #echo +++$IP
    HOST=$(getent hosts ${IP} | awk '{print $NF}')
    #echo +++$HOST
    echo $i | sed "s/$IP/:  $HOST ||/"
done > resutat.txt
