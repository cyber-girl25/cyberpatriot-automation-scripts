#!/usr/bin/env bash

# Ensure cron daemon is enabled and active

systemctl unmask "$(systemctl list-unit-files | awk '$1~/^crond?\.service/{print $1}')"
systemctl --now enable "$(systemctl list-unit-files | awk '$1~/^crond?\.service/{print $1}')"

# Ensure access to /etc/crontab is configured

chown root:root /etc/crontab
chmod og-rwx /etc/crontab

# Ensure access to /etc/cron.hourly is configured

chown root:root /etc/cron.hourly/
chmod og-rwx /etc/cron.hourly/

# Ensure access to /etc/cron.daily is configured

chown root:root /etc/cron.daily/
chmod og-rwx /etc/cron.daily/

# Ensure access to /etc/cron.weekly is configured

chown root:root /etc/cron.weekly/
chmod og-rwx /etc/cron.weekly/

# Ensure access to /etc/cron.monthly is configured

chown root:root /etc/cron.monthly/
chmod og-rwx /etc/cron.monthly/

# Ensure access to /etc/cron.yearly is configured

chown root:root /etc/cron.yearly/
chmod og-rwx /etc/cron.yearly/

# Ensure access to /etc/cron.d is configured

chown root:root /etc/cron.d/
chmod og-rwx /etc/cron.d/

# Ensure access to crontab is configured

{
 [ ! -e "/etc/cron.allow" ] && touch /etc/cron.allow
 chmod u-x,g-wx,o-rwx /etc/cron.allow
 if grep -Pq -- '^\h*crontab\:' /etc/group; then
 chown root:crontab /etc/cron.allow
 else
 chown root:root /etc/cron.allow
 fi
}

{
 if [ -e "/etc/cron.deny" ]; then
 chmod u-x,g-wx,o-rwx /etc/cron.deny
 if grep -Pq -- '^\h*crontab\:' /etc/group; then
 chown root:crontab /etc/cron.deny
 else
 chown root:root /etc/cron.deny
 fi
 fi
}
