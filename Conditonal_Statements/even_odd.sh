#!/bin/bash
echo "Please enter the number"
read Number
Number=$1
 if [ $(($Number%2)) -eq 0 ]; then
    echo "The given "$Number" is Even"
else
    echo "The given "$Number" is Odd"
 fi