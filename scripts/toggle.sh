#!/bin/bash
if eww active-windows | grep -q "info"; then
    eww close info
else
    eww open info
fi
