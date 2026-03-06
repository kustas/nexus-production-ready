# New service template

## What this service is

Describe the service in one short paragraph.

## Who needs it

Explain when someone would actually install it.

## Prerequisites

- Docker installed
- Any network requirements
- Any domain requirements
- Any external account requirements

## Paths

Document all host paths used by this service.

## Secrets

List required secrets and where they go.

## Deployment

```bash
cp .env.example .env
nano .env
docker compose --env-file .env up -d
```

## Backup idea

Explain what data matters most.

## Restore idea

Explain the shortest reliable restore path.

## Update notes

Write the real update command and any warnings.
