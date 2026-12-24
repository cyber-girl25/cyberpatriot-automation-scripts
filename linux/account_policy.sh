#!/usr/bin/env bash

# A minimum password length is required
sudo sed -i '/pam_unix/s/$/ minlen=14/' /etc/pam.d/common-password
