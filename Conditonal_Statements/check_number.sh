#!/bin/bash

Number=$1
if [ "$Number" -gt 0 ]; then
    echo "Positive Number"
elif [ "$Number" -eq 0 ]; then
    echo "Zero"
else
    echo "Negitive number"
fi