#!/bin/bash

LOGS_DIR=/home/ec2-user/shell_logs
LOGS_FILE="$LOGS_DIR/0$.log"


aws sts get-caller-identity &>> $LOGS_FILE

if [ $? -eq 0 ]; then
echo " AWS CONNECTED "
else 
echo "TRY CONNECTING AWS AND TRY AGAIN "
exit 1
fi

read -r -p "ENTER INSTANCE ID: " id

aws ec2 stop-instances --instance-ids "$id" $>> $LOGS_FILE

if [ $? -eq 0 ]; then
echo "INSTANCE STOPPED SUCCESSFULLY"
else
echo " FAILED TO STOP INSTANCES CHECK $LOGS_FILE"
exit 1
fi