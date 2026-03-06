# veselipenis

Static site served through the shared reverse proxy.

## Paths

```text
/srv/appdata/veselipenis/html
```

## Deploy

```bash
mkdir -p /srv/appdata/veselipenis/html
cp .env.example .env
nano .env
docker compose --env-file .env up -d
```
