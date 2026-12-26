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
    sudo userdel -f "$h"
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

rm /tmp/human_admins.txt

# All users have a maximum password age

declare -a human_users=()

echo "Enter your username"
yn=""
read yn

echo "Input user names in README. Do not enter your own username. Type colon (:) when done"

for h in "${authorized_users[@]}"; do
  if [[ "$h" == ":" ]]; then
    continue
  fi

  if [[ "$h" == "$yn" ]]; then
    continue
  fi
  
  sudo chage -M 90 "$h"
  sudo getent shadow "$h"
  
done

# Removed hidden root user
awk -F: '$3==0 {print $1}' /etc/passwd > /tmp/root_users.txt

OIFS="$IFS"

IFS=$'\r\n'

root_users=($(cat /tmp/root_users.txt))

IFS="$OIFS"

for u in "${root_users[@]}"; do
  if [[ "$u" != "root" ]]; then
    sudo userdel -f "$u"
    sudo groupdel "$u"
    echo Removed hidden root user "$u"
  fi
done

# Removed hidden administrator
for file in /etc/sudoers.d/*; do
  if [[ "$file" == "/etc/sudoers.d/0pwfeedback" ]]; then
    continue
  fi

  if [[ "$file" == "/etc/sudoers.d/mintdrivers" ]]; then
    continue
  fi

  if [[ "$file" == "/etc/sudoers.d/mintupdate" ]]; then
    continue
  fi

  if [[ "$file" == "/etc/sudoers.d/README" ]]; then
    continue
  fi

  if [[ "$file" == "/etc/sudoers.d/zfs" ]]; then
    continue
  fi

  if cat "$file" | grep 'NOPASSWD'; then
    echo Removing "$file"
    sudo rm $file
  fi
  
done

# Give user a password
sudo awk -F: '$3 >= 1000 {print}' /etc/passwd | awk -F: '$3 != 65534 {print $1}' > /tmp/human.txt

OIFS="$IFS"

IFS=$','

humanarray=($(cat /tmp/human.txt))

IFS="$OIFS"

echo "" > /tmp/blank.txt

for u in "${humanarray[@]}"; do
  sudo cat /etc/shadow | grep "$u" | awk -F: '{print $2}' > /tmp/passwd.txt
  
  if [[ $(diff /tmp/blank.txt /tmp/passwd.txt) ]]; then
    continue
  else
    echo "CyberPatriot123!" | sudo passwd "$u" --stdin
    echo Gave "$u" password CyberPatriot123!
  fi
  
done
