# nginx-proxy

Shared reverse proxy stack for all public web services on NEXUS.

This stack is the entry point for services such as:

- website
- veselipenis
- Home Assistant
- TeslaMate
- Grafana
- Immich
- Nextcloud

## Why this stack exists

Instead of exposing every service on its own public port, the reverse proxy routes requests based on hostname.

## Paths

```text
/srv/appdata/nginx-proxy/certs
/srv/appdata/nginx-proxy/vhost.d
/srv/appdata/nginx-proxy/html
```

## Networks

This stack creates or joins the shared external network:

```text
webstack
```

## Secrets

- `DEFAULT_EMAIL`

## Deploy

```bash
mkdir -p /srv/appdata/nginx-proxy/{certs,vhost.d,html}
cp .env.example .env
nano .env
docker compose --env-file .env up -d
```

## Important note

Do not run another production reverse proxy on the same host ports `80` and `443` at the same time.
