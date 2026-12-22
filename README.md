# 🏡 Homelab

This repository contains an overview and the configurations for my server running Proxmox.

## Containers overview

| ID  | Hostname                                        | Storage     | IP           | Ports           |
| :-- | :---------------------------------------------- | :---------- | :----------- | :-------------- |
| 101 | [clarisoft-key](./101-clarisoft-key/)           | local-lvm   | 192.168.1.19 | 7575            |
| 102 | [dns-server](./102-dns-server/)                 | pve         | 192.168.1.13 | 53, 80          |
| 103 | [wireguard](./103-wireguard/)                   | local-lvm   | 192.168.1.7  | UDP 51820       |
| 104 | [minecraft](./104-minecraft/)                   | local-lvm   | 192.168.1.20 | TCP 25565       |
| 105 | [reverse-proxy](./105-reverse-proxy/)           | pve         | 192.168.1.12 | 80, 443         |
| 106 | [general-apps](./106-general-apps/)             | data-ssd-01 | 192.168.1.16 | ...             |
| 107 | [nextcloud](./107-nextcloud/)                   | data-ssd-01 | 192.168.1.14 | 8080            |
| 108 | [media-stack](./108-media-stack/)               | data-ssd-01 | 192.168.1.15 | 8096, 8989, ... |
| 109 | [rutech-photobooths](./109-rutech-photobooths/) | pve         | 192.168.1.18 | 3000            |
