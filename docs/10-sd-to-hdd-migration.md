# SD to HDD migration

This repository was designed so the future move from SD card to HDD or SSD is boring and controlled.

## Core rule

The container should not care that the physical storage changed.

Only the host bind mount source path should change.

## Safe migration workflow

1. Stop the affected stack
2. Copy the data to the new disk
3. Update the host bind mount path
4. Redeploy the stack
5. Validate the service
6. Keep the old data until you are sure the new storage works

## Example using rsync

```bash
sudo rsync -aHAX --info=progress2 /srv/appdata/immich/ /srv/dev-disk-by-uuid-XXXX/nexus-data/immich/
```

## Example of path replacement

Old:

```text
/srv/appdata/immich/library
```

New:

```text
/srv/dev-disk-by-uuid-XXXX/nexus-data/immich/library
```

## Do not just restart

If the compose file or `.env` changed, do a proper recreate / redeploy, not just a container restart.

## Services where storage migration matters most

- Immich
- Nextcloud
- TeslaMate
- Home Assistant
- Pi-hole
- WireGuard

## Suggested method

Use environment variables in `.env` files for host paths whenever practical, so you can later change a path in one place instead of editing a large compose file.
