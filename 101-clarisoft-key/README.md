# 101 - clarisoft-key (VirtualHere)

This LXC shares a physical USB license dongle using VirtualHere.

## Specifications

- **OS:** Ubuntu 22.04 LTS
- **IP:** `192.168.1.19/24`
- **Resources:** 1 CPU, 512 MB RAM, 8 GB disk (`local-lvm`)
- **Port:** `7575`

## Architecture

- Runs natively with systemd: `virtualhere.service`
- **USB-passthrough** in Proxmox (`/etc/pve/lxc/101.conf`):
  ```ini
  lxc.cgroup2.devices.allow: c 189:* rwm
  lxc.mount.entry: /dev/bus/usb dev/bus/usb none bind,optional,create=dir 0 0
  ```
