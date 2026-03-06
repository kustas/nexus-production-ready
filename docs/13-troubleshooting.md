# Troubleshooting

## Docker network create fails for Pi-hole macvlan

If Docker rejects `eth0` and suggests VLAN formatting, verify the real Linux interface name:

```bash
ip link show
```

In the real NEXUS build, the Ethernet interface was:

```text
end0
```

Then create the macvlan network using `end0`.

## Service behind reverse proxy is not reachable

Check:

- service joined `webstack`
- `VIRTUAL_HOST` is correct
- `LETSENCRYPT_HOST` is correct
- `VIRTUAL_PORT` matches the service port inside the container
- reverse proxy containers are running

Useful commands:

```bash
docker ps
docker inspect <container_name>
docker logs <container_name> --tail 100
```

## Home Assistant migration looks broken

Check that the full `/srv/homeassistant` folder was copied, including `.storage`.

Do not treat Home Assistant like a stateless app.

## TeslaMate restored but data looks wrong

Check:

- database actually restored
- `REFRESH_TOKEN` is valid
- `ENCRYPTION_KEY` is exactly the same as on the previous server

## Pi-hole does not answer on 192.168.0.2

Check:

- old server really stopped Pi-hole
- macvlan network exists
- parent interface is correct
- container has the static macvlan IP
- router / clients still point to the correct DNS

## WireGuard clients stopped working after migration

Check:

- same `/opt/wireguard/config` was migrated
- same domain is used
- same UDP port is forwarded
- same internal subnet is used
- old and new servers are not both trying to serve the same identity

## Permission errors in data folders

Do not blindly run `chmod 777`.

Instead:

- confirm the service UID/GID model
- confirm the path is right
- confirm whether the folder should be host-owned or container-managed
