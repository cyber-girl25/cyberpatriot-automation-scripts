#!/usr/bin/env bash

# Address space layout randomization enabled
sudo sed -i '/^kernel.randomize_va_space/c kernel.randomize_va_space=2' /etc/sysctl.conf
sudo sysctl --system

# IPv4 TCP SYN cookies have been enabled
sudo sed -i '/^net.ipv4.tcp_syncookies/c net.ipv4.tcp_syncookies=1' /etc/sysctl.conf
sudo sysctl --system
