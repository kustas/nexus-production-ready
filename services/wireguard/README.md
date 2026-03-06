# WireGuard

WireGuard provides remote access and is one of the most identity-sensitive services in the stack.

## Critical migration rule

If you want existing client profiles and QR codes to keep working, preserve the entire config folder:

```text
/opt/wireguard/config
```

and keep:

- the same domain
- the same UDP port
- the same internal subnet

## Paths

```text
/opt/wireguard/config
```

## Deploy

```bash
mkdir -p /opt/wireguard/config
cp .env.example .env
nano .env
docker compose --env-file .env up -d
```
