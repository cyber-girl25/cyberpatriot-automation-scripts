#!/usr/bin/env bash

# Nginx service has been disabled or removed
while true; do
    read -p "Disable Nginx service? [y/n] " yn
    case $yn in
        [Yy]* ) sudo systemctl disable --now nginx; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Squid proxy service has been disabled or removed
while true; do
    read -p "Disable Squid proxy service? [y/n] " yn
    case $yn in
        [Yy]* ) sudo systemctl disable --now squid; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done
