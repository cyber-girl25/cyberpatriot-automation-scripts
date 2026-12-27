#!/usr/bin/env bash

# Ensure cramfs kernel module is not available

modprobe -r cramfs 2>/dev/null
rmmod cramfs 2>/dev/null

printf '%s\n' "" "install cramfs /bin/false" >> /etc/modprobe.d/60-cramfs.conf

printf '%s\n' "" "blacklist cramfs" >> /etc/modprobe.d/60-cramfs.conf

# Ensure freevxfs kernel module is not available

modprobe -r freevxfs 2>/dev/null
rmmod freevxfs 2>/dev/null

printf '%s\n' "" "install freevxfs /bin/false" >> /etc/modprobe.d/60-freevxfs.conf

printf '%s\n' "" "blacklist freevxfs" >> /etc/modprobe.d/60-freevxfs.conf

# Ensure hfs kernel module is not available

modprobe -r hfs 2>/dev/null
rmmod hfs 2>/dev/null

printf '%s\n' "" "install hfs /bin/false" >> /etc/modprobe.d/60-hfs.conf

printf '%s\n' "" "blacklist hfs" >> /etc/modprobe.d/60-hfs.conf

# Ensure hfsplus kernel module is not available

modprobe -r hfsplus 2>/dev/null
rmmod hfsplus 2>/dev/null

printf '%s\n' "" "install hfsplus /bin/false" >> /etc/modprobe.d/60-hfsplus.conf

printf '%s\n' "" "blacklist hfsplus" >> /etc/modprobe.d/60-hfsplus.conf

# Ensure jffs2 kernel module is not available

modprobe -r jffs2 2>/dev/null
rmmod jffs2 2>/dev/null

printf '%s\n' "" "install jffs2 /bin/false" >> /etc/modprobe.d/60-jffs2.conf

printf '%s\n' "" "blacklist jffs2" >> /etc/modprobe.d/60-jffs2.conf

# Ensure squashfs kernel module is not available

modprobe -r squashfs 2>/dev/null
rmmod squashfs 2>/dev/null

printf '%s\n' "" "install squashfs /bin/false" >> /etc/modprobe.d/60-squashfs.conf

printf '%s\n' "" "blacklist squashfs" >> /etc/modprobe.d/60-squashfs.conf
