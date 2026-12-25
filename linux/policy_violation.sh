#!/usr/bin/env bash

# Prohibited software doona and xproble removed
sudo apt purge -y doona xprobe

# Prohibited software AisleRiot removed
sudo apt purge aisleriot
sudo apt autoremove -y

# Prohibited software Wireshark removed
sudo apt purge -y wireshark* aisleriot*
