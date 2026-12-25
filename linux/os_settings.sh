#!/usr/bin/env bash

# Insecure permissions on shadow file fixed
sudo chmod 640 /etc/shadow

# Root password is no longer blank
sudo passwd -l root
