# First boot and static IP

The static IP should be configured **before** installing OMV. This avoids breaking the install flow, changing URLs mid-process, or confusing future service setup.

## Raspberry Pi Imager settings

Use Raspberry Pi Imager and set:

- OS: Raspberry Pi OS Lite
- Hostname: `nexus`
- SSH: enabled
- Username: `admin`
- Password: set a real password
- Wi-Fi: disabled if using Ethernet only
- Timezone: `Europe/Zagreb`

## First login

Try one of the following:

```bash
ssh admin@nexus
```

or:

```bash
ssh admin@<CURRENT_IP>
```

## Check the connection name

```bash
nmcli device status
```

In the original build, the active connection name was:

```text
Wired connection 1
```

## Set the static IP before OMV

```bash
sudo nmcli con mod "Wired connection 1"   ipv4.method manual   ipv4.addresses 192.168.0.10/24   ipv4.gateway 192.168.0.1   ipv4.dns 192.168.0.2
```

Apply it:

```bash
sudo nmcli con up "Wired connection 1"
```

Your SSH session may disconnect. Reconnect to the new static IP:

```bash
ssh admin@192.168.0.10
```

## Update the system

```bash
sudo apt update && sudo apt full-upgrade -y
sudo reboot
```

Reconnect after reboot:

```bash
ssh admin@192.168.0.10
```
