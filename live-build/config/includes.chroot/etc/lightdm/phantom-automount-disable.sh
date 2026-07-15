#!/bin/bash
# Disable automount for phantom user at session start
XFCONF_DIR="/home/phantom/.config/xfce4/xfconf/xfce-perchannel-xml"
mkdir -p "$XFCONF_DIR"
if [ ! -f "$XFCONF_DIR/thunar-volman.xml" ]; then
    cp /etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/thunar-volman.xml \
        "$XFCONF_DIR/thunar-volman.xml"
    chown phantom:phantom "$XFCONF_DIR/thunar-volman.xml"
fi
