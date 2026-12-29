#!/bin/bash

echo "ALL VARIABLES PASSED TO THE SCRIPT ARE: $@"
echo " NO OF VARIABLES PASSED THROUGH THE SCRIPT $#"

echo "FIRST VARIABLE PASSED TO THE SCRIPT IS: $1"
echo "SECOND VARIABLE PASSED TO THE SCRIPT IS: $2"
echo "WHO IS RUNNING THIS : $USER" 
echo "script name is: $0"
echo "which directory : $PWD"
echo "home directory : $HOME"
echo "PID of the event: $$"
sleep 50 &
echo "PID of the background process: $!"
wait $!
echo "line number of the script: $LINENO"
echo "script excuted in : $SECONDS seconds"
echo "random number generated : $RANDOM"
echo $?