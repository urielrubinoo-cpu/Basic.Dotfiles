#!/bin/bash

export XDG_RUNTIME_DIR=/run/user/$(id -u)
export HYPRLAND_INSTANCE_SIGNATURE=$(ls -1 /run/user/$(id -u)/hypr | tail -1)
export PATH=$PATH:/usr/local/bin:/usr/bin:/bin

LAIN_DIA="/home/uriel/.config/hypr/Lain.jpg"
LAIN_NOCHE="/home/uriel/.config/hypr/Lain-Noche.jpg"
HORA=$(date +%H)
HORA_NUM=$((10#$HORA))

if [ "$HORA_NUM" -ge 8 ] && [ "$HORA_NUM" -lt 20 ]; then
    OBJETIVO=$LAIN_NOCHE
    MODO="Diurno"
    OPCIONES="-n -q"
else
    OBJETIVO=$LAIN_DIA
    MODO="Nocturno"
    OPCIONES="-n -q"
fi

FONDO_VIVO=$(hyprctl hyprpaper listactive | grep "HDMI-A-2" | awk '{print $NF}')

if [ "$FONDO_VIVO" != "$OBJETIVO" ]; then
    wal -i "$OBJETIVO" $
    hyprctl hyprpaper preload "$OBJETIVO" &
    sleep 0.5
    hyprctl hyprpaper wallpaper "HDMI-A-2,$OBJETIVO" &
    killall -SIGUSR2 waybar
    killall dunst && dunst &
    
    notify-send "Protocolo Lain" "Cambiando a Modo $MODO..." -i "$OBJETIVO" -a "Sistema" &
fi