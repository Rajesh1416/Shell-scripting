#!/bin/bash
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"


userid=$(id -u)

if [ $userid -ne 0 ]; then
    echo -e " $R Error $N:: please login with root access"
    exit 1
fi

validate(){
    if [ $1 -ne 0 ]; then
        echo -e "Installing $2 is $R failure $N"
        exit 1
    else
        echo -e "Installing $2 is $G Successful $N"
    fi
}

dnf list installed nginx
if [ $? -ne 0 ]; then
    dnf install nginx -y
    validate $? "Nginx"
else
    echo -e  "Nginx already exist ... $Y SKIPPING $N"
fi

dnf list installed python3
if [ $? -ne 0 ]; then
    dnf install python3 -y
    validate $? "python3"
else
     echo -e  "Python3 already exist ... $Y SKIPPING $N" 
fi