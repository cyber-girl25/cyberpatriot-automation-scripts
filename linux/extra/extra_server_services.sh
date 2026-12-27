#!/usr/bin/env bash

echo "Before stopping and purging ANY services, check if they are a dependency for ANYTHING. If they are, look at CIS document remediation"

# Ensure autofs services are not in use

while true; do
    read -p "Disable autofs services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop autofs.service; apt purge autofs; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure avahi daemon services are not in use

while true; do
    read -p "Disable avahi daemon services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop avahi-daemon.socket avahi-daemon.service; apt purge avahi-daemon; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure dhcp server services are not in use

while true; do
    read -p "Disable dhcp server services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop isc-dhcp-server.service isc-dhcp-server6.service; apt purge isc-dhcp-server; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure dns server services are not in use

while true; do
    read -p "Disable dns server services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop named.service; apt purge bind9; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure dnsmasq services are not in use

while true; do
    read -p "Disable dnsmasq services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop dnsmasq.service; apt purge dnsmasq; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure ldap server services are not in use

while true; do
    read -p "Disable ldap server services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop slapd.service; apt purge slapd; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure message access server services are not in use

while true; do
    read -p "Disable message access server services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop dovecot.socket dovecot.service; apt purge dovecot-imapd dovecot-pop3d; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure network file system services are not in use

while true; do
    read -p "Disable network file system services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop nfs-server.service; apt purge nfs-kernel-server; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure nis server services are not in use

while true; do
    read -p "Disable nis server services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop ypserv.service; apt purge ypserv; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure openssh server services are not in use

while true; do
    read -p "Disable openssh server services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop ssh.socket ssh.service; apt purge openssh-server; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure print server services are not in use

while true; do
    read -p "Disable print server services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop cups.socket cups.service; apt purge cups; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure rpcbind services are not in use

while true; do
    read -p "Disable rpcbind services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop rpcbind.socket rpcbind.service; apt purge rpcbind; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure rsync services are not in use

while true; do
    read -p "Disable rsync services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop rsync.service; apt purge rsync; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure samba file server services are not in use

while true; do
    read -p "Disable samba file server services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop smbd.service; apt purge samba; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure snmp services are not in use

while true; do
    read -p "Disable snmp services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop snmpd.service; apt purge snmpd; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure tftp server services are not in use

while true; do
    read -p "Disable tftp server services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop tftpd-hpa.service; apt purge tftpd-hpa; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure web proxy server services are not in use

while true; do
    read -p "Disable web proxy server services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop squid.service; apt purge squid; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure web server services are not in use

while true; do
    read -p "Disable web server services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop apache2.socket apache2.service; apt purge apache2; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure xinetd services are not in use

while true; do
    read -p "Disable xinetd services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop xinetd.service; apt purge xinetd; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done

# Ensure X window server services are not in use

while true; do
    read -p "Disable X window server services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop xinetd.service; apt purge xinetd; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done
