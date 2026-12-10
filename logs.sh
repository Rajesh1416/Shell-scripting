#!/bin/bash
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

logpath = "/var/log/practice.log"

user=$(id -u)

if [ $user -ne 0 ]; then
    echo -e " $R Error $N :: ;login with root access"
    exit 1
fi

validate(){
    if [ $1 -ne 0 ]; then
        echo -e "Error installation of $2 is $R failure $N" | tee -a $logpath
    else
        echo -e  "Error installation of $2 is success $N "| tee -a $logpath
    fi
}

dnf list installed mysql &>>$logpath
if [ $? -ne 0 ]; then
    dnf install nginx -y &>>$logpath
    validate $? "nginx"

else
    echo -e "nginx  $R already exists $N "
fi
