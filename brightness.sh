#!/bin/bash

# Define the notification ID to replace the previous notification (avoids notification spam)
# Use a unique ID for brightness, e.g., 2593
notification_id=2593

# Change brightness using light utility
case "$1" in
    up)
        light -A 1
        ;;
    down)
        light -U 1
        ;;
esac

current_brightness=$(light -G | cut -d. -f1)
dunstify "Brightness: $current_brightness%" -h int:value:"$current_brightness" -r "$notification_id" --icon=display-brightness

