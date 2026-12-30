#!/bin/bash

USERID=$(id -u)
LOGS_DIR=/home/ec2-user/shell_logs
LOGS_FILE="$LOG_DIR $0.log"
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
    echo -e "$TIMESTAMP $B [INFO] $N $1 $R REMOVEING $N IS .. $G SUCCESSFUL $N"
    else
    echo -e "$TIMESTAMP $B [INFO] $R [ERROR] $1 $R REMOVEING IS .. $R UNSUCESSFULL $N"
    fi
    }

for package in $@
do 
    echo -e "$TIMESTAMP $B [INFO] $N TRYING TO $R REMOVE $C $package $N"
    dnf  list installed $package &>> $LOGS_FILE
    if [ $? -ne 0 ]; then
    echo -e " $TIMESTAMP $B [INFO]$N ALREADY REMOVED ... $Y SKIPPING $N"
    else 
    echo -e "$TIMESTAMP $B [INFO] $R REMOVEING $N $C $package"]
    dnf remove $package -y &>> $LOGS_FILE
    VALIDATE $package $?
    fi
done
