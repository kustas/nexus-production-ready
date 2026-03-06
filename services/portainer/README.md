# Portainer

Portainer is the management UI used to deploy and monitor stacks on NEXUS.

## Path

```text
/srv/appdata/portainer
```

## Deploy

```bash
mkdir -p /srv/appdata/portainer
cp .env.example .env
nano .env
docker compose --env-file .env up -d
```
