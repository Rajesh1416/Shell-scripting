#!/bin/bash

read -p "enter the service name:: " s

final=$(systemctl status $s | awk 'NR==3 {print $2}')

echo "$final"



