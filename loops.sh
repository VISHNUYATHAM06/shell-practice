#!/bin/bash

USERID=$(id -u)
LOGS_DIR=/home/ec2-user/shell_logs
LOGS_FILE="$LOGS_DIR/$0.log"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

if [ $USERID -ne 0 ]; then
    echo "PLEASE RUN THIS SCRIPT WITH ROOT ACCESS"
    exit 1
fi

VALIDATE() {
        if [ $2 -ne 0 ]; then
            echo "$TIMESTAMP [ERROR] Installing $1 is ... FAILED" | tee -a $LOGS_FILE
            exit 1
        else 
            echo "$TIMESTAMP [INFO] Installing } $1 is ... SUCCESS " | tee -a $LOGS_FILE
        fi
}

for package in $@
do 
    echo "$TIMESTAMP [INFO] Installing $package"
    dnf list installed $package &>> $LOGS_FILE
    if [ $? -ne 0 ]; then
        dnf install $package -y &>> $LOGS_FILE
        VALIDATE "Installing $package " $?
    else
        echo "$TIMESTAMP [INFO] $package already installed .. Skipping "
    fi
done