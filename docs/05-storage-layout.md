# Storage layout

A major goal of NEXUS is to be easy to migrate later from SD to HDD without redesigning everything.

## Main paths

```text
/srv/appdata          -> main root for app/service data
/srv/homeassistant    -> Home Assistant config and state
/opt/wireguard/config -> WireGuard keys and peer configs
```

## Recommended layout

```text
/srv/appdata/
├── nginx-proxy/
│   ├── certs/
│   ├── vhost.d/
│   └── html/
├── portainer/
├── website/
├── veselipenis/
│   └── html/
├── cloudflare-ddns/
├── pihole/
│   ├── etc-pihole/
│   └── etc-dnsmasq.d/
├── teslamate/
│   ├── postgres/
│   ├── grafana/
│   ├── import/
│   ├── mosquitto-conf/
│   └── mosquitto-data/
├── immich/
│   ├── library/
│   ├── postgres/
│   └── machine-learning/
└── nextcloud/
    ├── app/
    ├── data/
    ├── db/
    └── redis/
```

## Why bind mounts matter

Bind mounts make these tasks much easier:

- manual inspection
- rsync migration
- backup scripting
- partial restore
- SD -> HDD cutover
- understanding what data belongs to what service

## Ownership notes

Different containers may need different UID/GID ownership. Do not blindly force one ownership model on all folders.

Examples:

- Home Assistant often uses `1000:1000`
- web/static content can stay under `admin:admin`
- database folders may be created and managed by the container process itself

Always check the service README before changing ownership.
