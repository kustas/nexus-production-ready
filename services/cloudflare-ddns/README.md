# Cloudflare DDNS

Cloudflare DDNS updates the public IP for one or more zones/subdomains.

## Why this matters

If your public IP changes and you self-host services behind a domain, DDNS keeps DNS records in sync.

## Important migration warning

Do not let the old and new server fight over the same records for long. Prepare on NEXUS, then cut over intentionally.

## Deploy

```bash
cp .env.example .env
nano .env
docker compose --env-file .env up -d
```
