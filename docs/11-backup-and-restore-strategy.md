# Backup and restore strategy

A good homelab backup is not one giant tarball only. It is a combination of:

- bind-mounted service data
- database dumps where useful
- exported configs
- tested restore instructions

## Minimum backup philosophy

For each service, know at least:

- where its important data lives
- whether a live database dump is better than a raw file copy
- what secret must be preserved to restore meaningfully

## Examples

### Home Assistant
Important path:

```text
/srv/homeassistant
```

Simple archive example:

```bash
sudo tar -czf /srv/backups/homeassistant_$(date +%F).tar.gz /srv/homeassistant
```

### Immich
Images and library:

```text
/srv/appdata/immich/library
```

Database dump example:

```bash
docker exec -t immich_postgres pg_dumpall -c -U immich > /srv/appdata/immich/immich_db_backup_$(date +%F).sql
```

### TeslaMate
Preserve:

- PostgreSQL data
- `ENCRYPTION_KEY`
- `REFRESH_TOKEN`

### WireGuard
Preserve:

```text
/opt/wireguard/config
```

Without that folder, you lose the easiest path to preserving peer configs and QR code continuity.

## Restore rule

A backup is incomplete if there is no restore procedure next to it.

That is why each service folder in this repo has a `restore.md`.
