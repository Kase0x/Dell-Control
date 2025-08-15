#!/bin/bash
source /scripts/control.txt
#echo $STARTUP

if (($PCSTARTUP == 1))
then
echo "Starting PC server"
curl -X POST -k -u $2:$3 https://$1/api/atx/power?action=on
else
echo "PC Startup is disabled."
fi