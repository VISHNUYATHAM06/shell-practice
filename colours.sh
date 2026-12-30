#!/bin/bash

USERID=$(id -u)
LOGS_DIR=/home/ec2-user/shell_logs
LOGS_FILE="$LOGS_DIR/$0.log"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"
B="\e[34m"
C="\e[36m"
if [ $USERID -ne 0 ]; then
    echo -e "$TIMESTAMP PLEASE RUN THIS SCRIPT IN $R ROOT $N ACCESS $N"
    exit 1
fi

VALIDATE () {
    if [ $2 -eq 0 ]; then
    echo -e "$TIMESTAMP $B [INFO] $N $1 INSTALLATION IS .. $G SUCCESSFUL $N"
    else
    echo -e "$TIMESTAMP $R [ERROR] $N $1 INSTALLATION IS .. $R FAILED $N"
    fi
    }

for package in $@
do 
    echo -e "$TIMESTAMP $B [INFO] $N TRYING TO INSTALL $C $package  $N"
    dnf  list installed $package &>> $LOGS_FILE
    if [ $? -eq 0 ]; then
    echo -e " $TIMESTAMP $B [INFO]$N ALREDAY INSTALLED ... $Y SKIPPING $N"
    else 
    echo -e "$TIMESTAMP $B [INFO] $N INSTALLING $C $package $N"
    dnf install $package -y &>> $LOGS_FILE
    VALIDATE $C $package $N $?
    fi
done
