# TeslaMate

TeslaMate tracks Tesla telemetry and is one of the more sensitive services because it combines:

- PostgreSQL data
- encrypted values in the database
- Tesla refresh token
- Grafana dashboards
- Mosquitto

## Critical migration rules

To preserve full history:

- preserve the PostgreSQL data
- preserve the `REFRESH_TOKEN`
- preserve the `ENCRYPTION_KEY`

Without the same `ENCRYPTION_KEY`, existing encrypted database values cannot be read correctly.

## Paths

```text
/srv/appdata/teslamate/postgres
/srv/appdata/teslamate/grafana
/srv/appdata/teslamate/import
/srv/appdata/teslamate/mosquitto-conf
/srv/appdata/teslamate/mosquitto-data
```

## Deploy

```bash
mkdir -p /srv/appdata/teslamate/{postgres,grafana,import,mosquitto-conf,mosquitto-data}
cp .env.example .env
nano .env
docker compose --env-file .env up -d
```
