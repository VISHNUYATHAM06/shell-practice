#!/bin/bash

USERID=$(id -u)

if [ $USERID -ne 0 ]; then
    echo "please run this in root access"
    exit 1
fi

dnf list installed mysql

if
    if [ $? -eq 0 ]; then
        echo "MYSQL IS ALREADY INSTALLED"
    else
    echo "installing MYSQL "
else

dnf install mysql -y

    if [ $? -ne 0 ]; then
        echo "MYSQL installation failed"
        exit 1
    else
        echo "MYSQL installation successful" 
    fi

    if [ $? -eq 0 ]; then
        mysql --version

    fi
fi