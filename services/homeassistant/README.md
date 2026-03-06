# Home Assistant

Home Assistant is a stateful service. Treat it like a full system, not like a disposable container.

## Critical migration rule

To preserve integrations, tokens, long-term statistics, and UI state, migrate the full folder:

```text
/srv/homeassistant
```

The important hidden state is inside `.storage`.

## Path

```text
/srv/homeassistant
```

## Deploy

```bash
mkdir -p /srv/homeassistant
cp .env.example .env
nano .env
docker compose --env-file .env up -d
```

## Notes

This stack is attached to `webstack` and exposed through the reverse proxy using a subdomain.
