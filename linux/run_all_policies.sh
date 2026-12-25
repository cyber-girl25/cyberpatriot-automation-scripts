#!/usr/bin/env bash

sudo chmod +x account_policy.sh
sudo chmod +x defensive_countermeasures.sh
sudo chmod +x disable_services.sh
sudo chmod +x local_policy.sh
sudo chmod +x os_settings.sh
sudo chmod +x os_updates.sh
sudo chmod +x policy_violation.sh
sudo chmod +x user_auditing.sh

sudo ./account_policy.sh
sudo ./defensive_countermeasures.sh
sudo ./local_policy.sh
sudo ./os_settings.sh
sudo ./os_updates.sh
sudo ./policy_violation.sh
sudo ./user_auditing.sh
sudo ./disable_services.sh
