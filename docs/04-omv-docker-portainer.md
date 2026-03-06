# OMV, Docker, and Portainer

This section covers the base platform setup.

## Install OMV

```bash
wget -O - https://github.com/OpenMediaVault-Plugin-Developers/installScript/raw/master/install | sudo bash
```

After installation:

```bash
sudo reboot
```

Then open:

```text
http://192.168.0.10
```

## Install OMV Extras

```bash
wget -O - https://github.com/OpenMediaVault-Plugin-Developers/packages/raw/master/install | sudo bash
```

## Verify Docker

```bash
docker ps
docker version
docker compose version
```

## Portainer

Portainer is used as the main stack UI.

A simple reference deployment:

```yaml
services:
  portainer:
    image: portainer/portainer-ce:latest
    container_name: portainer
    restart: unless-stopped
    ports:
      - "9000:9000"
      - "9443:9443"
    volumes:
      - /var/run/docker.sock:/var/run/docker.sock
      - /srv/appdata/portainer:/data
```

Bring it up:

```bash
docker compose up -d
```

## Create the core directories

```bash
sudo mkdir -p /srv/appdata
sudo mkdir -p /srv/homeassistant
sudo mkdir -p /opt/wireguard
sudo chown -R admin:admin /srv/appdata /srv/homeassistant /opt/wireguard
```

## Create the shared reverse proxy network

```bash
docker network create webstack
```

If Docker says the network already exists, that is fine.
