# linux-vps-server
Linux VPS administration: Paper server, Telegram admin bot


# linux-vps-server

Minecraft server running 24/7 on a Linux VPS, managed with a Telegram admin bot.

## Setup

- **Host:** Oracle Cloud VM (Frankfurt), Ubuntu 22.04, 2 OCPU, 12 GB RAM
- **Server:** Paper + Geyser + Floodgate (Java and Bedrock players can join together)
- **Runtime:** Java 25
- **Service:** runs as a systemd service (`minecraft`), RCON enabled
- **Network:** Oracle security list and iptables allow only the required ports (TCP 25565, UDP 19132)

## Telegram admin bot

- Start / stop server, status, logs, online players
- Whitelist on/off/add/remove
- Ban, ban-ip, op/deop
- Roles: owner, moderator, helper (whitelist additions need owner approval to be removed)
