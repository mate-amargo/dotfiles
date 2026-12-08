~/.x/base.sh
dbus-update-activation-environment --systemd DISPLAY
wallchange
picom &
slstatus &
exec dwm
