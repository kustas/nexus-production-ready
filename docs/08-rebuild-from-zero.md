# Rebuild from zero

This is the compact master procedure for rebuilding NEXUS from a fresh machine.

## 1. Flash and boot

Prepare the SD card using Raspberry Pi Imager with the settings described in `03-first-boot-and-static-ip.md`.

## 2. SSH in and set the static IP

```bash
nmcli device status
sudo nmcli con mod "Wired connection 1"   ipv4.method manual   ipv4.addresses 192.168.0.10/24   ipv4.gateway 192.168.0.1   ipv4.dns 192.168.0.2
sudo nmcli con up "Wired connection 1"
```

Reconnect to:

```bash
ssh admin@192.168.0.10
```

## 3. Update

```bash
sudo apt update && sudo apt full-upgrade -y
sudo reboot
```

## 4. Install OMV

```bash
wget -O - https://github.com/OpenMediaVault-Plugin-Developers/installScript/raw/master/install | sudo bash
sudo reboot
```

## 5. Install OMV Extras

```bash
wget -O - https://github.com/OpenMediaVault-Plugin-Developers/packages/raw/master/install | sudo bash
```

## 6. Prepare storage roots

```bash
sudo mkdir -p /srv/appdata /srv/homeassistant /opt/wireguard
sudo chown -R admin:admin /srv/appdata /srv/homeassistant /opt/wireguard
```

## 7. Prepare Docker networks

```bash
docker network create webstack
docker network create -d macvlan   --subnet=192.168.0.0/24   --gateway=192.168.0.1   -o parent=end0   pihole_macvlan
```

## 8. Deploy services in order

Follow `07-deploy-order.md`, then each service README.

## 9. Fill secrets locally

For each service:

```bash
cp services/<service>/.env.example services/<service>/.env
nano services/<service>/.env
```

## 10. Bring services up

Example:

```bash
docker compose -f services/nginx-proxy/docker-compose.yml --env-file services/nginx-proxy/.env up -d
```

Repeat per service.

## 11. Validate

Check Docker:

```bash
docker ps
```

Check logs for one service:

```bash
docker logs <container_name> --tail 100
```

Check a web service:

```bash
curl -I http://127.0.0.1
```

Check DNS from a LAN client against Pi-hole:

```bash
nslookup google.com 192.168.0.2
```
