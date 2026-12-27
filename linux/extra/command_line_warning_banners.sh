#!/usr/bin/env bash

# Ensure /etc/issue is configured

echo "Authorized users only. All activity may be monitored and reported." > /etc/issue

# Ensure /etc/issue.net is configured

echo "Authorized users only. All activity may be monitored and reported." > /etc/issue.net

# Ensure access to /etc/motd is configured

chown root:root $(readlink -e /etc/motd)
chmod u-x,go-wx $(readlink -e /etc/motd)

# Ensure access to /etc/issue is configured

chown root:root $(readlink -e /etc/issue)
chmod u-x,go-wx $(readlink -e /etc/issue)

# Ensure access to /etc/issue.net is configured

chown root:root $(readlink -e /etc/issue.net)
chmod u-x,go-wx $(readlink -e /etc/issue.net)
