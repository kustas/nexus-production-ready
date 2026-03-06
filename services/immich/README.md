# Immich

Immich provides self-hosted photo and video management.

## Why this stack is structured this way

The original NEXUS setup intentionally used bind mounts from the start so that:

- media stays easy to move to HDD later
- the database is easy to back up
- the service is easier to understand and troubleshoot

## Paths

```text
/srv/appdata/immich/library
/srv/appdata/immich/postgres
/srv/appdata/immich/machine-learning
```

## Deploy

```bash
mkdir -p /srv/appdata/immich/{library,postgres,machine-learning}
cp .env.example .env
nano .env
docker compose --env-file .env up -d
```

## Reverse proxy note

Immich is expected to live on its own root subdomain, for example:

```text
immich.your-domain.com
```

That is the cleanest approach for Immich.
