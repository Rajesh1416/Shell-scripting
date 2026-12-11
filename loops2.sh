#!/bin/bash

USERID=$(id -u)
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

logpath="/var/log/practice.log"

if [ $USERID -ne 0 ]; then
    echo -e  " $R Error $N :: please login in root access"
    exit 1
fi

validate(){
    if [ "$1" -ne 0 ]; then
        echo -e "Installing $2 is failure" | tee -a $logpath
        exit 1
    else
        echo -e "Installing $2 is successful" | tee -a $logpath
    fi
}


for package in "$@"
do
    dnf list installed $package &>>$logpath
    if [ $? -ne 0 ]; then
        dnf install $package -y &>> $logpath
        validate $? "$package"
    else
        echo -e "$package already installed ... $Y SKIPPING $N"
    fi
done
