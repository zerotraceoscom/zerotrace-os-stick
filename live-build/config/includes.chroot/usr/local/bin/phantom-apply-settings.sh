
# Remove bottom panel if exists
PANELS=$(xfconf-query -c xfce4-panel -p /panels 2>/dev/null)
if echo "$PANELS" | grep -q "2"; then
    xfconf-query -c xfce4-panel -p /panels -t int -s 1 2>/dev/null || true
fi
