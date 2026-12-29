#!/bin/bash

USERID=$(id -u)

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

dnf list installed mysql

if [ $? -eq 0 ]; then
        echo "MYSQL IS ALREADY INSTALLED"
    exit 1
else
    echo "installing MYSQL "
dnf install mysql -y
VALIDATE MySQL $?
fi

dnf list installed nginx

if [ $? -eq 0 ]; then
        echo "nginx IS ALREADY INSTALLED"
    exit 1
else
    echo "installing nginx "
dnf install nginx -y
VALIDATE nginx $?

fi