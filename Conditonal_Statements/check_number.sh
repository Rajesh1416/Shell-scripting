#!/bin/bash

Number=$1
if [$1 -gt 1]; then
    echo "Positive Number"
elif[$1 -eq 0]; then
    echo "Zero"
else
    echo "Negitive number"
if