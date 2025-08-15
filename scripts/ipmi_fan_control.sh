#!/bin/bash
#
#DATE=$(date +%Y-%m-%d-%H%M%S)
#echo "$DATE"
#
source /scripts/control.txt
#echo $FANCONTROL
if (($FANCONTROL == 1))
    then
        IDRACIP=$1
        IDRACUSER=$4
        IDRACPASSWORD=$5
        STATICSPEEDBASE16="0x0f"
        SENSORNAME="0Eh"
        TEMPTHRESHOLD="60"
        #
        T=$(ipmitool -I lanplus -H $IDRACIP -U $IDRACUSER -P $IDRACPASSWORD sdr type temperature | grep $SENSORNAME | cut -d"|" -f5 | cut -d" " -f2)
        # T=$(ipmitool -I lanplus -H $IDRACIP2 -U $IDRACUSER -P $IDRACPASSWORD sdr type temperature | grep $SENSORNAME2 | cut -d"|" -f5 | cut -d" " -f2 | grep -v "Disabled")
        #echo "$IDRACIP: Readings - $T (Current)"
        TEMPHIGH=$2
        TEMPLOW=$3
        #
        #2>/dev/null
        if ! [[  $T == $T ]] 2> /dev/null ; then
            echo "Server is currently shutdown."
            else 
            if [[ $T -gt $TEMPHIGH ]]
              then
                echo "$IDRACIP: Readings - $T (Current). Temp above $TEMPHIGH (High Threshold). Automatic fan control enabled."
                ipmitool -I lanplus -H $IDRACIP -U $IDRACUSER -P $IDRACPASSWORD raw 0x30 0x30 0x01 0x01 >/dev/null
              elif [[ $T -lt $TEMPLOW ]]
              then
                echo "$IDRACIP: Readings - $T (Current). Temp below $TEMPLOW (Low Treshold). Static fan speed set."
                ipmitool -I lanplus -H $IDRACIP -U $IDRACUSER -P $IDRACPASSWORD raw 0x30 0x30 0x01 0x00 >/dev/null
                ipmitool -I lanplus -H $IDRACIP -U $IDRACUSER -P $IDRACPASSWORD raw 0x30 0x30 0x02 0xff $STATICSPEEDBASE16 >/dev/null
              else
                echo "$IDRACIP: Readings - $T (Current). No action taken. If temp reaches $TEMPHIGH, dynamic fan control is enabled."
            fi
        fi
    else 
        echo "Fan control is disabled"
fi
#https://docs.oracle.com/cd/E19273-01/html/821-0243/gixvt.html
#ipmitool -H 1.2.3.4 -v -I lanplus -U username -P userpassword chassis power on
#ipmitool -H 1.2.3.4 -v -I lanplus -U username -P userpassword chassis power soft