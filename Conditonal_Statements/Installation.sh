#!/bin/bash

userid=$(id -u)

if [ $userid -ne 0 ]; then
    echo "Error:: please run with root access"
    exit 1
fi 

dnf install mysql-server -y

if [ $? -ne 0 ]; then
    echo "ERROR:: Installing MySQL is failure"
    exit 1
else
    echo "Installation successfull"
fi