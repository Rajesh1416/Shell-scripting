#!/bin/bash

read -p "enter the service name:: " s

final=$(systemctl status $s | awk 'NR==3 {print $2}')
#final=$(systemctl is-active "$s")

if [ "$final" -eq "active" ];then
    echo "The service is running"
else
    echo "The service is not running"
fi



