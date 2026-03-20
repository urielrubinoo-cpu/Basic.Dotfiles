#!/bin/bash
killall hyprpaper waybar dunst &
sleep 0.5
hyprpaper &
sleep 2

LAIN_DIA="/home/uriel/.config/hypr/Lain.jpg" 
LAIN_NOCHE="/home/uriel/.config/hypr/Lain-Noche.jpg" 
HORA=$(date +%H)
HORA_NUM=$((10#$HORA))

if [ "$HORA_NUM" -ge 8 ] && [ "$HORA_NUM" -lt 20 ]; then
    OBJETIVO=$LAIN_NOCHE
    MODO="Diurno"
else
    OBJETIVO=$LAIN_DIA
    MODO="Nocturno"
fi

sleep 0.5
wal -i "$OBJETIVO" &
sleep 1
killall waybar dunst &
sleep 0.5
waybar &
dunst &
sleep 0.5
hyprctl hyprpaper preload "$OBJETIVO" &
hyprctl hyprpaper wallpaper "HDMI-A-2,$OBJETIVO" &
sleep 0.5
kitty --hold -e fastfetch &
sleep 1
kitty &
sleep 1.5
spotify &
sleep 2
discord &
sleep 2
librewolf &