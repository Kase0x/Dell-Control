#!/bin/bash
source /scripts/control.txt
#echo $STARTUP

if (($STARTUP == 1))
then
echo "Starting server"
ipmitool -H $1 -I lanplus -U $2 -P $3 chassis power on
else
echo "Startup is disabled."
fi