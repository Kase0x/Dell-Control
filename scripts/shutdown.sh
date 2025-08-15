#!/bin/bash
source /scripts/control.txt

if (($SHUTDOWN == 1 ))
    then
        echo "Shutting down server"
        
        ipmitool -H $1 -I lanplus -U $2 -P $3 chassis power soft
    else
        echo "Server shutdown disabled"
fi
