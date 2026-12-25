#!/usr/bin/env bash

# Address space layout randomization enabled
sudo sed -i '/^kernel.randomize_va_space/c kernel.randomize_va_space=2' /etc/sysctl.conf
sudo sysctl --system

# IPv4 TCP SYN cookies have been enabled
sudo sed -i '/net.ipv4.tcp_syncookies/cnet.ipv4.tcp_syncookies=1' /etc/sysctl.conf
sudo sysctl --system

# IPv4 TIME-WAIT assassination protection enabled
sudo sysctl -w net.ipv4.tcp_rfc1337=1
sudo sysctl --system

# IPv4 forwarding has been disabled
sudo sed -i '/net.ipv4.ip_forward/cnet.ipv4.ip_forward=0' /etc/sysctl.conf
sudo sysctl --system
