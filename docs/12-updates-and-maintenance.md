# Updates and maintenance

Updates should be routine, not random.

## Before updating any stack

- read the release notes if the service is stateful
- make a backup or database dump if needed
- confirm you know how to roll back
- avoid updating multiple major services at once during the same maintenance window

## General compose update flow

```bash
docker compose -f services/<service>/docker-compose.yml --env-file services/<service>/.env pull
docker compose -f services/<service>/docker-compose.yml --env-file services/<service>/.env up -d
```

## Verify after update

```bash
docker ps
docker logs <container_name> --tail 100
```

## Services that deserve extra caution

- Home Assistant
- TeslaMate
- Immich
- Nextcloud
- Pi-hole

## Good maintenance habits

- keep service READMEs updated
- document every non-obvious fix
- store real local overrides outside Git
- do not trust memory
- if you change paths, domains, ports, or network names, update the docs immediately
