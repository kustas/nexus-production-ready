# website

Static website stack for `your-domain.com`.

## Important detail from the original migration

The website content was served from the **root of the folder**, not a separate `html/` subfolder.

Host path used on NEXUS:

```text
/srv/appdata/website
```

## Expected content

This folder may include things like:

- `default.conf`
- `EN/`
- `HR/`
- images and static assets

Do not treat this service like a generic empty Nginx example. It expects the real site content to exist on disk.

## Deploy

```bash
mkdir -p /srv/appdata/website
cp .env.example .env
nano .env
docker compose --env-file .env up -d
```
