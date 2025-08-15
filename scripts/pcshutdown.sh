#!/bin/bash
source /scripts/control.txt

if (($PCSHUTDOWN == 1 ))
    then
        echo "Shutting down PC server"
        
        curl -X POST -k -u $2:$3 https://$1/api/atx/power?action=off
    else
        echo "PC Server shutdown disabled"
fi
