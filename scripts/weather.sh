#!/bin/bash
# Source .env if it exists
[ -f ~/.config/eww/.env ] && source ~/.config/eww/.env

# Get your own API key from https://openweathermap.org/api
API_KEY="${OPENWEATHER_API_KEY:-YOUR_API_KEY_HERE}"
LAT="${WEATHER_LAT:-48.9333}"
LON="${WEATHER_LON:-2.4167}"

# Get forecast for next 24 hours
FORECAST=$(curl -s "https://api.openweathermap.org/data/2.5/forecast?lat=${LAT}&lon=${LON}&appid=${API_KEY}&units=metric&cnt=8")

case $1 in
    temp)
        # Get min and max temp from next 24h (8 x 3-hour forecasts)
        MIN=$(echo $FORECAST | jq '[.list[].main.temp] | min | floor')
        MAX=$(echo $FORECAST | jq '[.list[].main.temp] | max | floor')
        echo "${MIN} to ${MAX}"
        ;;
    feels)
        # Get min and max feels_like from next 24h
        MIN=$(echo $FORECAST | jq '[.list[].main.feels_like] | min | floor')
        MAX=$(echo $FORECAST | jq '[.list[].main.feels_like] | max | floor')
        echo "${MIN} to ${MAX}"
        ;;
    warnings)
        # Check if umbrella needed (rain > 2.5mm/h in any period)
        MAX_RAIN=$(echo $FORECAST | jq '[.list[].rain."3h" // 0] | max')
        UMBRELLA=false
        if (( $(echo "$MAX_RAIN > 7.5" | bc -l) )); then  # 2.5mm/h * 3h
            UMBRELLA=true
        fi

        # Check if wind layer needed (> 4.5 m/s in any period)
        MAX_WIND=$(echo $FORECAST | jq '[.list[].wind.speed] | max')
        WINDY=false
        if (( $(echo "$MAX_WIND > 4.5" | bc -l) )); then
            WINDY=true
        fi

        WARNINGS=""
        if [ "$UMBRELLA" = true ]; then
            WARNINGS="☂️ Umbrella needed"
        fi

        if [ "$WINDY" = true ]; then
            [ -n "$WARNINGS" ] && WARNINGS="$WARNINGS | "
            WARNINGS="${WARNINGS}🧥 Wind layer"
        fi

        [ -z "$WARNINGS" ] && WARNINGS="All good ✨"
        echo $WARNINGS
        ;;
esac
