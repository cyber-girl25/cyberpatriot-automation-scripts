#!/usr/bin/env bash

# Address space layout randomization enabled
sudo sed -i "*kernel.randomize_va_space*/s/*/kernel.randomize_va_space=2" /etc/sysctl.conf
sudo sysctl --system
