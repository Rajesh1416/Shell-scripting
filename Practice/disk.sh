#!/bin/bash

total=$(df -h --total | awk '/total/ {print $2}')
echo $total

available=$(df -h --total | awk '/total/ {print $3}')
echo "Total used:: $available"

