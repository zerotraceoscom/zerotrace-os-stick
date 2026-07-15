#!/bin/bash
while ! pgrep xfdesktop > /dev/null 2>&1; do sleep 0.3; done
sleep 1
# === WINDOW BUTTONS (dreapta) ===
xfconf-query -c xfwm4 -p /general/button_layout -s "O|HMC" 2>/dev/null
xfconf-query -c xfwm4 -p /general/button_layout -n -t string -s "O|HMC" 2>/dev/null
# === XFWM4 THEME (decoratii macOS-style WhiteSur) ===
xfconf-query -c xfwm4 -p /general/theme -s "Orchis-Purple-Dark" 2>/dev/null || \
xfconf-query -c xfwm4 -p /general/theme -n -t string -s "Orchis-Purple-Dark" 2>/dev/null
# === 4 WORKSPACES ===
xfconf-query -c xfwm4 -p /general/workspace_count -t int -s 4 || xfconf-query -c xfwm4 -p /general/workspace_count -n -t int -s 4
xfconf-query -c xfwm4 -p /general/workspace_names -n -a -t string -t string -t string -t string -s "1" -s "2" -s "3" -s "4"
# === PANEL ===
sleep 1
sleep 1
xfconf-query -c xfce4-panel --reset -R /
sleep 1
xfconf-query -c xfce4-panel -p /configver -n -t int -s 2
xfconf-query -c xfce4-panel -p /panels -n -a -t int -s 0
xfconf-query -c xfce4-panel -p /panels/panel-0/position -n -t string -s "p=6;x=0;y=0"
xfconf-query -c xfce4-panel -p /panels/panel-0/position-locked -n -t bool -s true
xfconf-query -c xfce4-panel -p /panels/panel-0/size -n -t int -s 34
xfconf-query -c xfce4-panel -p /panels/panel-0/length -n -t int -s 100
xfconf-query -c xfce4-panel -p /panels/panel-0/background-style -n -t int -s 1
xfconf-query -c xfce4-panel -p /panels/panel-0/background-rgba -n -a -t double -t double -t double -t double -s 0.15 -s 0.15 -s 0.15 -s 0.85
xfconf-query -c xfce4-panel -p /panels/panel-0/plugin-ids -n -a -t int -t int -t int -t int -t int -t int -s 1 -s 2 -s 3 -s 4 -s 5 -s 6
xfconf-query -c xfce4-panel -p /plugins/plugin-1 -n -t string -s "whiskermenu"
xfconf-query -c xfce4-panel -p /plugins/plugin-2 -n -t string -s "separator"
xfconf-query -c xfce4-panel -p /plugins/plugin-2/expand -n -t bool -s true
xfconf-query -c xfce4-panel -p /plugins/plugin-2/style -n -t int -s 0
xfconf-query -c xfce4-panel -p /plugins/plugin-3 -n -t string -s "pager"
xfconf-query -c xfce4-panel -p /plugins/plugin-3/rows -n -t int -s 1
xfconf-query -c xfce4-panel -p /plugins/plugin-3/miniature-view -n -t bool -s false
xfconf-query -c xfce4-panel -p /plugins/plugin-4 -n -t string -s "systray"
xfconf-query -c xfce4-panel -p /plugins/plugin-5 -n -t string -s "pulseaudio"
xfconf-query -c xfce4-panel -p /plugins/plugin-6 -n -t string -s "clock"
xfconf-query -c xfce4-panel -p /plugins/plugin-6/mode -n -t uint -s 2
xfconf-query -c xfce4-panel -p /plugins/plugin-6/digital-time-format -n -t string -s "%H:%M"
xfconf-query -c xfce4-panel -p /plugins/plugin-6/digital-date-format -n -t string -s "%a %d %b"
xfconf-query -c xfce4-panel -p /plugins/plugin-6/digital-time-font -n -t string -s "Cantarell Bold 14"
xfconf-query -c xfce4-panel -p /plugins/plugin-6/digital-date-font -n -t string -s "Cantarell 11"
sleep 2
# === WALLPAPER ===
WALLPAPER="/usr/share/phantom-os/wallpaper.png"
if [ -f "$WALLPAPER" ]; then
    for monitor in $(xrandr --query | grep ' connected' | cut -d' ' -f1); do
        xfconf-query -c xfce4-desktop -p /backdrop/screen0/monitor${monitor}/workspace0/last-image -n -t string -s "$WALLPAPER"
        xfconf-query -c xfce4-desktop -p /backdrop/screen0/monitor${monitor}/workspace0/image-style -n -t int -s 5
    done
fi
echo "Phantom settings applied."
