#!/usr/bin/env bash
set -euo pipefail

sudo mkdir -p /srv/appdata
sudo mkdir -p /srv/homeassistant
sudo mkdir -p /opt/wireguard

sudo mkdir -p /srv/appdata/nginx-proxy/{certs,vhost.d,html}
sudo mkdir -p /srv/appdata/portainer
sudo mkdir -p /srv/appdata/website
sudo mkdir -p /srv/appdata/veselipenis/html
sudo mkdir -p /srv/appdata/cloudflare-ddns
sudo mkdir -p /srv/appdata/pihole/{etc-pihole,etc-dnsmasq.d}
sudo mkdir -p /srv/appdata/teslamate/{postgres,grafana,import,mosquitto-conf,mosquitto-data}
sudo mkdir -p /srv/appdata/immich/{library,postgres,machine-learning}
sudo mkdir -p /srv/appdata/nextcloud/{app,data,db,redis}

sudo chown -R admin:admin /srv/appdata /opt/wireguard
sudo chown -R 1000:1000 /srv/homeassistant || true

echo "Directory bootstrap complete."
