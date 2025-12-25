#!/bin/bash
BATTERY=$(cat /sys/class/power_supply/BAT1/capacity)

case $1 in
    number)
        echo $BATTERY
        ;;
    class)
        if [ $BATTERY -gt 50 ]; then
            echo "good"
        elif [ $BATTERY -gt 20 ]; then
            echo "medium"
        else
            echo "low"
        fi
        ;;
esac

# Notify at 25%
if [ $BATTERY -le 25 ]; then
    notify-send -u critical -t 5000 "Battery Low" "Battery at ${BATTERY}%. Time to charge!"
fi
