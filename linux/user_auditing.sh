#!/usr/bin/env bash

# Remove unauthorized user
awk -F: '$3 >= 1000 && $1 != "nobody" {print $1}' /etc/passwd > /tmp/human_users.txt

declare -a authorized_users=()

echo "Input user names in README. Type colon (:) when done"

input_uname=""

while [ "$input_uname" != ":" ]; do
  read input_uname
  authorized_users+=($input_uname)
done

OIFS="$IFS"

IFS=$'\r\n'

human_users_array=($(cat /tmp/human_users.txt))

IFS="$OIFS"

for h in "${human_users_array[@]}"; do
  auth="unauth"
  for a in "${authorized_users[@]}"; do
    if [[ "$h" == "$a" ]]; then
      auth="auth"
      continue
    fi
  done

  if [[ "$auth" == "unauth" ]]; then
    sudo userdel --remove-home "$h"
    sudo groupdel "$h"
    echo Removed user $h
  fi
done

rm /tmp/human_users.txt

# Remove unauthorized administrators
getent group sudo | cut -d: -f4 > /tmp/human_admins.txt

declare -a auth_admins=()

echo "Input admins in README. Type colon (:) when done"

input_uname=""

while [ "$input_uname" != ":" ]; do
  read input_uname
  auth_admins+=($input_uname)
done

OIFS="$IFS"

IFS=$','

human_admins_array=($(cat /tmp/human_admins.txt))

IFS="$OIFS"

for h in "${human_admins_array[@]}"; do
  auth="unauth"
  for a in "${auth_admins[@]}"; do
    if [[ "$h" == "$a" ]]; then
      auth="auth"
      continue
    fi
  done

  if [[ "$auth" == "unauth" ]]; then
    sudo gpasswd -d "$h" sudo
    echo Removed admin $h
  fi
done

# All users have a maximum password age

declare -a human_users=()

echo "Input user names in README. Do not enter your own username. Type colon (:) when done"

input_uname=""

while [ "$input_uname" != ":" ]; do
  read input_uname
  human_users+=($input_uname)
done

for h in "${human_users[@]}"; do
  if [[ "$h" != ":" ]]; then
    sudo chage -M 90 "$h"
    sudo getent shadow "$h"
  fi
done
