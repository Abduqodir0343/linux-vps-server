#!/usr/bin/env bash
set -euo pipefail

sudo apt update && sudo apt upgrade -y

mkdir -p ~/minecraft/plugins
echo "eula=true" > ~/minecraft/eula.txt

sudo iptables -I INPUT -p tcp --dport 25565 -j ACCEPT
sudo iptables -I INPUT -p udp --dport 19132 -j ACCEPT
sudo netfilter-persistent save

sudo cp config/minecraft.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable minecraft

echo "Done. Now install Java 25, put paper.jar in ~/minecraft and plugins in ~/minecraft/plugins, then: sudo systemctl start minecraft"
