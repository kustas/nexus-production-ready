# Networking, domains, and reverse proxy

NEXUS uses two major networking patterns:

1. A shared bridge network for HTTP services behind a reverse proxy
2. A dedicated macvlan network for Pi-hole so it has its own LAN IP

## Shared reverse proxy network

The shared external network name is:

```text
webstack
```

Create it if needed:

```bash
docker network create webstack
```

Services that should sit behind `jwilder/nginx-proxy` must be attached to `webstack`.

## Reverse proxy storage

```text
/srv/appdata/nginx-proxy/certs
/srv/appdata/nginx-proxy/vhost.d
/srv/appdata/nginx-proxy/html
```

## Standard environment pattern for proxied services

```yaml
environment:
  VIRTUAL_HOST: service.example.com
  LETSENCRYPT_HOST: service.example.com
  LETSENCRYPT_EMAIL: your@email.com
  VIRTUAL_PORT: 80
```

## Domains and cutover rule

If an older server is still serving the same domain or subdomain:

- prepare the service on NEXUS first
- do not let both systems fight over public DNS or DDNS
- switch traffic only when NEXUS is ready

## Pi-hole network model

Pi-hole runs on a separate Docker macvlan network so it can own the LAN IP:

```text
192.168.0.2
```

On the Pi 5 build documented here, the physical parent interface is:

```text
end0
```

Create the network:

```bash
docker network create -d macvlan   --subnet=192.168.0.0/24   --gateway=192.168.0.1   -o parent=end0   pihole_macvlan
```

## Why not put Pi-hole only behind a normal Docker bridge

Because the whole point of Pi-hole in this setup is to be a normal LAN DNS endpoint for all devices, not just another internal web service.
