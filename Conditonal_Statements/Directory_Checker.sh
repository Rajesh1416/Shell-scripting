#!/bin/bash

read -p "Enter the path:: " a
path=$a
cd $path

if [ $? -eq 0 ];then
    echo "The given path is an directory"
else
    echo "The given path is a file"
fi



