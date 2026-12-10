#!/bin/bash

userid = $(id -u)

if [ $userid -ne 0 ]; then
    echo "Error:: login with root access"
    exit 1
fi

Validate(){
    if [ $1 -ne 0 ]; then
        echo "Error:: Installation $2 is failure"
        exit 1
    else
        echo "Error:: Installation is success"
    fi
}

dnf install nginx -y
Validate $? "Nginx"

dnf install python3 -y
Validate $? "python3"
