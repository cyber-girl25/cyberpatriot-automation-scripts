#!/usr/bin/env bash

# Ensure dccp kernel module is not available

modprobe -r dccp 2>/dev/null
rmmod dccp 2>/dev/null

printf '\n%s\n' "install dccp /bin/false" >> /etc/modprobe.d/60-dccp.conf

printf '\n%s\n' "blacklist dccp" >> /etc/modprobe.d/60-dccp.conf

# Ensure tipc kernel module is not available

modprobe -r tipc 2>/dev/null
rmmod tipc 2>/dev/null

printf '\n%s\n' "install tipc /bin/false" >> /etc/modprobe.d/60-tipc.conf

printf '\n%s\n' "blacklist tipc" >> /etc/modprobe.d/60-tipc.conf

# Ensure rds kernel module is not available

modprobe -r rds 2>/dev/null
rmmod rds 2>/dev/null

printf '\n%s\n' "install rds /bin/false" >> /etc/modprobe.d/60-rds.conf

printf '\n%s\n' "blacklist rds" >> /etc/modprobe.d/60-rds.conf

# Ensure sctp kernel module is not available

modprobe -r sctp 2>/dev/null
rmmod sctp 2>/dev/null

printf '\n%s\n' "install sctp /bin/false" >> /etc/modprobe.d/60-sctp.conf

printf '\n%s\n' "blacklist sctp" >> /etc/modprobe.d/60-sctp.conf
