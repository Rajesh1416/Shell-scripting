#!/bin/bash

read -p "Enter the path: " a

if [ -d "$a" ]; then
    echo "The given path is a directory"

elif [ -f "$a" ]; then
    echo "The given path is a file"

else
    echo "The given path does not exist"
fi


#-d	Checks whether it is a directory
#-f	Checks whether it is a regular file
#-e	Checks whether the path exists
#-r	Checks read permission
#-w	Checks write permission
#-x	Checks execute permission
