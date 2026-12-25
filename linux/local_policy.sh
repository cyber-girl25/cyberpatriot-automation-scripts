#!/usr/bin/env bash

# Address space layout randomization enabled
sudo sed -i "s/ kernel.randomize_va_space*/kernel.randomize_va_space=2/g" /etc/sysctl.conf
sudo sysctl --system
