#!/usr/bin/env bash

# The system automatically checks for updates daily
while true; do
    read -p "The system automatically checks for updates daily **[debian version}**? [y/n] " yn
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

