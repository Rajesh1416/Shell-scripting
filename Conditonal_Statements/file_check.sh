#!/bin/bash

echo "Enter the file name"
read File

if [ -e "$File" ]; then
    echo "The file exists"
else
    echo "The file doesn't exist"
fi