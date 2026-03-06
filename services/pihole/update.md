# Update

```bash
docker compose --env-file .env pull
docker compose --env-file .env up -d
```

Then verify DNS from a LAN client:

```bash
nslookup google.com 192.168.0.2
```
