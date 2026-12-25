#!/usr/bin/env bash

# Remove unauthorized user
awk -F: '$3 >= 1000 && $1 != "nobody" {print $1}' /etc/passwd > /tmp/human_users.txt

declare -a authorized_users = ()

echo "Input user names in README. Type colon (:) when done"

read input_uname

while [ input_uname == ":" ]; do
  authorized_users += ($input_uname)
done

OIFS="$IFS"

IFS=$'\r\n'

human_users_array=($(cat /tmp/human_users.txt))

IFS="$OIFS"

for h in "${human_users_array[@]}"
do
   for a in "${authorized_users[@]}" do
     if [ "$h" == "$a" ]; then
       continue
     fi
     sudo userdel -f "$h"
     sudo groupdel "$h"
     echo Removed user $h
done
