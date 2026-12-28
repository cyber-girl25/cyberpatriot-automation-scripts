#!/usr/bin/env bash

# Ensure password expiration is configured

sudo sed -i '/^PASS_MAX_DAYS/c PASS_MAX_DAYS 90' /etc/login.defs

awk -F: '$3 >= 1000 && $1 != "nobody" {print $1}' /etc/passwd > /tmp/human_users.txt

OIFS="$IFS"

IFS=$'\r\n'

human_users_array=($(cat /tmp/human_users.txt))

IFS="$OIFS"

for h in "${human_users_array[@]}"; do
  chage --maxdays 90 "$h"
done

# Ensure minimum password days is configured

sudo sed -i '/^PASS_MIN_DAYS/c PASS_MIN_DAYS 3' /etc/login.defs

for h in "${human_users_array[@]}"; do
  chage --mindays 3 "$h"
done

# Ensure password expiration warning days is configured

sudo sed -i '/^PASS_WARN_AGE/c PASS_WARN_AGE 10' /etc/login.defs

for h in "${human_users_array[@]}"; do
  chage --warndays 10 "$h"
done

# Ensure strong password hashing algorithm is configured

sudo sed -i '/^ENCRYPT_METHOD/c ENCRYPT_METHOD YESCRYPT' /etc/login.defs

# Ensure inactive password lock is configured

useradd -D -f 45

for h in "${human_users_array[@]}"; do
  chage --inactive 45 "$h"
done
