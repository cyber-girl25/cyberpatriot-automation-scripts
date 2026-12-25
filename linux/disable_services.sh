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

# The POP3 service has been disabled or removed
while true; do
    read -p "Disable the POP3 service? [y/n] " yn
    case $yn in
        [Yy]* ) sudo systemctl disable --now dovecot.service; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# FTP service has been disabled or removed
while true; do
    read -p "Disable FTP service? [y/n] " yn
    case $yn in
        [Yy]* ) sudo systemctl disable --now vsftpd; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Apache2 service has been disabled or removed
while true; do
    read -p "Disable Apache2 service? [y/n] " yn
    case $yn in
        [Yy]* ) sudo systemctl disable --now apache2; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done
