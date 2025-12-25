#!/bin/bash
# Get your own API key from https://openweathermap.org/api
API_KEY="${OPENWEATHER_API_KEY:-YOUR_API_KEY_HERE}"
LAT="${WEATHER_LAT:-48.9333}"
LON="${WEATHER_LON:-2.4167}"

WEATHER_DATA=$(curl -s "https://api.openweathermap.org/data/2.5/weather?lat=${LAT}&lon=${LON}&appid=${API_KEY}&units=metric")

case $1 in
    temp)
        echo $WEATHER_DATA | jq -r '.main.temp | floor'
        ;;
    feels)
        echo $WEATHER_DATA | jq -r '.main.feels_like | floor'
        ;;
    warnings)
        RAIN=$(echo $WEATHER_DATA | jq -r '.rain."1h" // 0')
        WIND=$(echo $WEATHER_DATA | jq -r '.wind.speed')
        
        WARNINGS=""
        
        # Rain > 2.5mm/h is more than light drizzle
        if (( $(echo "$RAIN > 2.5" | bc -l) )); then
            WARNINGS="⚠️ Rain expected"
        fi
        
        # Wind > 5.5 m/s is stronger than light breeze
        if (( $(echo "$WIND > 5.5" | bc -l) )); then
            [ -n "$WARNINGS" ] && WARNINGS="$WARNINGS | "
            WARNINGS="${WARNINGS}💨 Windy"
        fi
        
        [ -z "$WARNINGS" ] && WARNINGS="All good"
        echo $WARNINGS
        ;;
esac
