~/.x/base.sh
dbus-update-activation-environment --systemd DISPLAY
wallchange
picom &
exec dwm
