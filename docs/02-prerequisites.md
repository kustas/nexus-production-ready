# Prerequisites

This file lists what is assumed before you start rebuilding NEXUS from scratch.

## Hardware

- Raspberry Pi 5
- SD card for initial build
- Ethernet connection
- Optional future HDD/SSD for long-term data storage

## Software / accounts

- Raspberry Pi Imager
- SSH client
- Router access for port forwarding
- Cloudflare account if using Cloudflare DDNS and proxied domains
- Access to Tesla account if restoring TeslaMate
- Existing service data if migrating from another server

## Skills assumed

This repo is written so even beginners can follow it, but it helps if you understand:

- how to open an SSH session
- how to copy files to a server
- how to edit a text file
- basic Docker / Portainer concepts

## Network assumptions used in examples

- Router: `192.168.0.1`
- NEXUS: `192.168.0.10`
- Pi-hole: `192.168.0.2`

If your network is different, change all examples consistently.

## Secret handling rule

Never put real secrets directly into Git.

For each service:

```bash
cp services/<service>/.env.example services/<service>/.env
nano services/<service>/.env
```

The `.env` file stays local and should never be committed.
