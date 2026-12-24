#!/usr/bin/env bash

# A minimum password length is required
sudo sed -i '/pam_unix/s/$/ minlen=14/' /etc/pam.d/common-password

# Previous passwords are remembered
sudo sed -i '/pam_unix/s/$/ remember=5/' /etc/pam.d/common-password
