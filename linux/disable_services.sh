#!/usr/bin/env bash

# Nginx service has been disabled or removed
while true; do
    read -p "Disable nginx? " yn
    case $yn in
        [Yy]* ) sudo systemctl disable --now nginx; break;;
        [Nn]* ) exit;;
        * ) echo "Please answer yes or no.";;
    esac
done
