# Adding new services

NEXUS is intentionally structured so future services can be added without turning the repository into a mess.

## Standard process

1. Copy the template folder
2. Rename it
3. Fill the README
4. Fill `.env.example`
5. Fill `docker-compose.yml`
6. Add restore/update notes
7. Add the service to the main README if it becomes part of the standard stack

## Quick command

```bash
cp -r templates/new-service-template services/my-new-service
```

## Naming advice

Use short and obvious names:

- `paperless`
- `uptime-kuma`
- `jellyfin`
- `vaultwarden`

Avoid naming folders after random experiments.

## README checklist for every new service

Every new service README should explain:

- what it does
- who needs it
- prerequisites
- storage paths
- ports
- domain/subdomain if any
- secrets required
- deployment steps
- backup idea
- common problems

## Keep architecture consistent

If the service is web-facing and should be public, it likely belongs on `webstack`.

If it needs a fixed LAN IP, think carefully about whether a dedicated network model is required.
