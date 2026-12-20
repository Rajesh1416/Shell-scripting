#!/bin/bash

total=$(df -h --total | awk '/total/ {print $2}')
echo $total

