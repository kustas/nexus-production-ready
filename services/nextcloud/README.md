# Nextcloud

Nextcloud provides self-hosted file sync, sharing, and user storage.

## Why this stack includes MariaDB and Redis

For a stable setup behind a reverse proxy, Nextcloud should not be run as a bare single-container demo setup. MariaDB provides the database, and Redis helps with locking and caching.

## Paths

```text
/srv/appdata/nextcloud/app
/srv/appdata/nextcloud/data
/srv/appdata/nextcloud/db
/srv/appdata/nextcloud/redis
```

## Deploy

```bash
mkdir -p /srv/appdata/nextcloud/{app,data,db,redis}
cp .env.example .env
nano .env
docker compose --env-file .env up -d
```

## Proxy note

This stack is intended to run behind the shared reverse proxy and includes the basic reverse proxy environment values.
