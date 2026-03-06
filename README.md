# NEXUS Production-Ready Homelab

A detailed, GitHub-safe, production-oriented repository for rebuilding, understanding, teaching, and extending the **NEXUS** Raspberry Pi 5 server.

This repo is designed for two goals at the same time:

1. **Operate the real server again from zero** with as little guessing as possible.
2. **Teach other people** how the setup works, even if they are new to Linux, Docker, Portainer, reverse proxies, DNS, or homelabs.

## What this repository covers

- Raspberry Pi 5 initial setup
- Static IP configuration before OMV
- OMV installation and first access
- Docker and Portainer base setup
- Shared Docker networking (`webstack`)
- Reverse proxy (`jwilder/nginx-proxy` + Let's Encrypt companion)
- Static websites
- Cloudflare DDNS
- Pi-hole on macvlan with LAN IP `192.168.0.2`
- WireGuard with preserved peer keys / QR codes
- Home Assistant migration with full state
- TeslaMate migration with preserved history
- Immich
- Nextcloud
- Backups, restore logic, updates, troubleshooting
- Adding future services in a consistent way

## Confirmed baseline for NEXUS

These values are already baked into the docs and examples because they were part of the real build process:

- Hostname: `nexus`
- Main server LAN IP: `192.168.0.10`
- Gateway / router: `192.168.0.1`
- Pi-hole LAN IP: `192.168.0.2`
- DNS in the LAN: `192.168.0.2`
- Primary app data root: `/srv/appdata`
- Home Assistant data: `/srv/homeassistant`
- WireGuard config: `/opt/wireguard/config`
- Shared reverse proxy network: `webstack`
- Physical parent interface used for Pi-hole macvlan on Pi 5: `end0`

## Production-ready but still GitHub-safe

This repository is intentionally **safe to publish**:

- no real passwords
- no real tokens
- no real API keys
- no real refresh tokens
- no real `.env` files

Instead, you get:

- `docker-compose.yml` files ready to use with environment variables
- `.env.example` files to copy into `.env`
- `CHECKLIST.md`, `restore.md`, and `update.md` files per service
- clear places where real secrets must be filled in locally

## Recommended usage

### If you are the owner of the real server
Use this repo as your rebuild manual and operational template.

### If you are learning
Read the docs in order, then inspect the service folders one by one.

### If you are extending the server
Copy `templates/new-service-template/` and follow the same structure.

## Suggested reading order

1. `docs/01-repository-map.md`
2. `docs/02-prerequisites.md`
3. `docs/03-first-boot-and-static-ip.md`
4. `docs/04-omv-docker-portainer.md`
5. `docs/05-storage-layout.md`
6. `docs/06-networking-domains-and-proxy.md`
7. `docs/07-deploy-order.md`
8. `docs/08-rebuild-from-zero.md`
9. `docs/09-migration-from-kifla.md`
10. `services/<service>/README.md`

## Repository structure

```text
.
├── README.md
├── .gitignore
├── docs/
├── scripts/
├── services/
├── templates/
└── notes/
```

## Quick start

Clone the repo, then for each service you want:

```bash
cp services/<service>/.env.example services/<service>/.env
nano services/<service>/.env
docker compose -f services/<service>/docker-compose.yml --env-file services/<service>/.env up -d
```

If you use Portainer, copy the contents of `docker-compose.yml` and the matching `.env` values into the stack editor.

## Important design rules used across the whole repo

- Every service has its **own folder**.
- Every service has its **own README**.
- Every service uses **bind mounts wherever that helps migration and backup**.
- Every service has a **GitHub-safe environment template**.
- Every service can be **understood in isolation**, but also fits into the larger NEXUS architecture.
- Large stateful services are separated into `config`, `data`, and `db` style paths where practical.



## License / sharing note

This repository is intentionally structured as a knowledge-sharing homelab reference. If you publish it, add a license and a short note explaining that readers must adapt domains, secrets, and storage paths for their own environment.
