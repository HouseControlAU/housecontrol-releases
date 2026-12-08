#!/bin/sh
# One-line installer for the HouseControl Linux TV app (Debian/Ubuntu/Zorin):
#   curl -fsSL https://raw.githubusercontent.com/HouseControlAU/housecontrol-releases/main/hc-tvnotify-linux/install.sh | sudo sh
set -eu
BASE="https://raw.githubusercontent.com/HouseControlAU/housecontrol-releases/main/hc-tvnotify-linux"
CHANNEL="${HC_CHANNEL:-stable}"
[ "$(id -u)" = 0 ] || { echo "Run as root (sudo)." >&2; exit 1; }
apt-get update -qq
apt-get install -y -qq curl ca-certificates
curl -fsSL "$BASE/housecontrol-archive.gpg" -o /usr/share/keyrings/housecontrol-archive.gpg
echo "deb [signed-by=/usr/share/keyrings/housecontrol-archive.gpg] $BASE/apt $CHANNEL main" > /etc/apt/sources.list.d/hc-tvnotify.list
mkdir -p /etc/hc-tvnotify
if [ ! -f /etc/hc-tvnotify/update.conf ]; then
  printf 'mode=auto\nchannel=%s\nrepo=%s/apt\n' "$CHANNEL" "$BASE" > /etc/hc-tvnotify/update.conf
fi
apt-get update -qq
apt-get install -y -o Dpkg::Options::=--force-confold hc-tvnotify
echo "TVNotify installed. Log out and in again, or run: hc-tvnotify"
