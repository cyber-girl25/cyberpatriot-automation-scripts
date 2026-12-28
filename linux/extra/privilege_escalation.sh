#!/usr/bin/env bash

# Ensure sudo is installed

apt install sudo

# Ensure access to the su command is restricted

groupadd sugroup

printf "auth required pam_wheel.so use_uid group=sugroup" >> /etc/pam.d/su
