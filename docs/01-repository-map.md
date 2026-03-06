# Repository map

This file explains how the repository is organized and how to navigate it.

## Root level

- `README.md`  
  Main landing page and overview.

- `.gitignore`  
  Protects against accidentally committing local secrets, dumps, and backup archives.

- `docs/`  
  Cross-service guides. Read these first if you want the big picture.

- `services/`  
  One folder per deployed service or stack.

- `templates/`  
  Reusable starting point for future services.

- `scripts/`  
  Helper scripts for local setup and future maintenance.

- `notes/`  
  Raw chat notes that were used to reconstruct the server build and migration history.

## Service folder standard

Every service folder should contain at least:

- `README.md`
- `docker-compose.yml`
- `.env.example`
- `CHECKLIST.md`
- `restore.md`
- `update.md`

Some simple services may not need every file, but this is the target standard.

## Why this structure works well

This layout is ideal for:

- future expansion
- GitHub readability
- beginner-friendly learning
- one-service-at-a-time troubleshooting
- easy migration to a new server
- easy migration from SD to HDD
