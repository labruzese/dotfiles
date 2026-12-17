#!/bin/bash

if ! killall wofi 2>/dev/null; then
  :
fi

options="screen-off\nlogout\nsleep\nreboot\nshutdown"

selected=$(echo -e "$options" | wofi --dmenu)

case $selected in
    "sleep")
        systemctl suspend
        ;;
    "reboot")
        systemctl reboot
        ;;
    "shutdown")
        systemctl poweroff
        ;;
    "logout")
	hyprshutdown -t 'Shutting down Hyprland session'
        ;;
    "screen-off")
	sleep 1 && hyprctl dispatch 'hl.dsp.dpms({ action = "disable" })'
	;;
esac
