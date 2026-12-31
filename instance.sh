#!/bin/bash

# check weather aws is connected or not then 
# instance name
# image id 
# t3.micro
# here is your instance ID:

# read -r -p "Enter instance name: " name
# read -r -p "Enter AMI ID: " ami
# read -r -p "Enter security group ID: " sg

# echo "Instance name: $name"
# echo "AMI ID: $ami"
# echo "Security group: $sg"

LOGS_DIR=/home/ec2-user/shell_logs
LOGS_FILE="$LOGS_DIR/$0.log"

aws sts get-caller-identity
if [ $? -eq 0 ]; then
    echo "AWS IS CONNECTED"
else
    echo "ERROR please configure your aws cli"
fi

