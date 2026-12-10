#!/bin/bash
sink=$(pactl list short sinks | awk '{print $2}' | fuzzel --dmenu -p "Salida: ")
[ -n "$sink" ] && pactl set-default-sink "$sink"
