#!/bin/bash
# Get current keyboard layout
LAYOUT=$(setxkbmap -query | grep layout | awk '{print $2}')
echo "⌨️  ${LAYOUT^^}"
