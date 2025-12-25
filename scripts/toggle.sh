#!/bin/bash
if eww active-windows | grep -q "info"; then
    eww close info
else
    eww open info
    (sleep 0.8 && eww close info) &
fi
