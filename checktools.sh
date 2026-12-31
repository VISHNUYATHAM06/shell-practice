#!/bin/bash

TIMESTAMP= date "+%Y-%m-%d %H:%M:%S"
R="\e[31m"
Y="\e[33m"
G="\e[32m"
N="\e[0m"

echo -e "$Y $TIMESTAMP $N"
df -h /
free -h
echo  -e " checking weather $G NGINX $N installed or not"
dnf list installed nginx &>> /home/ec2-user/shell_logs/checklish.sh.log
if [ $? -eq 0 ]; then
    echo -e "$G NGINX $N IS ALREADY INSTALLED "
else
    echo -e "$G NGINX $N IS NOT $R INSTALLED "
fi