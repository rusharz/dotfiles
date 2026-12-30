mkdir -p ~/.config/mango
cat << 'EOF' > ~/.config/mango/autostart.sh
#!/bin/sh
dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=wlroots
waybar &
swaync &
nm-applet &
/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1 &
/usr/lib/xdg-desktop-portal-wlr &
swaybg -m fill -i /home/blanc/Downloads/the-eminence-in-3840x2160-28570.jpg &
EOF
chmod +x ~/.config/mango/autostart.sh
