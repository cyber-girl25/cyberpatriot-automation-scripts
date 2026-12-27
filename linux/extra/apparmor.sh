#!/usr/bin/env bash

# Ensure the apparmor packages are installed

apt install apparmor apparmor-utils

# Ensure all AppArmor Profiles are not disabled and enforcing

aa-enforce /etc/apparmor.d/*
