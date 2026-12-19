# 103 - wireguard

This LXC provides VPN access to the home network using WireGuard, set up via a [script by community-scripts](https://community-scripts.org/scripts/wireguard).

## Specifications

- **OS:** Debian GNU/Linux 13 (trixie)
- **IP:** `192.168.1.7/24` (`ip6=auto`)
- **Resources:** 2 CPU, 1024 MB RAM, 8 GB disk (`local-lvm`)
- **Port:** UDP `51820`

## Architecture

- Provisioned with the script mentioned above and runs natively without Docker
- **TUN passthrough** in Proxmox (`/etc/pve/lxc/103.conf`):
  ```ini
  lxc.cgroup2.devices.allow: c 10:200 rwm
  lxc.mount.entry: /dev/net/tun dev/net/tun none bind,create=file
  ```
