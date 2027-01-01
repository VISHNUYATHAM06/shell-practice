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

aws sts get-caller-identity &>> $LOGS_FILE
if [ $? -eq 0 ]; then
    echo "AWS IS CONNECTED"
else
    echo "ERROR please configure your aws cli"
    exit 1
fi
INSTANCE () {
read -r -p "ENTER INSTANCE NAME: " name
read -r -p "ENTER IMAGE ID ALONG AMI ID: " ami
read -r -p "ENTER INSTANCE TYPE: " it
read -r -p "ENTER SECURITY GROUP NAME: " sg

}

aws ec2 run-instances \
--image-id "$ami" \
--instance-type "$it" \
--security-groups "$sg" \
--tag-specifications "ResourceType=instance,Tags=[{Key=Name,Value=$name}]" \
--query 'Instances[0].InstanceId' \
--output text

if [ $? -eq 0 ]; then
echo " SUCCESSFUL"
else
echo " FAILED "
fi