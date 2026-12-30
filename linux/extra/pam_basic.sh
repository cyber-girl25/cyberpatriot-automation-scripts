#!/usr/bin/env bash

# Ensure latest version of pam is installed

apt install libpam-runtime

# Ensure latest version of libpam-modules is installed

apt install libpam-modules

# Ensure latest version of libpam-pwquality is installed

apt install libpam-pwquality

# Ensure pam_unix module is enabled

pam-auth-update --enable unix

# Ensure pam_pwquality module is enabled

{
 arr=('Name: Pwquality password strength checking' 'Default: yes'
'Priority: 1024' 'Conflicts: cracklib' 'Password-Type: Primary' 'Password:' '
requisite pam_pwquality.so retry=3')
 printf '%s\n' "${arr[@]}" > /usr/share/pam-configs/pwquality
}

pam-auth-update --enable pwquality

# Ensure pam_pwhistory module is enabled

{
 arr=('Name: pwhistory password history checking' 'Default: yes' 'Priority:
1024' 'Password-Type: Primary' 'Password:' ' requisite
pam_pwhistory.so remember=24 enforce_for_root use_authtok')
 printf '%s\n' "${arr[@]}" > /usr/share/pam-configs/pwhistory
}

pam-auth-update --enable pwhistory

# 
