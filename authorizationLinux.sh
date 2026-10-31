#!/bin/bash

read -n 1 -p "Do you want to remove any unauthorized users? Y/N " usersPolicy
echo ""

if [ "$usersPolicy" = "Y" ]; then
    awk -F: '$3 >= 1000 && $3 < 65534 {print $1}' /etc/passwd
    echo "true"
else
    echo "false"
fi
