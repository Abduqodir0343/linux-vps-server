# Server Setup

Minecraft (Java + Bedrock) server on an Oracle Cloud VPS.

## 1. Create the VM

- Oracle Cloud, Frankfurt region
- Shape: VM.Standard.E5.Flex, 2 OCPU, 12 GB RAM
- Image: Ubuntu 22.04
- Connect with SSH key: `ssh ubuntu@SERVER_IP`

## 2. Update the system

```bash
sudo apt update && sudo apt upgrade -y
```

## 3. Install Java 25

Install a JDK 25 build and check it:

```bash
java -version
```

## 4. Install Paper

```bash
mkdir ~/minecraft && cd ~/minecraft
# download paper.jar from https://papermc.io/downloads
echo "eula=true" > eula.txt
```

## 5. Install Geyser and Floodgate

Put both plugins in `~/minecraft/plugins/`. Geyser lets Bedrock (phone) players join, Floodgate lets them join without a Java account.

## 6. Open the firewall

Oracle Cloud: add ingress rules in the VCN security list.
- TCP 25565 (Java)
- UDP 19132 (Bedrock)

On the VM:

```bash
sudo iptables -I INPUT -p tcp --dport 25565 -j ACCEPT
sudo iptables -I INPUT -p udp --dport 19132 -j ACCEPT
sudo netfilter-persistent save
```

## 7. Run as a systemd service

```bash
sudo cp config/minecraft.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now minecraft
systemctl status minecraft
```

## 8. Server settings

Copy `config/server.properties` to `~/minecraft/` and set a real `rcon.password`. The whitelist is enabled (`white-list=true`):

```
whitelist add PLAYER
```

## 9. Telegram admin bot

The bot controls the server through RCON (start/stop, whitelist, ban, logs, status). Bot code is in a separate repo.

## 10. Check

- `systemctl status minecraft` shows active (running)
- Join from PC (Java) and phone (Bedrock)

