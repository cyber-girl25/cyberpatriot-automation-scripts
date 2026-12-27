#!/usr/bin/env bash

# Ensure nis client is not installed

while true; do
    read -p "Uninstall nis client? [y/n] " yn
    case $yn in
        [Yy]* ) apt purge nis; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure rsh client is not installed

while true; do
    read -p "Uninstall rsh client? [y/n] " yn
    case $yn in
        [Yy]* ) apt purge rsh-redone-client; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure talk client is not installed

while true; do
    read -p "Uninstall talk client? [y/n] " yn
    case $yn in
        [Yy]* ) apt purge talk; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure telnet client is not installed

while true; do
    read -p "Uninstall telnet client? [y/n] " yn
    case $yn in
        [Yy]* ) apt purge telnet; apt purge inetutils-telnet; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure ldap client is not installed

while true; do
    read -p "Uninstall ldap client? [y/n] " yn
    case $yn in
        [Yy]* ) apt purge ldap-utils; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure ftp client is not installed

while true; do
    read -p "Uninstall ftp client? [y/n] " yn
    case $yn in
        [Yy]* ) apt purge ftp; apt purge tnftp; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done
