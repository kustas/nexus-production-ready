# Migration from KIFLA to NEXUS

This file records the practical migration logic discovered during the real move from the old server to NEXUS.

## General migration principle

Do not rebuild from memory if the old server already works.

Instead:

- inspect the old stack
- inspect bind mounts / volumes
- copy data first
- preserve identity-critical secrets
- redeploy on NEXUS
- test locally
- only then cut over public traffic

## Cloudflare DDNS

If both servers update the same DNS zones at the same time, they can fight each other.

Recommended approach:

- prepare the stack on NEXUS
- do not let both systems actively update the same records for long
- cut over intentionally

## Pi-hole

Pi-hole used a dedicated LAN IP on the old server and needed the same IP on NEXUS:

```text
192.168.0.2
```

Important rule:

- stop Pi-hole on the old server first
- only then start Pi-hole on NEXUS
- otherwise you create an IP conflict

## WireGuard

To preserve existing clients and avoid regenerating QR codes:

- keep the same `/opt/wireguard/config`
- keep the same `SERVERURL`
- keep the same server port
- keep the same internal subnet

If these stay the same, clients can continue using the old configs.

## Home Assistant

To preserve all state, tokens, and integrations:

- migrate the full `/srv/homeassistant`
- do not only copy a few YAML files
- preserve `.storage`
- use the same `/config` mapping

## TeslaMate

To preserve full history:

- keep the database
- keep the same `REFRESH_TOKEN`
- keep the same `ENCRYPTION_KEY`

The `ENCRYPTION_KEY` is especially important because TeslaMate stores encrypted values in the database.

## Static websites

Copy the actual site content first, then bring the reverse proxy logic up around it.

Avoid copying certificate state too early unless you intentionally want to preserve the exact ACME state. In many cases, it is cleaner to let NEXUS obtain fresh certificates during cutover.

## Immich and Nextcloud

They were intentionally built with bind mounts so future migration to HDD remains clean and predictable.
