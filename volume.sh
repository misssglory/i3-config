#!/bin/bash
# Increase/Decrease/Toggle mute and notify
case $1 in
    up)
        pactl set-sink-volume @DEFAULT_SINK@ +1%
        ;;
    down)
        pactl set-sink-volume @DEFAULT_SINK@ -1%
        ;;
    mute)
        pactl set-sink-mute @DEFAULT_SINK@ toggle
        ;;
esac
# Get current volume
volume=$(pactl get-sink-volume @DEFAULT_SINK@ | grep -Po '\d+%' | head -n 1)
# Send notification
dunstify -r 9993 -t 1000 "Volume: $volume"
