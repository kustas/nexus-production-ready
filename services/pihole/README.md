# Pi-hole

Pi-hole is the DNS core of the LAN and must be treated carefully during migration.

## Network model

Pi-hole gets its own LAN IP:

```text
192.168.0.2
```

using a Docker macvlan network:

```text
pihole_macvlan
```

## Important note for Raspberry Pi 5

On this NEXUS build, the real parent interface was `end0`, not `eth0`.

## Paths

```text
/srv/appdata/pihole/etc-pihole
/srv/appdata/pihole/etc-dnsmasq.d
```

## Deploy

Create the macvlan network first:

```bash
docker network create -d macvlan   --subnet=192.168.0.0/24   --gateway=192.168.0.1   -o parent=end0   pihole_macvlan
```

Then:

```bash
mkdir -p /srv/appdata/pihole/etc-pihole /srv/appdata/pihole/etc-dnsmasq.d
cp .env.example .env
nano .env
docker compose --env-file .env up -d
```
