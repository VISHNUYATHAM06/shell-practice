#!/bin/bash

USERID=$(id -u)
LOGS_DIR=/home/ec2-user/shell_logs
LOGS_FILE="$LOGS_DIR/$0.log"

if [ $USERID -ne 0 ]; then
    echo "please run this in root access"
    exit 1
fi

VALIDATE(){
    if [ $2 -ne 0 ]; then
        echo "installing $1 is failed"
        exit 1
    else
        echo "installing $1 is ..... success"
    fi
}

dnf list installed mysql &>> $LOGS_FILE

if [ $? -eq 0 ]; then
        echo "MYSQL IS ALREADY INSTALLED"
else
    echo "installing MYSQL "
dnf install mysql -y &>> $LOGS_FILE
VALIDATE MySQL $?
fi

dnf list installed nginx &>> $LOGS_FILE

if [ $? -eq 0 ]; then
        echo "nginx IS ALREADY INSTALLED"
    exit 1
else
    echo "installing nginx "
dnf install nginx -y &>> $LOGS_FILE
VALIDATE nginx $?
fi