# Deploy order

This is the recommended order for rebuilding NEXUS so that dependencies come up cleanly and troubleshooting stays simple.

## Recommended order

1. Base OS + static IP
2. OMV
3. Docker + Portainer
4. Shared folders
5. Shared Docker network `webstack`
6. Reverse proxy
7. Static websites
8. Cloudflare DDNS
9. Pi-hole
10. WireGuard
11. Home Assistant
12. TeslaMate
13. Immich
14. Nextcloud

## Why this order makes sense

### Reverse proxy before app services
Anything using `VIRTUAL_HOST` / `LETSENCRYPT_HOST` should have the proxy ready first.

### Pi-hole early
Pi-hole is a core network dependency. Once it is moved from the old server, that old server becomes much easier to retire.

### WireGuard before final cleanup
If you use WireGuard for remote access, restore it before fully decommissioning the old server.

### Home Assistant and TeslaMate after core network
Both are stateful and important, so bring them up after the base network is stable.

### Immich and Nextcloud later
These are larger data-heavy services and can be built cleanly once the base system is already proven.

## Rule during migration from another server

Never migrate everything at the same time if public DNS, port forwards, or service identities would conflict.

Prepare first, then cut over deliberately.
