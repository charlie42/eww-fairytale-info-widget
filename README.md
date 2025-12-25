# EWW Info Widget

A whimsical fairytale-style info widget for eww that displays time, battery, keyboard layout, and weather.

## Features

- Large clock display with playful typography
- Color-coded battery indicator (green/yellow/red)
- Current keyboard layout display
- Weather information with feels-like temperature
- Weather warnings for wind and rain conditions
- Auto-fades out after showing briefly
- Cute decorative separators (─── ❦ ───)

## Setup

1. Install [eww](https://github.com/elkowar/eww)
2. Copy this config to `~/.config/eww/`
3. Make scripts executable:
   ```bash
   chmod +x ~/.config/eww/scripts/*.sh
   ```
4. Set up keyboard shortcut (Alt+Shift+T):
   - System Settings → Shortcuts → Custom Shortcuts
   - Command: `~/.config/eww/scripts/toggle.sh`

## Requirements

- `setxkbmap` for keyboard layout detection
- Battery info at `/sys/class/power_supply/BAT1/`
- OpenWeatherMap API key (get one at https://openweathermap.org/api)
- `jq` and `curl` for weather data

## Configuration

1. Copy `.env.example` to `.env`
2. Add your OpenWeatherMap API key and coordinates to `.env`
3. Source the env file before launching eww, or add to your shell startup:
   ```bash
   source ~/.config/eww/.env
   ```

## Usage

Toggle the widget with:
```bash
~/.config/eww/scripts/toggle.sh
```

Or use the keyboard shortcut Alt+Shift+T
