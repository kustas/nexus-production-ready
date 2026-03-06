# Update

```bash
docker compose --env-file .env pull
docker compose --env-file .env up -d
```

After updating, verify:

```bash
docker ps
docker logs nginx-proxy-prod --tail 100
docker logs nginx-letsencrypt-prod --tail 100
```
