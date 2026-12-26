#!/bin/bash
set -e
SRC="$PWD"
apt update && apt install -y live-build
mkdir -p ~/yaos-build && cd ~/yaos-build
lb clean
lb config --distribution trixie
echo "xorg xfce4 xfce4-whiskermenu-plugin lightdm network-manager-gnome firefox-esr" > config/package-lists/desktop.list.chroot
mkdir -p config/includes.chroot/etc/xdg/autostart
printf '[Desktop Entry]\nType=Application\nName=Firefox\nExec=firefox-esr\n' > config/includes.chroot/etc/xdg/autostart/firefox.desktop
bash "$SRC/ui.sh"
lb build
cp *.iso "$SRC/"
