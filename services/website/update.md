# Update

Normally updates are simple because this is just `nginx:latest`.

```bash
docker compose --env-file .env pull
docker compose --env-file .env up -d
```

If site content changes, replace the files in `/srv/appdata/website`.
