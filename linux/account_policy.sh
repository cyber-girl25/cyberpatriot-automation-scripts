#!/usr/bin/env bash

# A minimum password length is required
sudo sed -i '/pam_unix/s/$/ minlen=14/' /etc/pam.d/common-password

# Previous passwords are remembered
sudo sed -i '/pam_unix/s/$/ remember=5/' /etc/pam.d/common-password

# An account lockout policy is configured
sudo touch /usr/share/pam-configs/faillock

{
 arr=('Name: Lockout on failed logins' 'Default: no' 'Priority: 0' 'Auth-Type: Primary' 'Auth:' '[default=die] pam_faillock.so authfail')
 sudo printf '%s\n' "${arr[@]}" > /usr/share/pam-configs/faillock
}

sudo touch /usr/share/pam-configs/faillock_reset

{
 arr=('Name: Reset lockout on success' 'Default: no' 'Priority: 0' 'Auth-Type: Additional' 'Auth:' 'required pam_faillock.so authsucc')
 sudo printf '%s\n' "${arr[@]}" > /usr/share/pam-configs/faillock_reset
}

sudo touch /usr/share/pam-configs/faillock_notify

{
 arr=('Name: Notify on account lockout' 'Default: no' 'Priority: 1024' 'Auth-Type: Primary' 'Auth:' 'requisite pam_faillock.so preauth')
 sudo printf '%s\n' "${arr[@]}" > /usr/share/pam-configs/faillock_notify
}

sudo pam-auth-update --enable faillock
sudo pam-auth-update --enable faillock_reset
sudo pam-auth-update --enable faillock_notify

# Null passwords do not authenticate
sudo sed -i '/pam_unix/s/nullok//' /etc/pam.d/common-auth

# A default minimum password age is set
sudo sed -i '/PASS_MIN_DAYS/cPASS_MIN_DAYS 2' /etc/login.defs
