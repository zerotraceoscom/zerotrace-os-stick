#!/bin/bash
# Copy skel files to phantom home BEFORE XFCE starts
if id phantom &>/dev/null; then
    mkdir -p /home/phantom/.config/xfce4/xfconf/xfce-perchannel-xml
    cp -f /etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/*.xml /home/phantom/.config/xfce4/xfconf/xfce-perchannel-xml/ 2>/dev/null
    chown -R phantom:phantom /home/phantom/.config

    # Force panel size in the XML file directly (XFCE reads this at startup)
    PANEL_XML="/home/phantom/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-panel.xml"
    if [ -f "$PANEL_XML" ]; then
        sed -i 's/name="size" type="[^"]*" value="[^"]*"/name="size" type="int" value="34"/g' "$PANEL_XML"
        chown phantom:phantom "$PANEL_XML"
    fi
fi
exit 0
