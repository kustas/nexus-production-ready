# Update

```bash
docker compose --env-file .env pull
docker compose --env-file .env up -d
```

Recommended before bigger changes:

```bash
docker exec -t immich_postgres pg_dumpall -c -U immich > /srv/appdata/immich/immich_db_backup_$(date +%F).sql
```
