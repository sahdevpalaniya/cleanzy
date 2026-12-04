#!/bin/sh
# Adds the Cleanzy apt repository, then installs Cleanzy. Run: curl -fsSL https://cleanzy-xyz.vercel.app/install.sh | sudo bash
set -e
[ "$(id -u)" = 0 ] || { echo "run with sudo" >&2; exit 1; }
command -v curl >/dev/null || { apt-get update; apt-get install -y curl; }
install -d -m 0755 /usr/share/keyrings
curl -fsSL https://cleanzy-xyz.vercel.app/apt/cleanzy.gpg -o /usr/share/keyrings/cleanzy.gpg
echo "deb [signed-by=/usr/share/keyrings/cleanzy.gpg] https://cleanzy-xyz.vercel.app/apt stable main" > /etc/apt/sources.list.d/cleanzy.list
apt-get update
apt-get install -y cleanzy
