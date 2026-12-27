#!/usr/bin/env bash

echo "Do not stop bluetooth if it is a dependency. If it is, check CIS benchmarks for remediation"

while true; do
    read -p "Remove bluetooth services? [y/n] " yn
    case $yn in
        [Yy]* ) systemctl stop bluetooth.service; apt purge bluez; break;;
        [Nn]* ) break;;
        * ) echo "Please answer yes or no.";;
    esac
done
