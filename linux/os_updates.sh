#!/usr/bin/env bash

# The system automatically checks for updates daily
while true; do
    read -p "The system automatically checks for updates daily **[debian version}** [y/n] " yn
    case $yn in
        [Yy]* ) 
        {
 arr=('APT::Periodic::Update-Package-Lists "1";')
 sudo printf '%s\n' "${arr[@]}" >> /etc/apt/apt.conf.d/20auto-upgrades
}; break
        ;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Install updates from important security updates
while true; do
    read -p "Install updates from important security updates **[debian version}** [y/n] " yn
    case $yn in
        [Yy]* ) 
        {
 arr=('deb https://deb.debian.org/debian bookworm main' 'deb https://deb.debian.org/debian bookworm-updates main' 'deb https://security.debian.org/debian-security bookworm-security main')
 sudo printf '%s\n' "${arr[@]}" >> /etc/apt/sources.list
}; break
        ;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

sudo apt update && sudo apt upgrade -y
